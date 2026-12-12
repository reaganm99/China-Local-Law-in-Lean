import Std

/- 《上海市水产养殖保护规定》
上海市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
-/

namespace LocalLaw.«上海市».«上海市水产养殖保护规定»

/- 原文
第十二条　在渔业水域内设置渔箔、渔簖等生产设施，不得影响引水、排水和航道畅通。
-/

/- 渔业水域中设置生产设施。设置渔箔、渔簖等设施时不得影响引水、排水或航道畅通。 -/
def facilityRespectsWaterway (affectsIntake affectsDrainage affectsNavigation : Bool) : Prop :=
  affectsIntake = false ∧ affectsDrainage = false ∧ affectsNavigation = false

theorem navigationImpactViolates (affectsIntake affectsDrainage : Bool) :
    ¬ facilityRespectsWaterway affectsIntake affectsDrainage true := by
  intro h
  cases h.2.2

example : facilityRespectsWaterway false false false := by
  unfold facilityRespectsWaterway
  decide
example : ¬ facilityRespectsWaterway false true false := by
  unfold facilityRespectsWaterway
  decide

/- 原文
第二十条　各级渔政监督管理机构的渔政检查员，由市渔政监督管理机构统一考核，发给渔政检查员证。
渔政检查员在执行任务时，必须统一标志，出示渔政检查员证件，秉公执法。被检查的单位和个人应服从检查。
-/

/- 渔政检查员执行任务。执行任务时须统一标志、出示检查员证件，并秉公执法。 -/
def inspectionMeetsDuties (uniformMark showsCredential impartial : Bool) : Prop :=
  uniformMark = true ∧ showsCredential = true ∧ impartial = true

theorem missingCredentialViolates (uniformMark impartial : Bool) :
    ¬ inspectionMeetsDuties uniformMark false impartial := by
  intro h
  cases h.2.1

example : inspectionMeetsDuties true true true := by unfold inspectionMeetsDuties; decide
example : ¬ inspectionMeetsDuties false true true := by unfold inspectionMeetsDuties; decide

end LocalLaw.«上海市».«上海市水产养殖保护规定»
