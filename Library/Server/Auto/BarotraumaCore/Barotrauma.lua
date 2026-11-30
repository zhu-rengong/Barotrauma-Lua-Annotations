---@meta
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@enum Barotrauma.AchievementStat
CS.Barotrauma.AchievementStat = {
    GameLaunchCount = 0,
    MonstersKilled = 1,
    HumansKilled = 2,
    KMsTraveled = 3,
    HoursInEditor = 4,
    MetersTraveled = 5,
    MinutesInEditor = 6,
}

---@class Barotrauma.Either<T, U>: System.Object
CS.Barotrauma.Either = {}

---@nodiscard
---@generic T
---@generic U
---@overload fun(): System.Boolean, U
---@return System.Boolean
---@return T # t
function CS.Barotrauma.Either.TryGet() end

---@nodiscard
---@generic T
---@generic U
---@return System.String
function CS.Barotrauma.Either.ToString() end

---@nodiscard
---@generic T
---@generic U
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Either.Equals(obj) end

---@nodiscard
---@generic T
---@generic U
---@return System.Int32
function CS.Barotrauma.Either.GetHashCode() end

---@nodiscard
---@generic T
---@generic U
---@generic V
---@param generic0 userdata
---@return System.Boolean
---@return V # v
function CS.Barotrauma.Either.TryCast(generic0) end

---@nodiscard
---@generic T
---@generic U
---@generic V
---@param generic0 userdata
---@param t fun(arg: T): V
---@param u fun(arg: U): V
---@return V
function CS.Barotrauma.Either.Match(generic0, t, u) end

---@class Barotrauma.Identifier: System.ValueType
---@field Value System.String
---@field HashCode System.Int32
---@field IsEmpty System.Boolean
---@field private value System.String
---@field private hashCode System.Lazy<System.Int32>
---@field Empty Barotrauma.Identifier
---@field private emptyHash System.Int32
---@field [System.Range] Barotrauma.Identifier
---@field [System.Int32] System.Char
---@overload fun(str: System.String): Barotrauma.Identifier
CS.Barotrauma.Identifier = {}

---@nodiscard
---@param id Barotrauma.Identifier
---@return Barotrauma.Identifier
---@return Barotrauma.Identifier # id
function CS.Barotrauma.Identifier.IfEmpty(id) end

---@nodiscard
---@overload fun(subStr: System.String, newStr: System.String): Barotrauma.Identifier
---@param subStr Barotrauma.Identifier
---@param newStr Barotrauma.Identifier
---@return Barotrauma.Identifier
---@return Barotrauma.Identifier # subStr
---@return Barotrauma.Identifier # newStr
function CS.Barotrauma.Identifier.Replace(subStr, newStr) end

---@nodiscard
---@overload fun(subStr: System.String): Barotrauma.Identifier
---@param subStr Barotrauma.Identifier
---@return Barotrauma.Identifier
function CS.Barotrauma.Identifier.Remove(subStr) end

---@nodiscard
---@overload fun(other: Barotrauma.Identifier): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Identifier.Equals(obj) end

---@nodiscard
---@overload fun(id: Barotrauma.Identifier): System.Boolean
---@param str System.String
---@return System.Boolean
function CS.Barotrauma.Identifier.StartsWith(str) end

---@nodiscard
---@overload fun(id: Barotrauma.Identifier): System.Boolean
---@param str System.String
---@return System.Boolean
function CS.Barotrauma.Identifier.EndsWith(str) end

---@nodiscard
---@param suffix System.String
---@return Barotrauma.Identifier
function CS.Barotrauma.Identifier.AppendIfMissing(suffix) end

---@nodiscard
---@param suffix System.String
---@return Barotrauma.Identifier
function CS.Barotrauma.Identifier.RemoveFromEnd(suffix) end

---@nodiscard
---@overload fun(id: Barotrauma.Identifier): System.Boolean, Barotrauma.Identifier
---@param str System.String
---@return System.Boolean
function CS.Barotrauma.Identifier.Contains(str) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Identifier.ToString() end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Identifier.GetHashCode() end

