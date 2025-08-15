//
//  VideoRecordViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 04/01/2024.
//

import UIKit
import AVFoundation
import MobileCoreServices // Import MobileCoreServices framework
import Photos



class VideoRecordViewController: UIViewController ,UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        openVideoCamera()
    }
    func openVideoCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .camera
            imagePicker.mediaTypes = [UTType.movie.identifier]
            imagePicker.videoQuality = .typeHigh
            
            // Set maximum duration for video recording (in seconds)
            imagePicker.videoMaximumDuration = 60.0

            self.present(imagePicker, animated: true, completion: nil)
        } else {
            // Handle the case where the device does not have a camera.
            print("Device does not have a camera.")
        }
    }

    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let mediaType = info[UIImagePickerController.InfoKey.mediaType] as? String {
            if mediaType == UTType.movie.identifier {
                // Handle the picked video.
                if let videoURL = info[UIImagePickerController.InfoKey.mediaURL] as? URL {
                    // Do something with the video URL (save, upload, etc.).
                    saveVideoToLibrary(videoURL)
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
            self.navigationController?.popViewController(animated: true)

        
    }
    
    func saveVideoToLibrary(_ videoURL: URL) {
        PHPhotoLibrary.shared().performChanges({
            PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: videoURL)
        }) { success, error in
            if success {
                print("Video saved successfully.")
            } else {
                print("Error saving video: \(error?.localizedDescription ?? "")")
            }
        }
    }
    
}
