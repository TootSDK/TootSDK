import Foundation
import Testing

@testable import TootSDK

@Suite
struct RelationshipMuteExpiresAtTests {

    @Test func `decodes muting_expires_at timestamp`() throws {
        let json = Data(
            #"""
            {
                "id": "109580351883608424",
                "following": false,
                "requested": false,
                "endorsed": false,
                "followed_by": false,
                "muting": true,
                "muting_notifications": true,
                "muting_expires_at": "2026-06-12T13:45:25.000Z",
                "showing_reblogs": false,
                "notifying": false,
                "blocking": false,
                "domain_blocking": false,
                "blocked_by": false,
                "note": ""
            }
            """#.utf8)

        let result = try TootDecoder().decode(Relationship.self, from: json)

        #expect(result.muting == true)
        #expect(result.mutingExpiresAt == Date(timeIntervalSince1970: 1_781_271_925))
    }

    @Test func `decodes null muting_expires_at as nil`() throws {
        let json = Data(
            #"""
            {
                "id": "109580351883608424",
                "requested": false,
                "muting": true,
                "muting_expires_at": null,
                "domain_blocking": false
            }
            """#.utf8)

        let result = try TootDecoder().decode(Relationship.self, from: json)

        #expect(result.muting == true)
        #expect(result.mutingExpiresAt == nil)
    }
}
