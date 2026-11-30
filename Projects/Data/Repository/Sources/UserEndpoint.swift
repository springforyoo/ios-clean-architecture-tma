import Foundation

/// GitHub 사용자 API 주소를 만듭니다.
enum UserEndpoint {
    /// 아이디로 사용자 정보를 조회합니다.
    case user(login: String)

    /// 요청할 주소입니다.
    var url: URL {
        get throws {
            switch self {
            case let .user(login):
                guard let url = URL(string: "https://api.github.com/users/\(login)") else {
                    throw URLError(.badURL)
                }
                return url
            }
        }
    }
}
