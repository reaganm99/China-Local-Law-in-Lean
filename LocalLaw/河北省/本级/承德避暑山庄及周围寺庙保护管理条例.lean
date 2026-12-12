import Std

/- 《承德避暑山庄及周围寺庙保护管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-05-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
-/

namespace LocalLaw.«河北省».«本级».«承德避暑山庄及周围寺庙保护管理条例»

/- 原文
第十四条　承德避暑山庄及周围寺庙重点保护区内，除古建筑物、附属建筑物保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程和复原工程外，不得进行任何建设工程。现存的非文物建筑应当按照规划逐步拆除。
-/

/- 重点保护区内建设工程。建设工程禁令排除保护工程和复原工程 -/
inductive ProjectKind where
  | conservation
  | restoration
  | ordinary
  deriving DecidableEq

def keyZoneProjectProhibited (inside : Bool) (kind : ProjectKind) : Bool :=
  inside && decide (kind = .ordinary)

theorem ordinaryProjectProhibitedInside (inside : Bool) :
    keyZoneProjectProhibited inside .ordinary = inside := by
  cases inside <;> decide

example : keyZoneProjectProhibited true .ordinary = true := by decide
example : keyZoneProjectProhibited true .restoration = false := by decide
example : keyZoneProjectProhibited true .conservation = false := by decide
example : keyZoneProjectProhibited false .ordinary = false := by decide

/- 原文
第二十三条　承德避暑山庄及周围寺庙设立必要的服务机构和设施，由文物行政部门统一规划，其设置与布局应当确保文物安全和历史风貌不受损害。
-/

/- 必要的服务机构和设施的设置与布局。文物行政部门统一规划，设置与布局须同时保护文物安全和历史风貌 -/
def serviceLayoutMeetsRequirements
    (plannedByHeritageAuthority heritageSafe historicCharacterPreserved : Bool) : Bool :=
  plannedByHeritageAuthority && heritageSafe && historicCharacterPreserved

theorem layoutRequiresPreservingHistoricCharacter (preserved : Bool) :
    serviceLayoutMeetsRequirements true true preserved = preserved := by
  cases preserved <;> decide

example : serviceLayoutMeetsRequirements true true true = true := by decide
example : serviceLayoutMeetsRequirements true true false = false := by decide
example : serviceLayoutMeetsRequirements true false true = false := by decide
example : serviceLayoutMeetsRequirements false true true = false := by decide

end LocalLaw.«河北省».«本级».«承德避暑山庄及周围寺庙保护管理条例»
