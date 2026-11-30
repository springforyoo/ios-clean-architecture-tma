import DomainEntity

/// 사용자 정보를 가져오는 저장소입니다. 구현은 Data 레이어가 담당합니다.
public protocol UserRepository: Sendable {
    /// 아이디로 사용자 정보를 가져옵니다.
    func fetchUser(login: String) async throws -> User
}
