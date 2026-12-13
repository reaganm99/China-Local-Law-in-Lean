import Std

/- 《鄂尔多斯市停车场建设管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市停车场建设管理条例»

/- 原文
第八条　市人民政府住房和城乡建设部门应当会同自然资源、公安机关交通管理等部门每五年进行一次以城市集中建设区为重点的全市性停车普查，可以根据需要每年进行局部地区专项调查，为编制停车场专项规划提供依据，并将普查结果向社会公布。
-/

/- 全市性停车普查。以城市集中建设区为重点，每五年普查一次并公布结果。 -/
def censusRequirementsMet (intervalYears : Nat) (focusesOnUrbanConstructionArea published : Bool) : Prop :=
  intervalYears = 5 ∧ focusesOnUrbanConstructionArea = true ∧ published = true

theorem publication_required_at_five_year_interval :
    ∀ published, censusRequirementsMet 5 true published ↔ published = true := by
  intro published
  simp [censusRequirementsMet]

example : censusRequirementsMet 5 true true := by
  unfold censusRequirementsMet
  decide

example : ¬ censusRequirementsMet 5 true false := by
  unfold censusRequirementsMet
  decide

example : ¬ censusRequirementsMet 6 true true := by
  unfold censusRequirementsMet
  decide

/- 原文
第十八条　老旧小区、商业街区等停车供需矛盾突出的区域，其周边道路具备节假日、夜间等时段临时性停车条件的，公安机关交通管理部门可以设置时段道路临时停车泊位，并在现场公示停放区域、停放时段等信息。
交通客运换乘场站、学校、医院以及其他客流集中的公共场所周边道路，公安机关交通管理部门根据道路安全通行条件，可以设置临停快走区域，用于机动车临时停靠上下乘客。
-/

/- 周边道路的时段临时停车泊位。停车供需矛盾突出且周边道路具备分时段停车条件时，可以设置泊位。设置后须在现场公示停放区域和时段。 -/
def timedBaySettingMeetsConditions
    (parkingConflict roadsSuitable areaPosted periodPosted : Bool) : Prop :=
  parkingConflict = true ∧ roadsSuitable = true ∧ areaPosted = true ∧ periodPosted = true

theorem parking_period_required_in_onsite_notice :
    ∀ periodPosted, timedBaySettingMeetsConditions true true true periodPosted ↔ periodPosted = true := by
  intro periodPosted
  simp [timedBaySettingMeetsConditions]

example : timedBaySettingMeetsConditions true true true true := by
  unfold timedBaySettingMeetsConditions
  decide

example : ¬ timedBaySettingMeetsConditions true true true false := by
  unfold timedBaySettingMeetsConditions
  decide

example : ¬ timedBaySettingMeetsConditions true false true true := by
  unfold timedBaySettingMeetsConditions
  decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市停车场建设管理条例»