---@nodiscard
---@param obj System.Object
---@return System.Int32
function CS.Barotrauma.Identifier.CompareTo(obj) end

---@private
---@nodiscard
---@param a System.String
---@param b System.String
---@return System.Boolean
function CS.Barotrauma.Identifier.StringEquality(a, b) end

---@nodiscard
---@param c System.Char
---@return System.Int32
function CS.Barotrauma.Identifier.IndexOf(c) end

---@param str System.String
---@return Barotrauma.Identifier
function CS.Barotrauma.Identifier.__new(str) end

---@enum Barotrauma.Alignment
CS.Barotrauma.Alignment = {
    CenterX = 1,
    Left = 2,
    Right = 4,
    CenterY = 8,
    Center = 9,
    CenterLeft = 10,
    CenterRight = 12,
    Top = 16,
    TopCenter = 17,
    TopLeft = 18,
    TopRight = 20,
    Bottom = 32,
    BottomCenter = 33,
    BottomLeft = 34,
    BottomRight = 36,
    Any = 63,
}

---@class Barotrauma.MathUtils: System.Object
CS.Barotrauma.MathUtils = {}

---@nodiscard
---@param vector Microsoft.Xna.Framework.Vector3
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.DiscardZ(vector) end

---@nodiscard
---@param portion System.Single
---@param total System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.Percentage(portion, total) end

---@nodiscard
---@overload fun(i: System.Single, n: System.Single): System.Single
---@param i System.Int32
---@param n System.Int32
---@return System.Int32
function CS.Barotrauma.MathUtils.PositiveModulo(i, n) end

---@nodiscard
---@param x1 System.Double
---@param y1 System.Double
---@param x2 System.Double
---@param y2 System.Double
---@return System.Double
function CS.Barotrauma.MathUtils.Distance(x1, y1, x2, y2) end

---@nodiscard
---@overload fun(x1: System.Int32, y1: System.Int32, x2: System.Int32, y2: System.Int32): System.Int32
---@param x1 System.Double
---@param y1 System.Double
---@param x2 System.Double
---@param y2 System.Double
---@return System.Double
function CS.Barotrauma.MathUtils.DistanceSquared(x1, y1, x2, y2) end

---@nodiscard
---@overload fun(v1: Microsoft.Xna.Framework.Vector2, v2: Microsoft.Xna.Framework.Vector2, amount: System.Single): Microsoft.Xna.Framework.Vector2
---@param t System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.SmoothStep(t) end

---@nodiscard
---@param t System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.SmootherStep(t) end

---@nodiscard
---@param t System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.EaseIn(t) end

---@nodiscard
---@param t System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.EaseOut(t) end

---@nodiscard
---@param current System.Single
---@param target System.Single
---@param velocity System.Single
---@param smoothTime System.Single
---@param deltaTime System.Single
---@return System.Single
---@return System.Single # velocity
function CS.Barotrauma.MathUtils.SmoothDamp(current, target, velocity, smoothTime, deltaTime) end

---@nodiscard
---@overload fun(v: Microsoft.Xna.Framework.Vector3, length: System.Single): Microsoft.Xna.Framework.Vector3
---@param v Microsoft.Xna.Framework.Vector2
---@param length System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.ClampLength(v, length) end

---@nodiscard
---@param rect Microsoft.Xna.Framework.Rectangle
---@param x System.Double
---@param y System.Double
---@return System.Boolean
function CS.Barotrauma.MathUtils.Contains(rect, x, y) end

---@nodiscard
---@overload fun(value: System.Single, div: System.Single): System.Single
---@param vector Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.Round(vector) end

---@nodiscard
---@param v System.Single
---@return System.Int32
function CS.Barotrauma.MathUtils.RoundToInt(v) end

---@nodiscard
---@param value System.Single
---@param div System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.RoundTowardsClosest(value, div) end

