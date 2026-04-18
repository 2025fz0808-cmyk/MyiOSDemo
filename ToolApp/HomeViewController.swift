//
//  HomeViewController.swift
//  ToolApp
//
//  Created by Vincent on 2026/4/18.
//

import UIKit


class HomeViewController: UIViewController {

    // MARK: - 数据源
    let data = ["iOS基础", "Swift进阶", "UI练习", "网络请求"]

    // MARK: - TableView
    lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.delegate = self
        table.dataSource = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return table
    }()

    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Home"
        view.backgroundColor = .white

        setupUI()
    }

    // MARK: - UI
    private func setupUI() {
        view.addSubview(tableView)

        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leftAnchor.constraint(equalTo: view.leftAnchor),
            tableView.rightAnchor.constraint(equalTo: view.rightAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

// MARK: - UITableViewDelegate & DataSource
extension HomeViewController: UITableViewDelegate, UITableViewDataSource {

    // 行数
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }

    // cell
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)

        cell.textLabel?.text = data[indexPath.row]
        cell.accessoryType = .disclosureIndicator  // 👉 小箭头（更像正式App）

        return cell
    }

    // 点击跳转
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        // 取消高亮
        tableView.deselectRow(at: indexPath, animated: true)

        // 创建详情页
        let detailVC = HomeDetailsViewController()

        // 传值
        detailVC.titleText = data[indexPath.row]
        detailVC.hidesBottomBarWhenPushed = true
        // 跳转（必须有 UINavigationController）
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
