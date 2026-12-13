import Std

/- 《保定市城市市容和环境卫生条例》
保定市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
-/

namespace LocalLaw.«河北省».«保定市».«保定市城市市容和环境卫生条例»

/- 原文
第二条　本条例适用于本市行政区域内城市建成区、县级人民政府所在地建成区以及市、县级人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。
建制镇城区，可以参照本条例执行。
-/

/- 本市市容环卫管理活动的直接适用区域。城市建成区、县级政府所在地建成区，以及经市或县政府划定并公布的其他城市化管理区域均纳入直接适用范围 -/
def directlyApplies
    (inMunicipality sanitationActivity cityBuiltUp countySeatBuiltUp urbanManaged designated published : Bool) :
    Prop :=
  inMunicipality = true ∧ sanitationActivity = true ∧
    (cityBuiltUp = true ∨ countySeatBuiltUp = true ∨
      (urbanManaged = true ∧ designated = true ∧ published = true))

theorem designationWithoutPublicationInsufficient :
    ¬ directlyApplies true true false false true true false := by
  unfold directlyApplies
  decide

example : directlyApplies true true false false true true true :=
  ⟨rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩
example : ¬ directlyApplies true false true false false false false := by
  unfold directlyApplies
  decide

/- 原文
第十六条　城市道路、公园、公共广场等公共场所照明设施的设置应当符合城市容貌标准和环境保护要求，按照规划要求建设。公共场所照明设施的设置单位或者管理单位应当加强照明设施的维护管理，做到整洁美观、使用安全、节能环保，并按照规定时间科学合理开闭照明设施。
-/

/- 城市公共场所照明设施设置条件。设置应符合城市容貌标准、环境保护要求并按规划建设 -/
def publicLightingInstallationSatisfied (appearance environment planning : Bool) : Prop :=
  appearance = true ∧ environment = true ∧ planning = true

theorem planningAloneInsufficient (appearance environment : Bool)
    (h : appearance = false ∨ environment = false) :
    ¬ publicLightingInstallationSatisfied appearance environment true := by
  intro installation
  rcases h with ha | he
  · cases ha.symm.trans installation.1
  · cases he.symm.trans installation.2.1

example : publicLightingInstallationSatisfied true true true := ⟨rfl, rfl, rfl⟩
example : ¬ publicLightingInstallationSatisfied true false true :=
  planningAloneInsufficient true false (Or.inr rfl)

end LocalLaw.«河北省».«保定市».«保定市城市市容和环境卫生条例»
