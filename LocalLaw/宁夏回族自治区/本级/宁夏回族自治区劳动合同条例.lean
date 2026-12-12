import Std

/- 《宁夏回族自治区劳动合同条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2005-03-25
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区劳动合同条例»

/- 原文
第十二条　订立劳动合同，用人单位的法定代表人、负责人或者其委托代理人应当与劳动者在劳动合同文本上签字或者盖章并注明日期，一式两份，用人单位和劳动者各执一份。
劳动合同当事人可以约定劳动合同的起始时间，未约定起始时间的，以当事人签字或者盖章的时间为准；当事人签字或者盖章时间不一致的，以最后一方签字或者盖章的时间为准。
劳动合同示范文本由自治区劳动保障行政部门制定，并向社会公布。
-/

/- 第二款。有约定的按约定确定起始时间；无约定的按最后一方签字或者盖章的时间确定。 -/
def contractStartDate (agreed : Option Nat) (employerSigned workerSigned : Nat) : Nat :=
  agreed.getD (max employerSigned workerSigned)

theorem laterWorkerSignatureControls (employerSigned workerSigned : Nat)
    (later : employerSigned ≤ workerSigned) :
    contractStartDate none employerSigned workerSigned = workerSigned := by
  simpa [contractStartDate] using Nat.max_eq_right later

example : contractStartDate (some 15) 3 5 = 15 := by decide
example : contractStartDate none 3 5 ≠ 3 := by decide

/- 原文
第十七条　劳动合同当事人可以对由用人单位出资招用、培训或者提供其他特殊待遇的劳动者的服务期作出约定。但约定的服务期限不得超过劳动合同期。
-/

/- 服务期约定。由用人单位出资招用、培训或者提供其他特殊待遇的劳动者可以约定服务期，约定服务期不得超过劳动合同期。 -/
def serviceTermPermitted (fundedRecruitment fundedTraining specialTreatment : Bool)
    (serviceTerm contractTerm : Nat) : Prop :=
  (fundedRecruitment = true ∨ fundedTraining = true ∨ specialTreatment = true) ∧
    serviceTerm ≤ contractTerm

theorem fundingDoesNotExtendContractTerm (serviceTerm contractTerm : Nat)
    (tooLong : contractTerm < serviceTerm) :
    ¬ serviceTermPermitted false true false serviceTerm contractTerm := by
  intro permitted
  exact Nat.not_le_of_lt tooLong permitted.2

example : serviceTermPermitted false true false 12 12 := by unfold serviceTermPermitted; decide
example : ¬ serviceTermPermitted false false false 6 12 := by unfold serviceTermPermitted; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区劳动合同条例»
