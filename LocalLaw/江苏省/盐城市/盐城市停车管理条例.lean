import Std

/- 《盐城市停车管理条例》
盐城市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市停车管理条例»

/- 原文
第二十六条　住宅小区物业管理区域内规划用于停放机动车的车位、车库，应当首先满足业主的停车需求。用于出售或者出租的，应当优先出售或者出租给业主。规划用于机动车停放的车位、车库尚未出售的，业主要求承租车位、车库的，建设单位不得只售不租。
禁止在住宅小区业主共有的停车泊位、道路或者其他场地擅自设置地桩、地锁等障碍物，但是依法取得专属使用权的除外。
-/

/- 第二款。住宅小区业主共有的泊位、道路或其他场地，禁止擅自设置地桩、地锁等障碍物，依法取得专属使用权的除外。 -/
def obstacleProhibited (commonArea unauthorizedObstacle lawfulExclusiveUse : Bool) : Bool :=
  commonArea && unauthorizedObstacle && !lawfulExclusiveUse

theorem exclusive_use_exception (commonArea unauthorizedObstacle : Bool) :
    obstacleProhibited commonArea unauthorizedObstacle true = false := by
  simp [obstacleProhibited]

example : obstacleProhibited true true false = true := by decide
example : obstacleProhibited false true false = false := by decide

/- 原文
第二十八条　因紧急情况或者举办大型活动，公共停车场不能满足社会停车需求时，公安机关交通管理部门可以要求公共建筑物配建的停车场向社会开放。
-/

/- 全条。因紧急情况或者举办大型活动，且公共停车场无法满足社会停车需求时，公安机关交通管理部门可以要求公共建筑物配建停车场向社会开放。 -/
def mayRequirePublicOpening (emergency largeEvent publicParkingInsufficient
    accessoryToPublicBuilding : Bool) : Bool :=
  (emergency || largeEvent) && publicParkingInsufficient && accessoryToPublicBuilding

theorem parking_shortfall_required (emergency largeEvent accessoryToPublicBuilding : Bool) :
    mayRequirePublicOpening emergency largeEvent false accessoryToPublicBuilding = false := by
  simp [mayRequirePublicOpening]

example : mayRequirePublicOpening false true true true = true := by decide
example : mayRequirePublicOpening false false true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市停车管理条例»
