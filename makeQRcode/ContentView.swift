//iAppSilpakorn, iOS Class, 30 Dec. 2026

import SwiftUI
import CoreImage.CIFilterBuiltins
//*choose iPhone simulator (not My Mac)

struct ContentView: View {
    //MARK: 1 Variable (Global)
    let textToConvert = "691310989"
    let oneMore = "i love my job"
    
    var body: some View {
        Text("Your QR Code")
            .padding()
        
        Divider()
        
        //MARK: 3 Call function
        Image(uiImage: makeQRCode(from: textToConvert))
            .interpolation(.none)
            .resizable()
            .frame(width: 100, height: 100)
            .accessibilityLabel("QR Code \(textToConvert)")
        
        Text(textToConvert)
            .padding()
        
        Divider()
        
        Image(uiImage: makeQRCode(from: oneMore))
            .interpolation(.none)
            .resizable()
            .frame(width: 100, height: 100)
            .accessibilityLabel("QR Code \(oneMore)")
        
        Text(oneMore)
            .padding()
        
    }
    
    //MARK: 2 Function definition
    func makeQRCode(from text: String) -> UIImage {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(text.utf8)

        if let output = filter.outputImage,
            let cgImage = context.createCGImage(output, from: output.extent)
        {
            return UIImage(cgImage: cgImage)
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

#Preview {
    ContentView()
}
