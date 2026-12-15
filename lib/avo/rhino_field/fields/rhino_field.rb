module Avo
  module RhinoField
    module Fields
      class RhinoField < Avo::Fields::BaseField
        # Avo >= 4.2 lets the editor viewport be resized with a persisted height.
        resizable_editor target: "avo-rhino-editor > .trix-content[slot='editor']" if respond_to?(:resizable_editor)

        # Avo >= 4.5.20 passes this to its AI assistant and MCP server, so they write HTML here and not Markdown.
        self.value_format = "HTML" if respond_to?(:value_format=)

        attr_reader :always_show

        def initialize(id, **args, &block)
          super(id, **args, &block)

          hide_on :index

          @always_show = args[:always_show] || false
        end

        def view_component_namespace
          "Avo::Fields::RhinoField"
        end
      end
    end
  end
end
