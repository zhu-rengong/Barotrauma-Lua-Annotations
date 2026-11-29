---@meta
--- Auto-generated from Facepunch.Steamworks.Win64
--- Namespace: Steamworks.Ugc

---@class Steamworks.Ugc.Item: System.ValueType
---@field Id Steamworks.Data.PublishedFileId
---@field Title System.String
---@field Description System.String
---@field Tags System.String[]
---@field KeyValueTags System.Collections.Generic.Dictionary<System.String, System.String>
---@field CreatorApp Steamworks.AppId
---@field ConsumerApp Steamworks.AppId
---@field Owner Steamworks.Friend
---@field Score System.Single
---@field Created System.DateTime
---@field Updated System.DateTime
---@field LatestUpdateTime System.DateTime
---@field Visibility Steamworks.Ugc.Visibility
---@field IsBanned System.Boolean
---@field IsAcceptedForUse System.Boolean
---@field VotesUp System.UInt32
---@field VotesDown System.UInt32
---@field AdditionalPreviews Steamworks.Data.UgcAdditionalPreview[]
---@field IsInstalled System.Boolean
---@field IsDownloading System.Boolean
---@field IsDownloadPending System.Boolean
---@field IsSubscribed System.Boolean
---@field NeedsUpdate System.Boolean
---@field Directory System.String
---@field DownloadBytesTotal System.Int64
---@field DownloadBytesDownloaded System.Int64
---@field InstalledSize System.Int64
---@field InstallTime System.DateTime | nil
---@field SizeOfFileInBytes System.Int64
---@field DownloadAmount System.Single
---@field private State Steamworks.ItemState
---@field Url System.String
---@field ChangelogUrl System.String
---@field CommentsUrl System.String
---@field DiscussUrl System.String
---@field StatsUrl System.String
---@field NumSubscriptions System.UInt64
---@field NumFavorites System.UInt64
---@field NumFollowers System.UInt64
---@field NumUniqueSubscriptions System.UInt64
---@field NumUniqueFavorites System.UInt64
---@field NumUniqueFollowers System.UInt64
---@field NumUniqueWebsiteViews System.UInt64
---@field ReportScore System.UInt64
---@field NumSecondsPlayed System.UInt64
---@field NumPlaytimeSessions System.UInt64
---@field NumComments System.UInt64
---@field NumSecondsPlayedDuringTimePeriod System.UInt64
---@field NumPlaytimeSessionsDuringTimePeriod System.UInt64
---@field PreviewImageUrl System.String
---@field Metadata System.String
---@field Result Steamworks.Result
---@field package details Steamworks.Data.SteamUGCDetails_t
---@field package _id Steamworks.Data.PublishedFileId
---@field Children Steamworks.Data.PublishedFileId[]
---@overload fun(id: Steamworks.Data.PublishedFileId): Steamworks.Ugc.Item
CS.Steamworks.Ugc.Item = {}

---@nodiscard
---@async
---@param id Steamworks.Data.PublishedFileId
---@param maxageseconds? System.Int32
---@return System.Threading.Tasks.Task<Steamworks.Ugc.Item | nil>
function CS.Steamworks.Ugc.Item.GetAsync(id, maxageseconds) end

---@package
---@nodiscard
---@param details Steamworks.Data.SteamUGCDetails_t
---@return Steamworks.Ugc.Item
function CS.Steamworks.Ugc.Item.From(details) end

---@nodiscard
---@param find System.String
---@return System.Boolean
function CS.Steamworks.Ugc.Item.HasTag(find) end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.Subscribe() end

---@nodiscard
---@async
---@param progress? fun(obj: System.Single)
---@param milisecondsUpdateDelay? System.Int32
---@param ct? System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.DownloadAsync(progress, milisecondsUpdateDelay, ct) end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.Unsubscribe() end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.AddFavorite() end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.RemoveFavorite() end

---@nodiscard
---@async
---@param up System.Boolean
---@return System.Threading.Tasks.Task<Steamworks.Result | nil>
function CS.Steamworks.Ugc.Item.Vote(up) end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<Steamworks.Ugc.UserItemVote | nil>
function CS.Steamworks.Ugc.Item.GetUserVote() end

---@nodiscard
---@return Steamworks.Ugc.Editor
function CS.Steamworks.Ugc.Item.Edit() end

---@nodiscard
---@async
---@param child Steamworks.Data.PublishedFileId
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.AddDependency(child) end

---@nodiscard
---@async
---@param child Steamworks.Data.PublishedFileId
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Ugc.Item.RemoveDependency(child) end

---@param id Steamworks.Data.PublishedFileId
---@return Steamworks.Ugc.Item
function CS.Steamworks.Ugc.Item.__new(id) end
