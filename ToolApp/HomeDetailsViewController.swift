//
//  HomeDetailsViewController.swift
//  ToolApp
//
//  Created by Vincent on 2026/4/18.
//

import UIKit

class HomeDetailsViewController: UIViewController {

    var titleText: String?

     override func viewDidLoad() {
         super.viewDidLoad()

         view.backgroundColor = .white
         title = titleText

         let label = UILabel()
         label.text = titleText
         label.frame = CGRect(x: 50, y: 200, width: 300, height: 50)
         view.addSubview(label)
         
         // 👉 图片
         let imageView = UIImageView()
         imageView.frame = CGRect(x: 50, y: 270, width: 200, height: 200)
         imageView.image = UIImage(named: "demo") // 👉 你的图片名
         imageView.contentMode = .scaleAspectFill
         imageView.clipsToBounds = true
         imageView.backgroundColor = .yellow
         view.addSubview(imageView)
     }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
