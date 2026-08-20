import UIKit

class HomescreenController: UIViewController {

    private let homeView = HomescreenView()
    private let homeAPIService = HomeAPIService()
    private var sections: [HomeSectionModel] = []
    private var freshVeggiesCache: [Int: [FreshVeggies]] = [:]
    private var shopByCategoryCache: [Int: [HomeItem]] = [:]
    private var sliderCache: [Int: [HomeItem]] = [:]

    override func loadView() {
        view = homeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        print("HomeViewController loaded")
        homeView.tableView.dataSource = self
        Task {
            await loadHomePage()
        }
    }

    private func loadHomePage() async {

        print("Starting Home API...")

        do {

            let sections = try await homeAPIService.fetchHomePage()

            print("API SUCCESS")
            print("Total sections:", sections.count)

            self.sections = sections

            await MainActor.run {
                self.homeView.tableView.reloadData()
            }

        } catch {

            print("HOME API ERROR:")
            print(error)
        }
    }
}

extension HomescreenController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        return sections.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let section = sections[indexPath.row]

        switch section.sectionType {

        case "shared.slider":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: SliderSectionCell.reuseID,
                for: indexPath
            ) as! SliderSectionCell

            let sectionId = section.sectionId

            cell.configure(items: sliderCache[sectionId] ?? [])

            if sliderCache[sectionId] == nil, let hydratePath = section.hydrate {
                homeAPIService.fetchCategoryItems(path: hydratePath) { [weak self] items in
                    guard let self = self else { return }
                    self.sliderCache[sectionId] = items
                    if let visibleIndexPath = tableView.indexPath(for: cell) {
                        tableView.reloadRows(at: [visibleIndexPath], with: .none)
                    }
                }
            }

            return cell

        case "shared.deal-of-the-week-selections":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: DealSectionCell.reuseID,
                for: indexPath
            ) as! DealSectionCell

            cell.configure(
                title: section.displayTitle,
                items: section.items ?? []
            )

            return cell

        case "shared.product-block":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: FreshVeggiesSectionCell.reuseID,
                for: indexPath
            ) as! FreshVeggiesSectionCell

            let sectionId = section.sectionId

            cell.configure(
                title: section.displayTitle,
                items: freshVeggiesCache[sectionId] ?? []
            )

            if freshVeggiesCache[sectionId] == nil, let hydratePath = section.hydrate {
                homeAPIService.fetchHydratedItems(path: hydratePath) { [weak self] items in
                    guard let self = self else { return }
                    self.freshVeggiesCache[sectionId] = items
                    if let visibleIndexPath = tableView.indexPath(for: cell) {
                        tableView.reloadRows(at: [visibleIndexPath], with: .none)
                    }
                }
            }

            return cell

        case "shared.shop-by-category":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: ShopByCategorySectionCell.reuseID,
                for: indexPath
            ) as! ShopByCategorySectionCell

            let sectionId = section.sectionId

            cell.configure(
                title: section.displayTitle,
                items: shopByCategoryCache[sectionId] ?? []
            )

            if shopByCategoryCache[sectionId] == nil, let hydratePath = section.hydrate {
                homeAPIService.fetchCategoryItems(path: hydratePath) { [weak self] items in
                    guard let self = self else { return }
                    self.shopByCategoryCache[sectionId] = items
                    if let visibleIndexPath = tableView.indexPath(for: cell) {
                        tableView.reloadRows(at: [visibleIndexPath], with: .none)
                    }
                }
            }

            return cell

        case "shared.landing-page-block-partner":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: PartnerSectionCell.reuseID,
                for: indexPath
            ) as! PartnerSectionCell

            cell.configure(
                title: section.displayTitle,
                items: section.items ?? []
            )

            return cell

        case "shared.landing-page-block-recipe":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: SpecialSelectionsSectionCell.reuseID,
                for: indexPath
            ) as! SpecialSelectionsSectionCell

            cell.configure(
                title: section.displayTitle,
                items: section.items ?? []
            )

            return cell

        default:

            let cell = UITableViewCell(
                style: .default,
                reuseIdentifier: nil
            )

            cell.textLabel?.text = section.title ?? "No Title"

            return cell
        }
    }
}