---@nodiscard
---@param vector Microsoft.Xna.Framework.Vector2
---@return System.Single
function CS.Barotrauma.MathUtils.VectorToAngle(vector) end

---@nodiscard
---@param vector Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.ToPoint(vector) end

---@nodiscard
---@overload fun(vector: Microsoft.Xna.Framework.Vector2): System.Boolean
---@param value System.Single
---@return System.Boolean
function CS.Barotrauma.MathUtils.IsValid(value) end

---@nodiscard
---@param rect Microsoft.Xna.Framework.Rectangle
---@param amount System.Int32
---@return Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.MathUtils.ExpandRect(rect, amount) end

---@nodiscard
---@param pointA Microsoft.Xna.Framework.Vector2
---@param pointB Microsoft.Xna.Framework.Vector2
---@param pointC Microsoft.Xna.Framework.Vector2
---@return System.Int32
function CS.Barotrauma.MathUtils.VectorOrientation(pointA, pointB, pointC) end

---@nodiscard
---@param from System.Single
---@param to System.Single
---@param step System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.CurveAngle(from, to, step) end

---@nodiscard
---@param angle System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.WrapAngleTwoPi(angle) end

---@nodiscard
---@param angle System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.WrapAnglePi(angle) end

---@nodiscard
---@param from System.Single
---@param to System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.GetShortestAngle(from, to) end

---@nodiscard
---@param from System.Single
---@param to System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.GetMidAngle(from, to) end

---@nodiscard
---@param a System.Single
---@param b System.Single
---@param c System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.SolveTriangleSSS(a, b, c) end

---@nodiscard
---@param angle System.Single
---@return System.Byte
function CS.Barotrauma.MathUtils.AngleToByte(angle) end

---@nodiscard
---@param b System.Byte
---@return System.Single
function CS.Barotrauma.MathUtils.ByteToAngle(b) end

---@nodiscard
---@param a Microsoft.Xna.Framework.Vector2
---@param b Microsoft.Xna.Framework.Vector2
---@param c Microsoft.Xna.Framework.Vector2
---@param d Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.MathUtils.LineSegmentsIntersect(a, b, c, d) end

---@nodiscard
---@param a1 Microsoft.Xna.Framework.Vector2
---@param a2 Microsoft.Xna.Framework.Vector2
---@param b1 Microsoft.Xna.Framework.Vector2
---@param b2 Microsoft.Xna.Framework.Vector2
---@return System.Boolean
---@return Microsoft.Xna.Framework.Vector2 # intersection
function CS.Barotrauma.MathUtils.GetLineSegmentIntersection(a1, a2, b1, b2) end

---@nodiscard
---@param a1 Microsoft.Xna.Framework.Vector2
---@param a2 Microsoft.Xna.Framework.Vector2
---@param b1 Microsoft.Xna.Framework.Vector2
---@param b2 Microsoft.Xna.Framework.Vector2
---@param areLinesInfinite System.Boolean
---@return System.Boolean
---@return Microsoft.Xna.Framework.Vector2 # intersection
function CS.Barotrauma.MathUtils.GetLineIntersection(a1, a2, b1, b2, areLinesInfinite) end

---@nodiscard
---@param a1 Microsoft.Xna.Framework.Vector2
---@param a2 Microsoft.Xna.Framework.Vector2
---@param axisAligned1 Microsoft.Xna.Framework.Vector2
---@param axisAligned2 Microsoft.Xna.Framework.Vector2
---@param isHorizontal System.Boolean
---@return System.Boolean
---@return Microsoft.Xna.Framework.Vector2 # intersection
function CS.Barotrauma.MathUtils.GetAxisAlignedLineIntersection(a1, a2, axisAligned1, axisAligned2, isHorizontal) end

