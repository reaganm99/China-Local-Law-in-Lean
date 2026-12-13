import Std

/- 《保定市白洋淀上游生态环境保护条例》
保定市人民代表大会常务委员会 · 索引公布日 2019-03-27，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
-/

namespace LocalLaw.«河北省».«保定市».«保定市白洋淀上游生态环境保护条例»

/- 原文
第十三条　市、县级、乡（镇）、村建立河长制，分级分段分区组织领导本区域内河流、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
市、县级、乡（镇）河长负责组织对相应河流下一级河长实施考核。
-/

/- 河长考核职责。市、县级、乡（镇）河长负责组织对相应河流下一级河长实施考核 -/
inductive RiverChiefLevel where
  | city | county | township | village

def organizesAssessment (level : RiverChiefLevel) (sameRiver immediateSubordinate : Bool) : Bool :=
  match level with
  | .village => false
  | .city | .county | .township => sameRiver && immediateSubordinate

theorem townshipAssessmentScope (sameRiver immediateSubordinate : Bool) :
    organizesAssessment .township sameRiver immediateSubordinate = true ↔
      sameRiver = true ∧ immediateSubordinate = true := by
  cases sameRiver <;> cases immediateSubordinate <;> decide

example : organizesAssessment .county true true = true := by decide
example : organizesAssessment .village true true = false := by decide

/- 原文
第二十条　市、县级人民政府生态环境主管部门对固定污染源实施全过程管理和多污染物协同控制；纳入排污许可管理名录的企业事业单位和其他生产经营者，应当在排放污染物前取得排污许可证。
-/

/- 排污许可时序。纳入排污许可管理名录的企业事业单位和其他生产经营者应在排放污染物前取得许可证 -/
def meetsPermitTiming (listed : Bool) (permitTime : Option Nat) (dischargeTime : Nat) : Prop :=
  listed = true → ∃ issued, permitTime = some issued ∧ issued < dischargeTime

theorem listedDischargeRequiresEarlierPermit (issued discharge : Nat) :
    meetsPermitTiming true (some issued) discharge ↔ issued < discharge := by
  simp [meetsPermitTiming]

example : meetsPermitTiming true (some 3) 4 := by
  exact listedDischargeRequiresEarlierPermit 3 4 |>.mpr (by decide)
example : ¬ meetsPermitTiming true (some 4) 4 := by
  simp [listedDischargeRequiresEarlierPermit]

end LocalLaw.«河北省».«保定市».«保定市白洋淀上游生态环境保护条例»
