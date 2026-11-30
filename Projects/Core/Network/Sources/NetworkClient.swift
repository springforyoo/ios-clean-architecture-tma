import Foundation

/// URL로 요청을 보내고 응답 데이터를 돌려줍니다.
public struct NetworkClient: Sendable {
    public init() {}

    /// 주소로 요청을 보내고 받은 데이터를 그대로 돌려줍니다.
    public func request(_ url: URL) async throws -> Data {
        let (data, _) = try await URLSession.shared.data(from: url)
        return data
    }
}
