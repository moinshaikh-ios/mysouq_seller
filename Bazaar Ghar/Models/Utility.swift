//
//  Utility.swift
//  Bazaar Ghar
//
//  Created by Developer on 04/08/2023.
//

import Foundation
import UIKit
import Kingfisher
import AVFoundation


class Utility {
   
    func convertAmountInComma(_ amount: String?) -> String {
        guard let amount = amount else {
            return ""
        }

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        
        
        if let numAmount = NumberFormatter().number(from: amount) {
            let formattedAmount = formatter.string(from: numAmount) ?? ""
            return "SAR \(formattedAmount)"
        } else {
            return ""
        }
    }
    
    func convertDateString(_ dateString: String, fromFormat: String, toFormat: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = fromFormat
        guard let date = dateFormatter.date(from: dateString) else { return nil }
        
        dateFormatter.dateFormat = toFormat
        return dateFormatter.string(from: date)
    }
    
    func separateDateAndTime(from dateString: String) -> (date: String, time: String)? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        
        if let date = dateFormatter.date(from: dateString) {
            let dateFormatterForDate = DateFormatter()
            dateFormatterForDate.dateFormat = "yyyy-MM-dd"
            
            let dateFormatterForTime = DateFormatter()
            dateFormatterForTime.dateFormat = "HH:mm"
            
            let dateComponent = dateFormatterForDate.string(from: date)
            let timeComponent = dateFormatterForTime.string(from: date)
            
            return (date: dateComponent, time: timeComponent)
        }
        
        return nil // Invalid date string format
    }
    
    func downloadImage(from url: URL, to imageView: UIImageView) {
            URLSession.shared.dataTask(with: url) { [weak imageView] data, _, error in
                if let error = error {
                    print("Error downloading image: \(error)")
                    return
                }

                guard let data = data, let image = UIImage(data: data) else {
                    print("Invalid image data.")
                    return
                }

                DispatchQueue.main.async {
                    imageView?.image = image
                }
            }.resume()
        }
    func estimatedHeightOfLabel(text: String,view: UIView) -> CGFloat {

        let size = CGSize(width: view.frame.width - 16, height: 1000)

        let options = NSStringDrawingOptions.usesFontLeading.union(.usesLineFragmentOrigin)

        let attributes = [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 10)]

        let rectangleHeight = String(text).boundingRect(with: size, options: options, attributes: attributes, context: nil).height

        return rectangleHeight
    }
    
    
    func formatNumberWithCommas(number: Int) -> Int {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        if let formattedString = formatter.string(from: NSNumber(value: number)),
           let formattedInt = Int(formattedString) {
            return formattedInt
        }
        return number
    }
    
    func generateThumbnail(for videoURL: URL, completion: @escaping (UIImage?) -> Void) {
        let asset = AVAsset(url: videoURL)
        let imageGenerator = AVAssetImageGenerator(asset: asset)
        
        // Capture the image at the 1st second of the video
        let time = CMTimeMake(value: 1, timescale: 1)
        
        do {
            let cgImage = try imageGenerator.copyCGImage(at: time, actualTime: nil)
            let thumbnailImage = UIImage(cgImage: cgImage)
            completion(thumbnailImage)
        } catch let error {
            print("Error generating thumbnail: \(error.localizedDescription)")
            completion(nil)
        }
    }
    
    func warningToast(message: String, duration: TimeInterval = 2.0) {
        let padding: CGFloat = 20.0
        let toastLabel = UILabel()
        
        // Set the message, background color, and text properties
        toastLabel.text = message
        toastLabel.backgroundColor = UIColor(red: 254/255, green: 172/255, blue: 9/255, alpha: 1.0) // Custom warning color
        toastLabel.textColor = UIColor.black
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 16.0)
        toastLabel.numberOfLines = 0  // Allows for multiple lines
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        
        // Calculate dynamic height for multi-line message
        let labelWidth = UIApplication.pTopViewController().view.frame.size.width - 2 * padding
        let labelHeight = message.height(withConstrainedWidth: labelWidth, font: toastLabel.font) + 20
        
        // Set frame with adjusted height
        toastLabel.frame = CGRect(x: padding, y: UIApplication.pTopViewController().view.frame.size.height - 100, width: labelWidth, height: labelHeight)
        
        // Add the toast to the view
        UIApplication.pTopViewController().view.addSubview(toastLabel)
        
        // Animate the toast
        UIView.animate(withDuration: duration, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }) { _ in
            toastLabel.removeFromSuperview()
        }
    }
    func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        let phoneRegex = "^[0-9]{9}$"  // Exactly 9 digits
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phoneNumber)
    }

    func isValidChracters(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&*(),.?\":{}|<>]).{8,16}$"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordTest.evaluate(with: password)
    }
    func isValidName(_ name: String) -> Bool {
        let nameRegex = "^[A-Za-z]{3,24}$"
        let nameTest = NSPredicate(format: "SELF MATCHES %@", nameRegex)
        return nameTest.evaluate(with: name)
    }
    
    func performAfterDelay(_ delay: TimeInterval, action: @escaping () -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            action()
        }
    }
    
}