---@nodiscard
---@param a1 Microsoft.Xna.Framework.Vector2
---@param a2 Microsoft.Xna.Framework.Vector2
---@param rect Microsoft.Xna.Framework.Rectangle
---@return System.Boolean
---@return Microsoft.Xna.Framework.Vector2 # intersection
function CS.Barotrauma.MathUtils.GetLineRectangleIntersection(a1, a2, rect) end

---@nodiscard
---@param a1 Microsoft.Xna.Framework.Vector2
---@param a2 Microsoft.Xna.Framework.Vector2
---@param rect Microsoft.Xna.Framework.Rectangle
---@return System.Boolean
---@return Microsoft.Xna.Framework.Vector2 # intersection
function CS.Barotrauma.MathUtils.GetLineWorldRectangleIntersection(a1, a2, rect) end

---@nodiscard
---@param vector Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.FlipX(vector) end

---@nodiscard
---@overload fun(point: Microsoft.Xna.Framework.Point): Microsoft.Xna.Framework.Point
---@param vector Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.FlipY(vector) end

---@nodiscard
---@overload fun(point: Microsoft.Xna.Framework.Point): Microsoft.Xna.Framework.Point
---@param vector Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.YX(vector) end

---@nodiscard
---@param radians System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitXRadians(radians) end

---@nodiscard
---@param radians System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitYRadians(radians) end

---@nodiscard
---@param circlePos Microsoft.Xna.Framework.Vector2
---@param radius System.Single
---@param point1 Microsoft.Xna.Framework.Vector2
---@param point2 Microsoft.Xna.Framework.Vector2
---@param isLineSegment System.Boolean
---@return System.Int32
---@return Microsoft.Xna.Framework.Vector2 | nil # intersection1
---@return Microsoft.Xna.Framework.Vector2 | nil # intersection2
function CS.Barotrauma.MathUtils.GetLineCircleIntersections(circlePos, radius, point1, point2, isLineSegment) end

---@nodiscard
---@param lineA Microsoft.Xna.Framework.Vector2
---@param lineB Microsoft.Xna.Framework.Vector2
---@param point Microsoft.Xna.Framework.Vector2
---@return System.Single
function CS.Barotrauma.MathUtils.LineToPointDistance(lineA, lineB, point) end

---@nodiscard
---@param lineA Microsoft.Xna.Framework.Vector2
---@param lineB Microsoft.Xna.Framework.Vector2
---@param point Microsoft.Xna.Framework.Vector2
---@return System.Single
function CS.Barotrauma.MathUtils.LineToPointDistanceSquared(lineA, lineB, point) end

---@nodiscard
---@overload fun(lineA: Microsoft.Xna.Framework.Vector2, lineB: Microsoft.Xna.Framework.Vector2, point: Microsoft.Xna.Framework.Vector2): System.Single
---@param lineA Microsoft.Xna.Framework.Point
---@param lineB Microsoft.Xna.Framework.Point
---@param point Microsoft.Xna.Framework.Point
---@return System.Double
function CS.Barotrauma.MathUtils.LineSegmentToPointDistanceSquared(lineA, lineB, point) end

---@private
---@nodiscard
---@param line1X System.Double
---@param line1Y System.Double
---@param line2X System.Double
---@param line2Y System.Double
---@param pointX System.Double
---@param pointY System.Double
---@return System.Double
function CS.Barotrauma.MathUtils.LineSegmentToPointDistanceSquared(line1X, line1Y, line2X, line2Y, pointX, pointY) end

---@nodiscard
---@param lineA Microsoft.Xna.Framework.Vector2
---@param lineB Microsoft.Xna.Framework.Vector2
---@param point Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetClosestPointOnLineSegment(lineA, lineB, point) end

---@nodiscard
---@param circlePos Microsoft.Xna.Framework.Vector2
---@param radius System.Single
---@param rect Microsoft.Xna.Framework.Rectangle
---@return System.Boolean
function CS.Barotrauma.MathUtils.CircleIntersectsRectangle(circlePos, radius, rect) end

---@nodiscard
---@param center Microsoft.Xna.Framework.Vector2
---@param radius System.Single
---@param angle System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetPointOnCircumference(center, radius, angle) end

