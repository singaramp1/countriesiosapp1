//
//  ViewController.swift
//  countriesiosapp
//
//  Created by priyanshi singaram on 9/25/25.
//

import UIKit

final class CountryListViewController: UITableViewController {
    
    private let service = CountryService()
    private var countries: [Country] = []
    private var filteredCountries: [Country] = []
    private let searchController = UISearchController(searchResultsController: nil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Countries"
        navigationItem.searchController = searchController
        definesPresentationContext = true
        
        tableView.register(CountryCell.self, forCellReuseIdentifier: CountryCell.identifier)
        
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        
        fetchData()
    }
    
    private func fetchData() {
        service.fetchCountries { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let countries):
                    self?.countries = countries
                    self?.filteredCountries = countries
                    self?.tableView.reloadData()
                case .failure(let error):
                    print("❌ Error fetching countries: \(error)")
                }
            }
        }
    }
    
    // MARK: TableView DataSource
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredCountries.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: CountryCell.identifier, for: indexPath) as? CountryCell else {
            return UITableViewCell()
        }
        cell.configure(with: filteredCountries[indexPath.row])
        return cell
    }
}

// MARK: - Search
extension CountryListViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        let query = searchController.searchBar.text?.lowercased() ?? ""
        filteredCountries = query.isEmpty
            ? countries
            : countries.filter { $0.name.lowercased().contains(query) || $0.capital.lowercased().contains(query) }
        tableView.reloadData()
    }
}


