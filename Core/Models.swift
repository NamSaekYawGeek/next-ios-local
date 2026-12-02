import Foundation

// Local domain models inspired by the recovered field labels, not a wire API contract.
struct AnimeEpisode: Codable, Identifiable, Hashable {
    var id: Int64
    var episodeNumber: Double?
    var kind: String?
    var title: String
    var description: String? = nil
    var durationSeconds: Int? = nil
    var releaseDate: String? = nil
    var availableAt: String? = nil
    var staleUpdateEligibleAt: String? = nil
    var localFilename: String? = nil // prototype-only
    var displayNumber: String { episodeNumber.map { String(format: "%g", $0) } ?? "—" }
}
struct Anime: Codable, Identifiable, Hashable {
    var id: Int64
    var title: String
    var titleOriginal: String? = nil
    var description: String = ""
    var releaseYear: Int? = nil
    var format: String? = nil
    var bangumiScore: Double? = nil
    var metaTags: [String] = []
    var episodes: [AnimeEpisode] = [] // local aggregate
}
struct PlayProgress: Codable, Equatable {
    var episodeId: Int64
    var positionMs: Int
    var durationMs: Int?
    var lastPlayedAt: Date
    var lastPlayerCode: String? = nil
}
struct DanmakuItem: Codable, Identifiable, Equatable {
    var id: Int64
    var timeSeconds: Double
    var text: String
    var color: String = "#FFFFFF"
    var mode: String = "scroll"
}
struct PlayUiState {
    var animeId: Int64
    var episodeId: Int64
    var chromeVisible = true
    var screenLocked = false
    var danmakuEnabled = true
    var speed: Float = 1
    var progressSeconds: Double = 0
}
struct LocalLibrary: Codable {
    var anime: [Anime]
    var favorites: Set<Int64> = []
    var progress: [Int64: PlayProgress] = [:]
    var danmaku: [Int64: [DanmakuItem]] = [:]
    static let sample = LocalLibrary(anime: [Anime(id: 1, title: "本地动画示例", description: "此条目为原创测试数据。选择本地视频即可验证播放。", releaseYear: 2026, format: "DEMO", metaTags: ["本地", "测试"], episodes: [AnimeEpisode(id: 11, episodeNumber: 1, kind: "episode", title: "第一集"), AnimeEpisode(id: 12, episodeNumber: 1.5, kind: "special", title: "特别篇")])])
}

// Pure media-time layout. Pauses and seeks are reflected without wall-clock timers.
struct DanmakuPlacement: Equatable {
    let item: DanmakuItem
    let lane: Int
    let lifetime: Double
    func fraction(at time: Double) -> Double { (time - item.timeSeconds) / lifetime }
}
struct DanmakuLayout {
    static func schedule(_ items: [DanmakuItem], lanes: Int, lifetime: Double) -> [DanmakuPlacement] {
        guard lanes > 0, lifetime.isFinite, lifetime > 0 else { return [] }
        var free = Array(repeating: -Double.infinity, count: lanes)
        var result: [DanmakuPlacement] = []
        for item in items.filter({ $0.timeSeconds.isFinite && $0.timeSeconds >= 0 }).sorted(by: { ($0.timeSeconds, $0.id) < ($1.timeSeconds, $1.id) }) {
            guard let lane = free.firstIndex(where: { $0 <= item.timeSeconds }) else { continue }
            result.append(DanmakuPlacement(item: item, lane: lane, lifetime: lifetime))
            free[lane] = item.timeSeconds + lifetime
        }
        return result
    }
}
