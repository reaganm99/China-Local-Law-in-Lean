import Std

/- 《南平市市容和环境卫生管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
-/

namespace LocalLaw.«福建省».«南平市».«南平市市容和环境卫生管理办法»

/- 原文
第二十二条　机动车、非机动车应当按照规定的地点、时段和方式停放。
占用道路、公共场地设置机动车、非机动车临时停车泊位，由所在地的县（市、区）公安机关交通管理部门会同同级市容和环境卫生行政主管部门统一规划。施划机动车、非机动车停车泊位，不得占用绿地、盲道、救护通道、消防通道，不得妨碍消防设施及其他公共设施的使用。
-/

/- 机动车和非机动车停车泊位的施划。施划泊位不得占用绿地、盲道、救护通道、消防通道或妨碍消防设施及其他公共设施的使用 -/
def meetsBayMarkingRestrictions
    (greenSpace tactilePaving ambulanceLane fireLane blocksFireFacilities
      blocksOtherPublicFacilities : Bool) : Prop :=
  greenSpace = false ∧ tactilePaving = false ∧ ambulanceLane = false ∧
  fireLane = false ∧ blocksFireFacilities = false ∧ blocksOtherPublicFacilities = false

theorem bayMarkingFacilities (fireFacilities publicFacilities : Bool) :
    meetsBayMarkingRestrictions false false false false fireFacilities publicFacilities ↔
      fireFacilities = false ∧ publicFacilities = false := by
  constructor
  · intro compliant
    exact compliant.2.2.2.2
  · intro facilities
    exact ⟨rfl, rfl, rfl, rfl, facilities⟩

example : meetsBayMarkingRestrictions false false false false false false := by
  unfold meetsBayMarkingRestrictions
  decide

example : ¬ meetsBayMarkingRestrictions false true false false false false := by
  unfold meetsBayMarkingRestrictions
  decide

end LocalLaw.«福建省».«南平市».«南平市市容和环境卫生管理办法»


/- 《南平市市容和环境卫生管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
-/

namespace LocalLaw.«福建省».«南平市».«南平市市容和环境卫生管理办法».Extra3

/- 原文
第三条　市容和环境卫生工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 全文。市容和环境卫生工作应同时体现统一领导、分级负责、属地管理、公众参与和社会监督五项原则。 -/
structure SanitationGovernance where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def SatisfiesPrinciples (work : SanitationGovernance) : Prop :=
  work.unifiedLeadership = true ∧ work.tieredResponsibility = true ∧
    work.territorialManagement = true ∧ work.publicParticipation = true ∧
    work.socialOversight = true

theorem requiresParticipationAndOversight (work : SanitationGovernance)
    (h : SatisfiesPrinciples work) :
    work.publicParticipation = true ∧ work.socialOversight = true :=
  h.2.2.2

example : SatisfiesPrinciples ⟨true, true, true, true, true⟩ := by
  unfold SatisfiesPrinciples
  decide

example : ¬ SatisfiesPrinciples ⟨true, true, true, true, false⟩ := by
  unfold SatisfiesPrinciples
  decide

end LocalLaw.«福建省».«南平市».«南平市市容和环境卫生管理办法».Extra3
