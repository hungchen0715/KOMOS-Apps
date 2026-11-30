import SwiftUI

struct ContentView: View {
    @StateObject private var config = HostConfig()
    @State private var showSettings = false
    @State private var reloadToken = UUID()
    @State private var loadError: String? = nil

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color(red: 0.035, green: 0.043, blue: 0.063).ignoresSafeArea()

            if let url = config.targetURL {
                KOMOSWebView(
                    url: url,
                    reloadToken: reloadToken,
                    onLoadError: { msg in loadError = msg },
                    onLoadSuccess: { loadError = nil }
                )
                .ignoresSafeArea()
            }

            if let err = loadError {
                VStack(spacing: 16) {
                    Image(systemName: "wifi.exclamationmark")
                        .font(.system(size: 46))
                        .foregroundColor(Color(red: 0.96, green: 0.79, blue: 0.42))
                    Text("Cannot Reach KOMOS Host")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                    Text("Current Host: http://\(config.hostIP):\(config.port)\n\(err)")
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 24)
                    HStack(spacing: 12) {
                        Button("Retry") {
                            loadError = nil
                            reloadToken = UUID()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.85, green: 0.65, blue: 0.29))

                        Button("Host Settings") {
                            showSettings = true
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding(28)
                .background(Color(red: 0.07, green: 0.09, blue: 0.14).opacity(0.96))
                .cornerRadius(20)
                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color(red: 0.85, green: 0.65, blue: 0.29), lineWidth: 1.5))
                .padding(24)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            // Discreet floating Host Settings gear
            Button(action: {
                showSettings = true
                Task { await config.checkHealth() }
            }) {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(Color(red: 0.96, green: 0.79, blue: 0.42))
                    .padding(8)
                    .background(Color.black.opacity(0.55))
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color(red: 0.85, green: 0.65, blue: 0.29).opacity(0.6), lineWidth: 1))
            }
            .padding(.top, 8)
            .padding(.trailing, 8)
            .accessibilityLabel("KOMOS Host Settings")
        }
        .sheet(isPresented: $showSettings) {
            HostSettingsSheet(config: config) {
                loadError = nil
                reloadToken = UUID()
                showSettings = false
            }
        }
    }
}

struct HostSettingsSheet: View {
    @ObservedObject var config: HostConfig
    let onApply: () -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Windows 11 PC / MacBook Host")) {
                    HStack {
                        Text("Host IP")
                        Spacer()
                        TextField("192.168.1.165", text: $config.hostIP)
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                    }
                    HStack {
                        Text("Port")
                        Spacer()
                        TextField("8080", text: $config.port)
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.numberPad)
                    }
                    HStack {
                        Circle()
                            .fill(config.isReachable ? Color.green : Color.orange)
                            .frame(width: 10, height: 10)
                        Text(config.statusText)
                            .font(.footnote)
                            .foregroundColor(.secondary)
                        Spacer()
                        Button("Test") {
                            Task { await config.checkHealth() }
                        }
                    }
                }

                Section(header: Text("Interface Mode")) {
                    Picker("Screen Mode", selection: $config.mode) {
                        ForEach(KOMOSViewMode.allCases) { m in
                            Text(m.label).tag(m)
                        }
                    }
                }

                Section {
                    Button(action: onApply) {
                        HStack {
                            Spacer()
                            Text("Connect & Reload Console")
                                .fontWeight(.bold)
                            Spacer()
                        }
                    }
                    .foregroundColor(Color(red: 0.96, green: 0.79, blue: 0.42))
                }
            }
            .navigationTitle("HSAD × KOMOS Host")
            .navigationBarItems(trailing: Button("Done", action: onApply))
        }
    }
}
