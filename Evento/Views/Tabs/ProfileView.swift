//
//  ProfileView.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI
import MessageUI


struct ProfileView: View {
    @State private var showDeleteAlert = false
    @State private var showMailComposer = false
    @State private var showMailError = false

    var body: some View {
            NavigationStack {
                List {
                    // MARK: - Other Section
                    Section(header: Text("General")) {
                        // Rate Us
                        Link(destination: URL(string: "https://apps.apple.com/app/id6747596459E")!) {
                            Label {
                                Text("Rate Us!")
                            } icon: {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.primaryColor)
                            }
                        }
                        
                        // Contact
                        Button {
                            if MFMailComposeViewController.canSendMail() {
                                showMailComposer = true
                            } else {
                                showMailError = true
                            }
                        } label: {
                            Label {
                                Text("Contact")
                            } icon: {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(.primaryColor)
                            }
                        }
                        
                        // Terms of Use
                        Link(destination: URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!) {
                            Label {
                                Text("Terms of Use")
                            } icon: {
                                Image(systemName: "doc.text.fill")
                                    .foregroundColor(.primaryColor)
                            }
                        }
                        
                        // Privacy Policy
                        Link(destination: URL(string: "https://sites.google.com/view/our-ios-app-privacy-policy/home")!) {
                            Label {
                                Text("Privacy Policy")
                            } icon: {
                                Image(systemName: "lock.fill")
                                    .foregroundColor(.primaryColor)
                            }
                        }
                    }
                    // MARK: - My Data Section
                    Section(header: Text("My Data")) {
                        Button(role: .destructive) {
                            showDeleteAlert = true
                        } label: {
                            Label {
                                Text("Delete All Data")
                            } icon: {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                .navigationTitle("Settings")
                .listStyle(.insetGrouped)
                .foregroundStyle(.black)
                .scrollContentBackground(.hidden)
                .alert("Are you sure?", isPresented: $showDeleteAlert) {
                    Button("Delete All", role: .destructive) {
                        // Add delete logic here
                        print("All data deleted.")
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("This will permanently remove all your data.")
                }
                .sheet(isPresented: $showMailComposer) {
                    MailView(resultHandler: { result in
                        // Handle result if needed
                    })
                }
                .alert("Mail services are not available.", isPresented: $showMailError) {
                    Button("OK", role: .cancel) {}
                }
            }
        }
}


struct MailView: UIViewControllerRepresentable {
    let resultHandler: ((Result<MFMailComposeResult, Error>) -> Void)?

    func makeUIViewController(context: Context) -> MFMailComposeViewController {
        let vc = MFMailComposeViewController()
        vc.setToRecipients(["jblb.business@gmail.com"])
        vc.setSubject("App Support")
        vc.mailComposeDelegate = context.coordinator
        return vc
    }

    func updateUIViewController(_ uiViewController: MFMailComposeViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(resultHandler: resultHandler)
    }

    class Coordinator: NSObject, MFMailComposeViewControllerDelegate {
        let resultHandler: ((Result<MFMailComposeResult, Error>) -> Void)?

        init(resultHandler: ((Result<MFMailComposeResult, Error>) -> Void)?) {
            self.resultHandler = resultHandler
        }

        func mailComposeController(
            _ controller: MFMailComposeViewController,
            didFinishWith result: MFMailComposeResult,
            error: Error?
        ) {
            controller.dismiss(animated: true)
            if let error = error {
                resultHandler?(.failure(error))
            } else {
                resultHandler?(.success(result))
            }
        }
    }
}


#Preview {
    ProfileView()
}
