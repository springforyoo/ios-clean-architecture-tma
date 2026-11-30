import Foundation

/// 앱에서 사용하는 GitHub 사용자 정보입니다.
public struct User: Equatable, Sendable {
    /// GitHub 사용자 고유 번호입니다.
    public let id: Int
    /// GitHub 아이디입니다.
    public let login: String
    /// 프로필에 설정한 이름입니다.
    public let name: String?
    /// 프로필 이미지 주소입니다.
    public let avatarURL: URL?
    /// 자기소개입니다.
    public let bio: String?
    /// 공개 저장소 개수입니다.
    public let publicRepos: Int

    public init(
        id: Int,
        login: String,
        name: String?,
        avatarURL: URL?,
        bio: String?,
        publicRepos: Int
    ) {
        self.id = id
        self.login = login
        self.name = name
        self.avatarURL = avatarURL
        self.bio = bio
        self.publicRepos = publicRepos
    }
}
