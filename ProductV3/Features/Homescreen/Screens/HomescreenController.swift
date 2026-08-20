import UIKit

class HomescreenController: UIViewController {

    private let tableView = UITableView()
    private let homeAPIService = HomeAPIService()
    private var sections: [HomeSectionModel] = []
    private var freshVeggiesCache: [Int: [HomeItem]] = [:]
    private var shopByCategoryCache: [Int: [HomeItem]] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        print("HomeViewController loaded")
        view.backgroundColor = .white
        setupTableView()
        Task {
            await loadHomePage()
        }
    }
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self

        tableView.register(
            SliderSectionCell.self,
            forCellReuseIdentifier: SliderSectionCell.reuseID
        )

        tableView.register(
            DealSectionCell.self,
            forCellReuseIdentifier: DealSectionCell.reuseID
        )
        tableView.register(
            FreshVeggiesSectionCell.self,
            forCellReuseIdentifier: FreshVeggiesSectionCell.reuseID
        )
        tableView.register(
            ShopByCategorySectionCell.self,
            forCellReuseIdentifier: ShopByCategorySectionCell.reuseID
        )
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    private func loadHomePage() async {

        print("Starting Home API...")

        do {

            let sections = try await homeAPIService.fetchHomePage()

            print("API SUCCESS")
            print("Total sections:", sections.count)

            self.sections = sections

            await MainActor.run {

                self.tableView.reloadData()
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
        print("SECTION TYPE:", section.sectionType, "| hydrate:", section.hydrate ?? "nil")
        switch section.sectionType {
        case "shared.slider":

            let cell = tableView.dequeueReusableCell(
                withIdentifier: SliderSectionCell.reuseID,
                for: indexPath
            ) as! SliderSectionCell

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

        default:

            let cell = UITableViewCell(
                style: .default,
                reuseIdentifier: nil
            )

            cell.textLabel?.text =
                section.title ?? "No Title"

            return cell
        }
    }
}