---@nodiscard
---@param center Microsoft.Xna.Framework.Vector2
---@param radius System.Single
---@param points System.Int32
---@param firstAngle? System.Single
---@return Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetPointsOnCircumference(center, radius, points, firstAngle) end

---@nodiscard
---@param vertices System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
---@param center Microsoft.Xna.Framework.Vector2
---@return System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2[]>
function CS.Barotrauma.MathUtils.TriangulateConvexHull(vertices, center) end

---@nodiscard
---@param points System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
---@return System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.MathUtils.GiftWrap(points) end

---@nodiscard
---@param start Microsoft.Xna.Framework.Vector2
---@param __end__ Microsoft.Xna.Framework.Vector2
---@param iterations System.Int32
---@param offsetAmount System.Single
---@param rng System.Random
---@param bounds? Microsoft.Xna.Framework.Rectangle | nil
---@return System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2[]>
function CS.Barotrauma.MathUtils.GenerateJaggedLine(start, __end__, iterations, offsetAmount, rng, bounds) end

---@nodiscard
---@param i System.Int64
---@return System.String
function CS.Barotrauma.MathUtils.GetBytesReadable(i) end

---@param rects System.Collections.Generic.List<Microsoft.Xna.Framework.Rectangle>
---@param point Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesHorizontal(rects, point) end

---@param rects System.Collections.Generic.List<Microsoft.Xna.Framework.Rectangle>
---@param point Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesVertical(rects, point) end

---@nodiscard
---@overload fun(a: Microsoft.Xna.Framework.Vector2, b: Microsoft.Xna.Framework.Vector2, epsilon?: System.Single): System.Boolean
---@param a System.Single
---@param b System.Single
---@param epsilon? System.Single
---@return System.Boolean
function CS.Barotrauma.MathUtils.NearlyEqual(a, b, epsilon) end

---@nodiscard
---@param start Microsoft.Xna.Framework.Vector2
---@param control Microsoft.Xna.Framework.Vector2
---@param __end__ Microsoft.Xna.Framework.Vector2
---@param t System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.Bezier(start, control, __end__, t) end

---@nodiscard
---@param f System.Single
---@param p System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.Pow(f, p) end

---@nodiscard
---@param f System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.Pow2(f) end

---@nodiscard
---@param alignment Barotrauma.Alignment
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.ToVector2(alignment) end

---@nodiscard
---@param point Microsoft.Xna.Framework.Vector2
---@param target Microsoft.Xna.Framework.Vector2
---@param radians System.Single
---@param clockWise? System.Boolean
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePointAroundTarget(point, target, radians, clockWise) end

---@nodiscard
---@param point Microsoft.Xna.Framework.Vector2
---@param radians System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePoint(point, radians) end

---@nodiscard
---@overload fun(corners: Microsoft.Xna.Framework.Vector2[], up: Microsoft.Xna.Framework.Vector2, center: Microsoft.Xna.Framework.Vector2, size: Microsoft.Xna.Framework.Vector2): (Microsoft.Xna.Framework.Vector2[])
---@param up Microsoft.Xna.Framework.Vector2
---@param center Microsoft.Xna.Framework.Vector2
---@param size Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetImaginaryRect(up, center, size) end

---@nodiscard
---@overload fun(c1: Microsoft.Xna.Framework.Vector2, c2: Microsoft.Xna.Framework.Vector2, c3: Microsoft.Xna.Framework.Vector2, c4: Microsoft.Xna.Framework.Vector2, point: Microsoft.Xna.Framework.Vector2): System.Boolean
---@param corners Microsoft.Xna.Framework.Vector2[]
---@param point Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.MathUtils.RectangleContainsPoint(corners, point) end

---@nodiscard
---@param c1 Microsoft.Xna.Framework.Vector2
---@param c2 Microsoft.Xna.Framework.Vector2
---@param c3 Microsoft.Xna.Framework.Vector2
---@param point Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.MathUtils.TriangleContainsPoint(c1, c2, c3, point) end

