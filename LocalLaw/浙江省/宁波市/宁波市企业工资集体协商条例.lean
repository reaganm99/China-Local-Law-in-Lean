import Std

/- 《宁波市企业工资集体协商条例》
宁波市人民代表大会常务委员会 · 索引公布日 2014-04-10，施行日 2014-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市企业工资集体协商条例»

/- 原文
第十七条　协商双方应当在举行协商会议的七日前，如实向对方提供协商方案以及与协商方案相关的信息和资料。
企业方提供的信息和资料应当包括工资集体协商所需的本企业上年度的营业收入、净利润、职工工资总额和职工平均工资水平等。
-/

/- 第一款双方会前提供协商方案和资料。距会议至少七日，并如实提供方案及相关信息和资料 -/
def timelyNegotiationMaterial (daysBefore : Nat)
    (truthful proposal relatedMaterial : Bool) : Prop :=
  7 ≤ daysBefore ∧ truthful = true ∧ proposal = true ∧ relatedMaterial = true

theorem negotiationMaterialLate {daysBefore : Nat}
    {truthful proposal relatedMaterial : Bool} (late : daysBefore < 7) :
    ¬ timelyNegotiationMaterial daysBefore truthful proposal relatedMaterial := by
  intro compliant
  exact (Nat.not_le_of_gt late) compliant.1

example : timelyNegotiationMaterial 7 true true true := by
  unfold timelyNegotiationMaterial
  decide
example : ¬ timelyNegotiationMaterial 6 true true true := by
  unfold timelyNegotiationMaterial
  decide

/- 原文
第十八条　协商会议由协商双方共同确定一名记录员，做好会议记录。双方首席代表应当在会议记录上签字确认。
记录员应当保持中立、公正，如实记录，不得泄露协商内容和企业商业秘密。
-/

/- 第一款记录员选定及会议记录确认。协商双方共同确定一名记录员并制作会议记录，双方首席代表均须签字确认 -/
def meetingRecordConfirmed (recorders : Nat)
    (jointlySelected madeRecord employerSigned employeeSigned : Bool) : Prop :=
  recorders = 1 ∧ jointlySelected = true ∧ madeRecord = true ∧
    employerSigned = true ∧ employeeSigned = true

theorem missingEmployeeSignature {recorders : Nat}
    {jointlySelected madeRecord : Bool} :
    ¬ meetingRecordConfirmed recorders jointlySelected madeRecord true false := by
  intro confirmed
  exact Bool.noConfusion confirmed.2.2.2.2

example : meetingRecordConfirmed 1 true true true true := by
  unfold meetingRecordConfirmed
  decide
example : ¬ meetingRecordConfirmed 1 true true true false := by
  unfold meetingRecordConfirmed
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市企业工资集体协商条例»
