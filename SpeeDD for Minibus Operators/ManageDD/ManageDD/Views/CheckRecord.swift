import SwiftUI

struct CheckRecordView: View {
    @EnvironmentObject var viewModel: DriverRecordViewModel
    @State private var sortAscending: Bool = true
    @State private var filterDate: Date? = nil

    var body: some View {
        VStack {
            Image("header")
            
            VStack {
                // Filter control
                HStack {
                    DatePicker("Filter by Date", selection: Binding($filterDate, replacingNilWith: Date()), displayedComponents: .date)
                        .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(action: {
                        filterDate = nil
                    }) {
                        Image(systemName: "calendar")
                            .font(.title2)
                    }
                    .padding(.trailing)
                }
                .padding()
                .cornerRadius(10)
                .padding([.leading, .trailing, .top])
                
                // Table header
                HStack {
                    Text("Name")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text("License")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text("Date and Time")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding([.leading, .trailing, .top])
                
                // Records table
                VStack {
                    List(filteredAndSortedRecords) { driver in
                        HStack {
                            Text(driver.name)
                            Spacer()
                            Text(driver.license)
                                .foregroundStyle(Constants.primaryMain)
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text(driver.dateTime, style: .time)
                                Text(driver.dateTime, style: .date)
                            }
                        }
                        .padding()
                        .listRowBackground(Color(red: 0.95, green: 0.95, blue: 0.97))  // Set background color for each row
                    }
                    .listStyle(PlainListStyle())  // Use PlainListStyle for better control
                    .background(Color(red: 0.95, green: 0.95, blue: 0.97))  // Set background color for the list
                }
            }
        }
        .background(Color(red: 0.95, green: 0.95, blue: 0.97))
    }

    // Filter and sort logic
    var filteredAndSortedRecords: [Driver] {
        var records = viewModel.drivers
        
        if let filterDate = filterDate {
            let calendar = Calendar.current
            withAnimation {
                records = records.filter { calendar.isDate($0.dateTime, inSameDayAs: filterDate) }
            }
        }
        
        records.sort {
            if sortAscending {
                return $0.dateTime < $1.dateTime
            } else {
                return $0.dateTime > $1.dateTime
            }
        }
        
        return records
    }
}

// Utility extension to provide a default value for optional bindings
extension Binding {
    init(_ source: Binding<Value?>, replacingNilWith nilReplacement: Value) {
        self.init(
            get: { source.wrappedValue ?? nilReplacement },
            set: { newValue in source.wrappedValue = newValue }
        )
    }
}

// Adding Preview
struct CheckRecordView_Previews: PreviewProvider {
    static var previews: some View {
        CheckRecordView().environmentObject(DriverRecordViewModel())
    }
}