---@nodiscard
---@param min System.Single
---@param max System.Single
---@param v System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.InverseLerp(min, max, v) end

---@nodiscard
---@param ... System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.Min(...) end

---@nodiscard
---@param ... System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.Max(...) end

---@nodiscard
---@param val System.UInt32
---@return System.UInt32
function CS.Barotrauma.MathUtils.RoundUpToPowerOfTwo(val) end

---@nodiscard
---@param sourceArray Microsoft.Xna.Framework.Vector2[]
---@param newWidth System.Int32
---@param newHeight System.Int32
---@return Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.ResizeVector2Array(sourceArray, newWidth, newHeight) end

---@nodiscard
---@overload fun(current: Microsoft.Xna.Framework.Vector2, target: Microsoft.Xna.Framework.Vector2, maxStep: System.Single): Microsoft.Xna.Framework.Vector2
---@param current System.Single
---@param target System.Single
---@param maxStep System.Single
---@return System.Single
function CS.Barotrauma.MathUtils.MoveTowards(current, target, maxStep) end

---@class Barotrauma.NamedEvent<T>: System.Object
---@field private events System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.Identifier, fun(obj: T)>
---@overload fun(generic0: userdata): Barotrauma.NamedEvent<T>
CS.Barotrauma.NamedEvent = {}

---@generic T
---@param identifier Barotrauma.Identifier
---@param action fun(obj: T)
function CS.Barotrauma.NamedEvent.Register(identifier, action) end

---@generic T
---@param identifier Barotrauma.Identifier
---@param action fun(obj: T)
function CS.Barotrauma.NamedEvent.RegisterOverwriteExisting(identifier, action) end

---@generic T
---@param identifier Barotrauma.Identifier
function CS.Barotrauma.NamedEvent.Deregister(identifier) end

---@generic T
---@param identifier Barotrauma.Identifier
function CS.Barotrauma.NamedEvent.TryDeregister(identifier) end

---@nodiscard
---@generic T
---@param identifier Barotrauma.Identifier
---@return System.Boolean
function CS.Barotrauma.NamedEvent.HasEvent(identifier) end

---@generic T
---@param data T
function CS.Barotrauma.NamedEvent.Invoke(data) end

---@generic T
function CS.Barotrauma.NamedEvent.ClearAll() end

---@generic T
function CS.Barotrauma.NamedEvent.Dispose() end

---@generic T
---@param generic0 userdata
---@return Barotrauma.NamedEvent<T>
function CS.Barotrauma.NamedEvent.__new(generic0) end

---@class Barotrauma.OneOf<T1, T2, T3>: System.ValueType
---@field private value1 Barotrauma.Option<T1>
---@field private value2 Barotrauma.Option<T2>
---@field private value3 Barotrauma.Option<T3>
CS.Barotrauma.OneOf = {}

---@nodiscard
---@generic T1
---@generic T2
---@generic T3
---@overload fun(): System.Boolean, T2
---@overload fun(): System.Boolean, T3
---@return System.Boolean
---@return T1 # t1
function CS.Barotrauma.OneOf.TryGet() end

---@nodiscard
---@generic T1
---@generic T2
---@generic T3
---@return System.String
function CS.Barotrauma.OneOf.ToString() end

---@private
---@nodiscard
---@generic T1
---@generic T2
---@generic T3
---@generic T
---@param generic0 userdata
---@param generic1 userdata
---@param generic2 userdata
---@param generic3 userdata
---@param obj T
---@return System.String
function CS.Barotrauma.OneOf.ObjectToStringWithType(generic0, generic1, generic2, generic3, obj) end

---@class Barotrauma.Option<T>: System.ValueType
---@field private hasValue System.Boolean
---@field private value T
CS.Barotrauma.Option = {}

---@nodiscard
---@generic T
---@return System.Boolean
function CS.Barotrauma.Option.IsSome() end

