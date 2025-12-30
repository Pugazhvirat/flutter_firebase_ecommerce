abstract class UseCase<Type, Params> {
  Future<Type> call({Params params}); //param come from presentation layer
}
// Type = Either<String, String> → result (success or failure)

// Params = UserCreationReq → data coming from UI (email, password, etc.)
