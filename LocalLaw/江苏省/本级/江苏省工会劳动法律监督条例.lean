import Std

/- 《江苏省工会劳动法律监督条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
-/

namespace LocalLaw.«江苏省».«本级».«江苏省工会劳动法律监督条例»

/- 原文
第十四条　用人单位应当保障劳动法律监督组织成员履行职责所需的工作条件。劳动法律监督组织成员履行职责需要占用工作时间的，用人单位应当同意，并不得以占用工作时间等为由扣减其工资福利。
劳动法律监督组织成员在任期内，用人单位不得无故调动其工作岗位、降低职级、免除职务或者解除劳动合同；其劳动合同期限短于任期的，自动延长至任期期满，但是个人有严重违反劳动纪律或者规章制度等行为、退休或者本人不愿延长的除外。
-/

/- 第二款劳动合同自动延长条件。合同短于任期且无本款例外时，劳动合同自动延长至任期期满。例外包括严重违反劳动纪律或规章制度等行为、退休或本人不愿延长。 -/
def automaticExtension
    (contractEnd termEnd : Nat) (seriousMisconduct retiring declines : Bool) : Bool :=
  decide (contractEnd < termEnd) && !seriousMisconduct && !retiring && !declines

theorem refusal_precludes_automatic_extension (contractEnd termEnd : Nat)
    (seriousMisconduct retiring : Bool) :
    automaticExtension contractEnd termEnd seriousMisconduct retiring true = false := by
  simp [automaticExtension]

example : automaticExtension 3 5 false false false = true := rfl
example : automaticExtension 3 5 false true false = false := rfl
example : automaticExtension 5 5 false false false = false := rfl

/- 原文
第二十二条　用人单位违反集体合同，侵犯职工劳动权益的，工会可以依法要求用人单位纠正、承担责任；因履行集体合同发生争议，经协商解决不成的，工会可以依法申请仲裁、提起诉讼。
-/

/- 集体合同履行争议中的仲裁和诉讼条件。因履行集体合同发生争议，经协商解决不成，工会可以依法申请仲裁或提起诉讼。 -/
def collectiveDisputeRecourse (performanceDispute negotiationsFailed : Bool) : Bool :=
  performanceDispute && negotiationsFailed

theorem collective_dispute_requires_failed_negotiations (performanceDispute : Bool) :
    collectiveDisputeRecourse performanceDispute false = false := by
  cases performanceDispute <;> rfl

example : collectiveDisputeRecourse true true = true := rfl
example : collectiveDisputeRecourse true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省工会劳动法律监督条例»
