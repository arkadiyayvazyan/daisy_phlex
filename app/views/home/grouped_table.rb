# frozen_string_literal: true

module Views
  module Home
    class GroupedTable < Views::Base
      def view_template
        div(class: "p-8 space-y-8 border shadow-lg") do
          section(class: "space-y-4") do
            div(class: "overflow-x-auto") do
              table(class: "table table-pin-rows") do
                thead do
                  tr do
                    th { "Number" }
                    th { "Effective Date" }
                    th { "Status" }
                    th { }
                    th { }
                  end
                end

                tbody do
                  # United States
                  tr(class: "bg-base-300 font-semibold") do
                    td(colspan: "5") { "United States" }
                  end

                  tr do
                    td(class: "pl-8") { "+1 (617) 838-1300" }
                    td { "May 1, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+1 (212) 555-0123" }
                    td { "June 15, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+1 (415) 555-9876" }
                    td { "March 20, 2024" }
                    td { div(class: "badge badge-sm badge-warning") { "Pending" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  # Canada
                  tr(class: "bg-base-300 font-semibold") do
                    td(colspan: "5") { "Canada" }
                  end

                  tr do
                    td(class: "pl-8") { "+1 (416) 555-3421" }
                    td { "April 10, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+1 (604) 555-7890" }
                    td { "July 5, 2024" }
                    td { div(class: "badge badge-sm badge-error") { "Disconnected" } }
                    td { button(class: "btn btn-sm btn-success btn-outline btn-block") { "Reconnect" } }
                  end

                  # United Kingdom
                  tr(class: "bg-base-300 font-semibold") do
                    td(colspan: "5") { "United Kingdom" }
                  end

                  tr do
                    td(class: "pl-8") { "+44 20 7946 0958" }
                    td { "January 2, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+44 161 496 0123" }
                    td { "August 18, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+44 131 555 7777" }
                    td { "February 28, 2024" }
                    td { div(class: "badge badge-sm badge-warning") { "Pending" } }
                    td { button(class: "btn btn-sm btn-error btn-outline") { "Disconnect" } }
                  end

                  # Australia
                  tr(class: "bg-base-300 font-semibold") do
                    td(colspan: "5") { "Australia" }
                  end

                  tr do
                    td(class: "pl-8") { "+61 2 8765 4321" }
                    td { "September 12, 2024" }
                    td { div(class: "badge badge-sm badge-success") { "Active" } }
                    td { button(class: "btn btn-sm btn-error btn-outline btn-block") { "Disconnect" } }
                  end

                  tr do
                    td(class: "pl-8") { "+61 3 9012 3456" }
                    td { "November 30, 2023" }
                    td { div(class: "badge badge-sm badge-error") { "Disconnected" } }
                    td { button(class: "btn btn-sm btn-success btn-outline btn-block") { "Reconnect" } }
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
