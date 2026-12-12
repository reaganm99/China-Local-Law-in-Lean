import Std

/- 《东湖国家自主创新示范区条例》
湖北省人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
-/

namespace LocalLaw.«湖北省».«本级».«东湖国家自主创新示范区条例»

/- 原文
第七条　管委会按照精简、统一、效能的原则，在省、市机构编制管理部门核定的机构总数内，自主设立、调整工作机构，并报省、市机构编制管理部门备案。
除法律、行政法规规定外，省、市人民政府有关部门在示范区内不再设立派出机构。依法设立的派出机构应当接受管委会的组织协调。
-/

/- 第一款，管委会自主设立、调整工作机构的总量和备案。设立或调整后的机构总数应在省、市机构编制管理部门核定的总数以内，并向两级机构编制管理部门备案。 -/
def institutionCountAndFilingMet (total cap : Nat)
    (provincialFiling municipalFiling : Prop) : Prop :=
  total ≤ cap ∧ provincialFiling ∧ municipalFiling

theorem atInstitutionCapRequiresBothFilings (cap : Nat) (p m : Prop) :
    institutionCountAndFilingMet cap cap p m ↔ p ∧ m := by
  simp [institutionCountAndFilingMet]

example : institutionCountAndFilingMet 5 5 True True := by
  simp [institutionCountAndFilingMet]

example : ¬ institutionCountAndFilingMet 6 5 True True := by
  unfold institutionCountAndFilingMet
  decide

example : ¬ institutionCountAndFilingMet 5 5 True False := by
  simp [institutionCountAndFilingMet]

/- 原文
第四十七条　示范区进行的创新活动，未能实现预期效果，但同时符合以下情形的，免予追究相关人员的责任：
（一）创新方案的制定和实施不违反法律、法规规定；
（二）相关人员履行了勤勉尽责义务；
（三）未非法谋取私利，未恶意串通损害公共利益和他人合法权益。
-/

/- 未实现预期效果的示范区创新活动的免责条件。活动在示范区进行且未实现预期效果时，方案制定和实施均须合法，人员须勤勉尽责，且无非法谋取私利和恶意串通损害公共利益和他人合法权益的情形。 -/
def innovationExemptionApplies
    (inZone missedExpectedResult lawfulDesign lawfulImplementation diligent
      unlawfulPrivateGain maliciousHarmfulCollusion : Prop) : Prop :=
  inZone ∧ missedExpectedResult ∧ lawfulDesign ∧ lawfulImplementation ∧ diligent ∧
    ¬ unlawfulPrivateGain ∧ ¬ maliciousHarmfulCollusion

theorem maliciousCollusionPrecludesExemption
    (inZone missedExpectedResult lawfulDesign lawfulImplementation diligent
      unlawfulPrivateGain maliciousHarmfulCollusion : Prop)
    (collusion : maliciousHarmfulCollusion) :
    ¬ innovationExemptionApplies inZone missedExpectedResult lawfulDesign
      lawfulImplementation diligent unlawfulPrivateGain maliciousHarmfulCollusion := by
  intro exemption
  exact exemption.2.2.2.2.2.2 collusion

example : innovationExemptionApplies True True True True True False False := by
  simp [innovationExemptionApplies]

example : ¬ innovationExemptionApplies True True True False True False False := by
  simp [innovationExemptionApplies]

example : ¬ innovationExemptionApplies True True True True True False True := by
  simp [innovationExemptionApplies]

end LocalLaw.«湖北省».«本级».«东湖国家自主创新示范区条例»
