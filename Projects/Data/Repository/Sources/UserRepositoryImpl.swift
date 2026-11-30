import Foundation
import Domain
import Core
import DataDTO

/// GitHub API로 사용자 정보를 가져오는 UserRepository 구현입니다.
public struct UserRepositoryImpl: UserRepository {
    private let client: NetworkClient

    public init(client: NetworkClient = NetworkClient()) {
        self.client = client
    }

    /// 아이디로 GitHub 사용자 정보를 받아 User로 바꿔 돌려줍니다.
    public func fetchUser(login: String) async throws -> User {
        let url = try UserEndpoint.user(login: login).url
        let data = try await client.request(url)

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let dto = try decoder.decode(UserDTO.self, from: data)

        return dto.toEntity()
    }
}
