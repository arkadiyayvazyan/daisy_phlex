module Views
  module Home
    class Index < Base
      def view_template
        span { "Hello, world!" }
        button(class: "btn btn-primary") { "Click me" }
      end
    end
  end
end
