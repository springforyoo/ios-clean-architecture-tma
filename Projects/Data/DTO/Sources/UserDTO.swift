import Foundation
import Domain

/// GitHub 사용자 API 응답을 그대로 담습니다.
public struct UserDTO: Decodable, Sendable {
    /// GitHub 사용자 고유 번호입니다.
    let id: Int
    /// GitHub 아이디입니다.
    let login: String
    /// 프로필에 설정한 이름입니다.
    let name: String?
    /// 프로필 이미지 주소 문자열입니다. JSON의 avatar_url입니다.
    let avatarUrl: String?
    /// 자기소개입니다.
    let bio: String?
    /// 공개 저장소 개수입니다. JSON의 public_repos입니다.
    let publicRepos: Int

    /// 앱에서 사용하는 User로 바꿉니다.
    public func toEntity() -> User {
        User(
            id: id,
            login: login,
            name: name,
            avatarURL: avatarUrl.flatMap(URL.init(string:)),
            bio: bio,
            publicRepos: publicRepos
        )
    }
}