---@nodiscard
---@generic T
---@return System.Boolean
function CS.Barotrauma.Option.IsNone() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # outValue
function CS.Barotrauma.Option.TryUnwrap() end

---@nodiscard
---@generic T
---@overload fun(some: (fun(obj: T)), none: (fun()))
---@param some fun(arg: T): T
---@param none fun(): T
---@return T
function CS.Barotrauma.Option.Match(some, none) end

---@nodiscard
---@generic T
---@overload fun(fallback: Barotrauma.Option<T>): Barotrauma.Option<T>
---@param fallback T
---@return T
function CS.Barotrauma.Option.Fallback(fallback) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param value T
---@return Barotrauma.Option<T>
function CS.Barotrauma.Option.Some(generic0, value) end

---@nodiscard
---@generic T
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Option.Equals(obj) end

---@nodiscard
---@generic T
---@param otherValue T
---@return System.Boolean
function CS.Barotrauma.Option.ValueEquals(otherValue) end

---@nodiscard
---@generic T
---@return System.Int32
function CS.Barotrauma.Option.GetHashCode() end

---@nodiscard
---@generic T
---@param generic0 userdata
---@return Barotrauma.Option<T>
function CS.Barotrauma.Option.None(generic0) end

---@nodiscard
---@generic T
---@return System.String
function CS.Barotrauma.Option.ToString() end

---@nodiscard
---@generic T
---@generic T1
---@param generic0 userdata
---@return System.Boolean
---@return T1 # outValue
function CS.Barotrauma.Option.TryUnwrap(generic0) end

---@nodiscard
---@generic T
---@generic TType
---@param generic0 userdata
---@param selector fun(arg: T): TType
---@return Barotrauma.Option<TType>
function CS.Barotrauma.Option.Select(generic0, selector) end

---@nodiscard
---@generic T
---@generic TType
---@param generic0 userdata
---@param binder fun(arg: T): Barotrauma.Option<TType>
---@return Barotrauma.Option<TType>
function CS.Barotrauma.Option.Bind(generic0, binder) end

---@nodiscard
---@async
---@generic T
---@generic TType
---@param generic0 userdata
---@param binder fun(arg: T): System.Threading.Tasks.Task<Barotrauma.Option<TType>>
---@return System.Threading.Tasks.Task<Barotrauma.Option<TType>>
function CS.Barotrauma.Option.Bind(generic0, binder) end

---@class Barotrauma.Option: System.Object
---@field None Barotrauma.Option.UnspecifiedNone
CS.Barotrauma.Option = {}

---@nodiscard
---@generic T
---@param generic0 userdata
---@param value T
---@return Barotrauma.Option<T>
function CS.Barotrauma.Option.Some(generic0, value) end

---@class Barotrauma.Range<T>: System.ValueType
---@field Start T
---@field End T
---@field private start T
---@field private end T
---@overload fun(generic0: userdata, start: T, __end__: T): Barotrauma.Range<T>
CS.Barotrauma.Range = {}

---@nodiscard
---@generic T
---@param v T
---@return System.Boolean
---@return T # v
function CS.Barotrauma.Range.Contains(v) end

---@private
---@generic T
function CS.Barotrauma.Range.VerifyStartLessThanEnd() end

---@private
---@generic T
function CS.Barotrauma.Range.VerifyEndGreaterThanStart() end

---@generic T
---@param generic0 userdata
---@param start T
---@param __end__ T
---@return Barotrauma.Range<T>
function CS.Barotrauma.Range.__new(generic0, start, __end__) end

