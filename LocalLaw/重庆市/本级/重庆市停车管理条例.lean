import Std

/- 《重庆市停车管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-03-26，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
-/

namespace LocalLaw.«重庆市».«本级».«重庆市停车管理条例»

/- 原文
第二十三条　新建、改建、扩建学校、医院、商圈、交通客运换乘场站以及其他客流集中的公共场所，应当在项目用地范围内设置落客区，用于机动车临时停靠上下乘客。
-/

/- 集中客流公共场所建设项目。新建、改建或扩建此类场所时须在项目用地内设置落客区 -/
def requiresOnsiteDropoff (coveredVenue newBuild rebuild extension : Bool) : Bool :=
  coveredVenue && (newBuild || rebuild || extension)

theorem extensionRequiresOnsiteDropoff (newBuild rebuild : Bool) :
    requiresOnsiteDropoff true newBuild rebuild true = true := by
  simp [requiresOnsiteDropoff]

example : requiresOnsiteDropoff true false true false = true := by decide
example : requiresOnsiteDropoff false false true false = false := by decide

/- 原文
第三十六条　既有住宅小区内配建的停车场不能满足业主和物业使用人停车需求的，在不影响道路安全和畅通、不占用消防通道及绿地的情况下，按照物业管理等相关法律法规，可以统筹利用业主共有道路及其他场地设置业主共有的停车泊位。
住宅小区内的停车泊位应当首先满足业主停车需求，拟向社会开放停车场并实施对外经营的，应当遵守物业管理的法律法规。
-/

/- 既有住宅小区利用共有场地增设停车泊位。配建停车场不足且不影响道路安全和畅通、不占用消防通道与绿地，并遵守相关法规，方可利用业主共有场地设置共有停车泊位 -/
def mayAddSharedParking (shortage roadSafe roadClear usesFireAccess usesGreenSpace
    compliesWithLaw : Bool) : Bool :=
  shortage && roadSafe && roadClear && !usesFireAccess && !usesGreenSpace &&
    compliesWithLaw

theorem fireAccessOccupancyBarsSharedParking
    (shortage roadSafe roadClear usesGreenSpace compliesWithLaw : Bool) :
    mayAddSharedParking shortage roadSafe roadClear true usesGreenSpace compliesWithLaw
      = false := by
  simp [mayAddSharedParking]

example : mayAddSharedParking true true true false false true = true := by decide
example : mayAddSharedParking true true true false true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市停车管理条例»
