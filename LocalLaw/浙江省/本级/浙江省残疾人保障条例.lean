import Std

/- 《浙江省残疾人保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
-/

namespace LocalLaw.«浙江省».«本级».«浙江省残疾人保障条例»

/- 原文
第十七条　师范院校应当有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资。
特殊教育教师的专业资格评审、晋级实行单列。特殊教育教师和从事残疾人工作的手语翻译，享受特殊教育津贴。从事特殊教育满十年的，发给荣誉证书；满十五年并在特殊教育岗位退休的，其特殊教育津贴计入退休金。
-/

/- 从事特殊教育人员的荣誉证书和津贴计入退休金。满十年发给荣誉证书。津贴计入退休金须满十五年且在特殊教育岗位退休。 -/
def qualifiesForSpecialEducationCertificate (years : Nat) : Prop :=
  10 ≤ years

def creditsSpecialEducationAllowance (years : Nat) (retiredInSpecialEducation : Bool) : Prop :=
  15 ≤ years ∧ retiredInSpecialEducation = true

theorem retirementCreditMeetsCertificateThreshold (years : Nat) (position : Bool)
    (eligible : creditsSpecialEducationAllowance years position) :
    qualifiesForSpecialEducationCertificate years := by
  exact Nat.le_trans (by decide : 10 ≤ 15) eligible.1

example : creditsSpecialEducationAllowance 15 true := by
  unfold creditsSpecialEducationAllowance
  decide

example : ¬ creditsSpecialEducationAllowance 20 false := by
  unfold creditsSpecialEducationAllowance
  decide

example : ¬ creditsSpecialEducationAllowance 14 true := by
  unfold creditsSpecialEducationAllowance
  decide

/- 原文
第三十二条　公共交通站所和工具应当配置无障碍设备，标明残疾人专用座椅；公共停车区应当设置方便残疾人的专用停车泊位，并为残疾人停车提供方便和照顾。
-/

/- 公共交通站所和工具的无障碍设备及残疾人专用座椅标识。对公共交通站所和工具检查是否配置无障碍设备及标明残疾人专用座椅。 -/
def meetsPublicTransitAccessibility (equipment seatsMarked : Bool) : Bool :=
  equipment && seatsMarked

theorem equipmentAloneFailsSeatMarkingRequirement (equipment : Bool) :
    meetsPublicTransitAccessibility equipment false = false := by
  cases equipment <;> rfl

example : meetsPublicTransitAccessibility true true = true := by decide
example : meetsPublicTransitAccessibility false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省残疾人保障条例»
