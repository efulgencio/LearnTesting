//
//  ContentView.swift
//  LearnTesting
//
//  Created by efulgencio on 12/10/25.
//

import SwiftUI
import Observation

// Comentaio para hacer commit

struct ContentView: View {
    @State private var vm = PersonViewModel(
        listService: MockPersonListService(),
        nameService: MockPersonNameService()
    )
    @State private var showDetail = false

    var body: some View {
        NavigationStack {
            @Bindable var vm = vm
            List(vm.persons) { person in
                Button {
                    Task {
                        await vm.loadName(for: person.id)
                        showDetail = vm.selectedName != nil
                    }
                } label: {
                    HStack {
                        Text("#\(person.id)")
                            .foregroundStyle(.secondary)
                        Text(person.name)
                    }
                }
            }
            .overlay {
                if vm.isLoading { ProgressView() }
            }
            .task { await vm.loadPersons() }
            .navigationTitle("Persons")
            .toolbar {
                if let name = vm.selectedName {
                    Text("Selected: \(name)")
                }
            }
            .sheet(isPresented: $showDetail, onDismiss: {
                // Optionally reset state
                // vm.selectedName = nil
            }) {
                if let name = vm.selectedName {
                    VStack(spacing: 16) {
                        Text("Detalle")
                            .font(.title)
                        Text("Nombre seleccionado:")
                            .foregroundStyle(.secondary)
                        Text(name)
                            .font(.title2)
                            .bold()
                        Button("Cerrar") {
                            showDetail = false
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    .presentationDetents([.medium])
                } else {
                    VStack(spacing: 16) {
                        Text("Sin datos")
                        Button("Cerrar") { showDetail = false }
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