extension UIColor {
  static func random () -> UIColor {
    return UIColor(
      red: CGFloat.random(in: 0...1),
      green: CGFloat.random(in: 0...1),
      blue: CGFloat.random(in: 0...1),
      alpha: 1.0)
  }
}


extension UIImageView{
    func pLoadImage(url:String) {
        if let http = URL(string: url) {
            var comps = URLComponents(url: http, resolvingAgainstBaseURL: false)!
            comps.scheme = "https"
            let https = comps.url!
            print(https)
            self.kf.indicatorType = .none
            self.kf.setImage(with: http,placeholder: #imageLiteral(resourceName: "placeHolder"))
        }else{
            self.image = #imageLiteral(resourceName: "placeHolder")
        }

    }
    func pLoadImage2(url:String) {
        if let http = URL(string: url) {
            var comps = URLComponents(url: http, resolvingAgainstBaseURL: false)!
            comps.scheme = "https"
            let https = comps.url!
            print(https)
            self.kf.indicatorType = .activity
            self.kf.setImage(with: http,placeholder: #imageLiteral(resourceName: "placeHolder"))
        }else{
            self.image = #imageLiteral(resourceName: "placeHolder")
        }

    }
    func pLoadImage3(url:String) {
        if let http = URL(string: url) {
            var comps = URLComponents(url: http, resolvingAgainstBaseURL: false)!
            comps.scheme = "https"
            let https = comps.url!
            print(https)
            self.kf.indicatorType = .activity
            self.kf.setImage(with: http,placeholder: #imageLiteral(resourceName: "placeHolder2"))
        }else{
            self.image = #imageLiteral(resourceName: "placeHolder2")
        }

    }
    func pLoadImage4(url:String) {
        if let http = URL(string: url) {
            var comps = URLComponents(url: http, resolvingAgainstBaseURL: false)!
            comps.scheme = "https"
            let https = comps.url!
            print(https)

            self.kf.setImage(with: http)

        }else{

        }

    }



}
extension String {
    func htmlToString() -> String {
      return try! NSAttributedString(data: self.data(using: .utf8)!,
                      options: [.documentType: NSAttributedString.DocumentType.html],
                      documentAttributes: nil).string
    }
  var isContainsLetters : Bool{
    let letters = CharacterSet.letters
    return self.rangeOfCharacter(from: letters) != nil
  }
    
    func isStringOrHTML() -> String {
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
          .documentType: NSAttributedString.DocumentType.html,
          .characterEncoding: String.Encoding.utf8.rawValue
        ]
        if let attributedString = try? NSAttributedString(data: Data(self.utf8), options: options, documentAttributes: nil) {
          return "HTML"
        } else {
          return "String"
        }
      }
    public var withoutHtml: String {
          guard let data = self.data(using: .utf8) else {
              return self
          }

          let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
              .documentType: NSAttributedString.DocumentType.html,
              .characterEncoding: String.Encoding.utf8.rawValue
          ]

          guard let attributedString = try? NSAttributedString(data: data, options: options, documentAttributes: nil) else {
              return self
          }

          return attributedString.string
      }
}
extension UITextView {
    func addPlaceholder(_ placeholder: String) {
        let placeholderLabel = UILabel()
        placeholderLabel.text = placeholder
        placeholderLabel.font = self.font
        placeholderLabel.sizeToFit()
        placeholderLabel.frame.origin = CGPoint(x: 5, y: 8)
        placeholderLabel.textColor = UIColor.darkGray
        placeholderLabel.tag = 999
        placeholderLabel.isHidden = !self.text.isEmpty

        self.addSubview(placeholderLabel)
    }

    func showPlaceholder() {
        if let placeholderLabel = self.viewWithTag(999) as? UILabel {
            placeholderLabel.isHidden = false
        }
    }

    func hidePlaceholder() {
        if let placeholderLabel = self.viewWithTag(999) as? UILabel {
            placeholderLabel.isHidden = true
        }
    }
}
extension UIView {

    func roundCorners(_ corners: UIRectCorner, radius: CGFloat) {
         let path = UIBezierPath(roundedRect: self.bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
         let mask = CAShapeLayer()
         mask.path = path.cgPath
         self.layer.mask = mask
    }

}

@IBDesignable
class CustomRoundedView: UIView {

    @IBInspectable
    var topLeftCornerRadius: CGFloat = 0.0 {
        didSet {
            updateCornerRadius()
        }
    }

