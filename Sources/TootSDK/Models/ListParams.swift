// Created by konstantin on 19/12/2022.
// Copyright (c) 2022. All rights reserved.

import Foundation

/// Params to change a list of users
public struct ListParams: Codable, Sendable {
    /// The user-defined title of the list.
    public var title: String
    /// The user-defined title of the list.
    public var repliesPolicy: OpenEnum<ListRepliesPolicy>?
    /// Whether members of this list need to get removed from the “Home” feed.
    ///
    /// Check ``TootFeature/listExclusive`` to see whether the server supports this option.
    public var exclusive: Bool?

    public init(title: String, repliesPolicy: ListRepliesPolicy? = nil, exclusive: Bool? = nil) {
        self.title = title
        self.repliesPolicy = .optional(repliesPolicy)
        self.exclusive = exclusive
    }
}
