module LuneCLI
  struct Context
    getter app_name : String
    getter frontend_dir : String
    getter template : String

    def initialize(
      @app_name : String,
      @frontend_dir : String = Lune::DEFAULT_FRONTEND_DIR,
      @template : String = "vanilla",
    )
    end
  end
end