    @IBInspectable
    var topRightCornerRadius: CGFloat = 0.0 {
        didSet {
            updateCornerRadius()
        }
    }

    @IBInspectable
    var bottomLeftCornerRadius: CGFloat = 0.0 {
        didSet {
            updateCornerRadius()
        }
    }

    @IBInspectable
    var bottomRightCornerRadius: CGFloat = 0.0 {
        didSet {
            updateCornerRadius()
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        updateCornerRadius()
    }

    private func updateCornerRadius() {
        let path = UIBezierPath(
            roundedRect: bounds,
            byRoundingCorners: [.topLeft, .topRight, .bottomLeft, .bottomRight],
            cornerRadii: CGSize(
                width: topLeftCornerRadius,
                height: topRightCornerRadius
            )
        )

        let maskLayer = CAShapeLayer()
        maskLayer.path = path.cgPath
        layer.mask = maskLayer
    }
}
//extension UISwitch {
//
//    static let standardHeight: CGFloat = 31
//    static let standardWidth: CGFloat = 51
//    
////    @IBInspectable var width: CGFloat {
////        set {
////            set(width: newValue, height: height)
////        }
////        get {
////            frame.width
////        }
////    }
//    
//    @IBInspectable var height: CGFloat {
//        set {
//            set(width: width, height: newValue)
//        }
//        get {
//            frame.height
//        }
//    }
//    func set(width: CGFloat, height: CGFloat) {
//
//        let heightRatio = height / UISwitch.standardHeight
//        let widthRatio = width / UISwitch.standardWidth
//
//        transform = CGAffineTransform(scaleX: widthRatio, y: heightRatio)
//    }
//
//}

extension UIButton {

    private class Action {
        var action: (UIButton) -> Void

        init(action: @escaping (UIButton) -> Void) {
            self.action = action
        }
    }

    private struct AssociatedKeys {
        static var ActionTapped = "actionTapped"
    }

    private var tapAction: Action? {
        set { objc_setAssociatedObject(self, &AssociatedKeys.ActionTapped, newValue, .OBJC_ASSOCIATION_RETAIN) }
        get { return objc_getAssociatedObject(self, &AssociatedKeys.ActionTapped) as? Action }
    }


    @objc dynamic private func handleAction(_ recognizer: UIButton) {
        tapAction?.action(recognizer)
    }


    func mk_addTapHandler(action: @escaping (UIButton) -> Void) {
        self.addTarget(self, action: #selector(handleAction(_:)), for: .touchUpInside)
        tapAction = Action(action: action)

    }
}

extension UITextView {

    private class PlaceholderLabel: UILabel { }

    private var placeholderLabel: PlaceholderLabel {
        if let label = subviews.compactMap( { $0 as? PlaceholderLabel }).first {
            return label
        } else {
            let label = PlaceholderLabel(frame: .zero)
            label.font = font
            addSubview(label)
            return label
        }
    }

    @IBInspectable
    var placeholder: String {
        get {
            return subviews.compactMap( { $0 as? PlaceholderLabel }).first?.text ?? ""
        }
        set {
            let placeholderLabel = self.placeholderLabel
            placeholderLabel.text = newValue
            placeholderLabel.numberOfLines = 0
            placeholderLabel.textColor = .gray
            let width = frame.width - textContainer.lineFragmentPadding * 2
            let size = placeholderLabel.sizeThatFits(CGSize(width: width, height: .greatestFiniteMagnitude))
            placeholderLabel.frame.size.height = size.height
            placeholderLabel.frame.size.width = width
            placeholderLabel.frame.origin = CGPoint(x: textContainer.lineFragmentPadding, y: textContainerInset.top)

            textStorage.delegate = self
        }
    }

}

extension UITextView: NSTextStorageDelegate {

    public func textStorage(_ textStorage: NSTextStorage, didProcessEditing editedMask: NSTextStorage.EditActions, range editedRange: NSRange, changeInLength delta: Int) {
        if editedMask.contains(.editedCharacters) {
            placeholderLabel.isHidden = !text.isEmpty
        }
    }

}

extension UITextField {
    func enablePasswordToggle() {
        let toggleButton = UIButton(type: .custom)
        toggleButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        toggleButton.setImage(UIImage(systemName: "eye"), for: .selected)
        toggleButton.tintColor = .gray
        
        toggleButton.addTarget(self, action: #selector(togglePasswordVisibility), for: .touchUpInside)
        self.rightView = toggleButton
        self.rightViewMode = .always
        self.isSecureTextEntry = true
    }
    
    @objc private func togglePasswordVisibility(_ sender: UIButton) {
        sender.isSelected.toggle()
        self.isSecureTextEntry.toggle()
    }
}
