---@meta

--- Auto-generated from Facepunch.Steamworks.Win64
--- Namespace: Steamworks.Ugc

---@class CS.Steamworks.Ugc.Item
--- Additional previews of this item or collection, available only from WithAdditionalPreviews(true) queries
---@field AdditionalPreviews CS.Steamworks.Data.UgcAdditionalPreview[]
--- The URl to view this item's changelog
---@field ChangelogUrl string
--- The URL to view the comments on this item
---@field CommentsUrl string
--- App Id of the app that will consume this item.
---@field ConsumerApp CS.Steamworks.AppId
--- Time when the published item was created
---@field Created CS.System.DateTime
--- App Id of the app that created this item
---@field CreatorApp CS.Steamworks.AppId
--- The description of this item, in your local language if available
---@field Description string
---@field Directory string
--- The URL to discuss this item
---@field DiscussUrl string
--- If we're downloading our current progress as a delta betwen 0-1
---@field DownloadAmount number
--- If we're downloading, how much we've downloaded
---@field DownloadBytesDownloaded integer
--- If we're downloading, how big the total download is
---@field DownloadBytesTotal integer
--- The actual ID of this file
---@field Id CS.Steamworks.Data.PublishedFileId
--- If installed, the time and date of installation
---@field InstallTime CS.System.DateTime | nil
--- If we're installed, how big is the install
---@field InstalledSize integer
--- Whether the developer of this app has specifically flagged this item as accepted in the Workshop
---@field IsAcceptedForUse boolean
--- True if this item has been banned
---@field IsBanned boolean
---@field IsDownloadPending boolean
---@field IsDownloading boolean
---@field IsInstalled boolean
---@field IsSubscribed boolean
--- A dictionary of key value tags for this item, only available from queries WithKeyValueTags(true)
---@field KeyValueTags table<string, string>
---@field LatestUpdateTime CS.System.DateTime
--- The metadata string for this item, only available from queries WithMetadata(true)
---@field Metadata string
---@field NeedsUpdate boolean
---@field NumComments string
---@field NumFavorites string
---@field NumFollowers string
---@field NumPlaytimeSessions string
---@field NumPlaytimeSessionsDuringTimePeriod string
---@field NumSecondsPlayed string
---@field NumSecondsPlayedDuringTimePeriod string
---@field NumSubscriptions string
---@field NumUniqueFavorites string
---@field NumUniqueFollowers string
---@field NumUniqueSubscriptions string
---@field NumUniqueWebsiteViews string
--- User who created this content
---@field Owner CS.Steamworks.Friend
--- The URL to the preview image for this item
---@field PreviewImageUrl string
---@field ReportScore string
---@field Result CS.Steamworks.Result
--- The bayesian average for up votes / total votes, between [0,1]
---@field Score number
--- File size as returned by Steamworks, no download/install required
---@field SizeOfFileInBytes integer
---@field private State CS.Steamworks.ItemState
--- The URL to view this items stats online
---@field StatsUrl string
--- A list of tags for this item, all lowercase
---@field Tags string[]
--- The given title of this item
---@field Title string
--- Time when the published item was last updated
---@field Updated CS.System.DateTime
--- Return a URL to view this item online
---@field Url string
--- The item's visibility, i.e. public, friends-only, unlisted or private
---@field Visibility CS.Steamworks.Ugc.Visibility
--- The number of downvotes of this item
---@field VotesDown integer
--- The number of upvotes of this item
---@field VotesUp integer
--- Dependencies/children of this item or collection, available only from WithDependencies(true) queries
---@field Children CS.Steamworks.Data.PublishedFileId[]
---@field package _id CS.Steamworks.Data.PublishedFileId
---@field package details CS.Steamworks.Data.SteamUGCDetails_t
---@overload fun(id: CS.Steamworks.Data.PublishedFileId): CS.Steamworks.Ugc.Item
CS.Steamworks.Ugc.Item = {}

---@async
---@param child CS.Steamworks.Data.PublishedFileId
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.AddDependency(child) end

--- Adds item to user favorite list
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.AddFavorite() end

---@async
---@param progress fun(obj: number)
---@param milisecondsUpdateDelay? integer
---@param ct CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.DownloadAsync(progress, milisecondsUpdateDelay, ct) end

--- Edit this item
---@return CS.Steamworks.Ugc.Editor
function CS.Steamworks.Ugc.Item.Edit() end

---@package
---@param details CS.Steamworks.Data.SteamUGCDetails_t
---@return CS.Steamworks.Ugc.Item
function CS.Steamworks.Ugc.Item.From(details) end

---@async
---@param id CS.Steamworks.Data.PublishedFileId
---@param maxageseconds? integer
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Ugc.Item | nil>
function CS.Steamworks.Ugc.Item.GetAsync(id, maxageseconds) end

--- Gets the current users vote on the item
---@async
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Ugc.UserItemVote | nil>
function CS.Steamworks.Ugc.Item.GetUserVote() end

--- A case insensitive check for tag
---@param find string
---@return boolean
function CS.Steamworks.Ugc.Item.HasTag(find) end

---@async
---@param child CS.Steamworks.Data.PublishedFileId
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.RemoveDependency(child) end

--- Removes item from user favorite list
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.RemoveFavorite() end

--- Allows the user to subscribe to this item
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.Subscribe() end

--- Allows the user to unsubscribe from this item
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Ugc.Item.Unsubscribe() end

--- Allows the user to rate a workshop item up or down.
---@async
---@param up boolean
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Result | nil>
function CS.Steamworks.Ugc.Item.Vote(up) end
