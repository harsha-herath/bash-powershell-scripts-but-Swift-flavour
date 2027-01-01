import Foundation

let process = Process()
process.executableURL = URL(fileURLWithPath: "/usr/bin/ps")
process.arguments = <citation id="90349b2c"/>

let pipe = Pipe()
process.standardOutput = pipe

do {
 try process.run()
 let data = pipe.fileHandleForReading.readDataToEndOfFile()
 if let output = String(data: data, encoding: .utf8) {
 print(output)
 }
} catch {
  print("Error: \(error)")
}