---@class Barotrauma.Result<TSuccess, TFailure>: System.Object
---@field IsSuccess System.Boolean
---@field IsFailure System.Boolean
CS.Barotrauma.Result = {}

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@param generic0 userdata
---@param generic1 userdata
---@param value TSuccess
---@return Barotrauma.Success<TSuccess, TFailure>
function CS.Barotrauma.Result.Success(generic0, generic1, value) end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@param generic0 userdata
---@param generic1 userdata
---@param error TFailure
---@return Barotrauma.Failure<TSuccess, TFailure>
function CS.Barotrauma.Result.Failure(generic0, generic1, error) end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TSuccess # value
function CS.Barotrauma.Result.TryUnwrapSuccess() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TFailure # value
function CS.Barotrauma.Result.TryUnwrapFailure() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.String
function CS.Barotrauma.Result.ToString() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@param generic0 userdata
---@param generic1 userdata
---@return System.ValueTuple<fun(arg: TSuccess): Barotrauma.Result<TSuccess, TFailure>, fun(arg: TFailure): Barotrauma.Result<TSuccess, TFailure>>
function CS.Barotrauma.Result.GetFactoryMethods(generic0, generic1) end

---@generic TSuccess
---@generic TFailure
---@param success fun(obj: TSuccess)
---@param failure fun(obj: TFailure)
function CS.Barotrauma.Result.Match(success, failure) end

---@class Barotrauma.Success<TSuccess, TFailure>: Barotrauma.Result<TSuccess, TFailure>
---@field IsSuccess System.Boolean
---@field Value TSuccess
---@overload fun(generic0: userdata, generic1: userdata, value: TSuccess): Barotrauma.Success<TSuccess, TFailure>
CS.Barotrauma.Success = {}

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TSuccess # value
function CS.Barotrauma.Success.TryUnwrapSuccess() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TFailure # value
function CS.Barotrauma.Success.TryUnwrapFailure() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.String
function CS.Barotrauma.Success.ToString() end

---@generic TSuccess
---@generic TFailure
---@param generic0 userdata
---@param generic1 userdata
---@param value TSuccess
---@return Barotrauma.Success<TSuccess, TFailure>
function CS.Barotrauma.Success.__new(generic0, generic1, value) end

---@class Barotrauma.Failure<TSuccess, TFailure>: Barotrauma.Result<TSuccess, TFailure>
---@field IsSuccess System.Boolean
---@field Error TFailure
---@overload fun(generic0: userdata, generic1: userdata, error: TFailure): Barotrauma.Failure<TSuccess, TFailure>
CS.Barotrauma.Failure = {}

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TSuccess # value
function CS.Barotrauma.Failure.TryUnwrapSuccess() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.Boolean
---@return TFailure # value
function CS.Barotrauma.Failure.TryUnwrapFailure() end

---@nodiscard
---@generic TSuccess
---@generic TFailure
---@return System.String
function CS.Barotrauma.Failure.ToString() end

---@generic TSuccess
---@generic TFailure
---@param generic0 userdata
---@param generic1 userdata
---@param error TFailure
---@return Barotrauma.Failure<TSuccess, TFailure>
function CS.Barotrauma.Failure.__new(generic0, generic1, error) end

---@class Barotrauma.Result: System.Object
CS.Barotrauma.Result = {}

---@nodiscard
---@generic TSuccess
---@param generic0 userdata
---@param value TSuccess
---@return Barotrauma.Result.UnspecifiedSuccess<TSuccess>
function CS.Barotrauma.Result.Success(generic0, value) end

---@nodiscard
---@generic TFailure
---@param generic0 userdata
---@param value TFailure
---@return Barotrauma.Result.UnspecifiedFailure<TFailure>
function CS.Barotrauma.Result.Failure(generic0, value) end

---@deprecated
---@class Barotrauma.Option.UnspecifiedNone: System.ValueType
CS.Barotrauma.Option.UnspecifiedNone = {}

---@deprecated
---@class Barotrauma.Result.UnspecifiedSuccess<TSuccess>: System.ValueType
---@field package Value TSuccess
CS.Barotrauma.Result.UnspecifiedSuccess = {}

---@deprecated
---@class Barotrauma.Result.UnspecifiedFailure<TFailure>: System.ValueType
---@field package Value TFailure
CS.Barotrauma.Result.UnspecifiedFailure = {}
