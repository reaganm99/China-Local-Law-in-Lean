import Std

/- 《浙江省工会劳动法律监督条例》
浙江省人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省工会劳动法律监督条例»

/- 原文
第二十条　劳动者和用人单位不愿协商解决或者协商解决未果的事项，工会劳动法律监督委员会可以对用人单位进行必要的调查，向有关人员了解情况，查阅、复制相关资料。
工会劳动法律监督委员会对用人单位进行调查，应当由两名以上工会劳动法律监督员实施，并出示工会劳动法律监督员证。基层工会未设立工会劳动法律监督委员会且工会劳动法律监督员只有一名的，可以申请上一级工会劳动法律监督委员会进行调查或者由上一级工会劳动法律监督委员会指派工会劳动法律监督员参加调查。
对工会劳动法律监督委员会的调查，用人单位应当配合。用人单位不与工会劳动法律监督员进行沟通，拒绝提供或者提供虚假资料，隐匿、毁灭资料的，工会劳动法律监督员应当如实记录相关情况。
地方总工会劳动法律监督委员会对用人单位进行调查时，根据工作需要，还应当听取企业联合会、工商业联合会等企业方面代表组织的意见。
-/

/- 调查人员与证件。建模实施调查时的最低人数和出示证件要求 -/
def investigationStaffing (supervisors : Nat) (credentialsShown : Bool) : Prop :=
  2 ≤ supervisors ∧ credentialsShown = true

theorem tooFewSupervisorsFail (supervisors : Nat) (credentialsShown : Bool)
    (tooFew : supervisors < 2) : ¬ investigationStaffing supervisors credentialsShown := by
  intro staffing
  exact (Nat.not_lt_of_ge staffing.1) tooFew

example : investigationStaffing 2 true := by
  unfold investigationStaffing
  decide

example : ¬ investigationStaffing 2 false := by
  unfold investigationStaffing
  decide

/- 原文
第二十一条　工会劳动法律监督委员会调查后，认为用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的，应当督促用人单位及时改正；必要时，由工会主席或者副主席签署工会劳动法律监督意见书，送达用人单位。
-/

/- 调查结束后的监督措施。建模调查后认定存在违法侵害行为时的督促改正，并按必要性触发签署和送达意见书 -/
def mustUrgeCorrection (investigationComplete unlawfulInfringementFound : Bool) : Bool :=
  investigationComplete && unlawfulInfringementFound

def mustSignAndDeliverOpinion (investigationComplete unlawfulInfringementFound necessary : Bool) : Bool :=
  mustUrgeCorrection investigationComplete unlawfulInfringementFound && necessary

theorem opinionRequiresUrgingCorrection (investigationComplete unlawfulInfringementFound necessary : Bool)
    (opinion : mustSignAndDeliverOpinion investigationComplete unlawfulInfringementFound necessary = true) :
    mustUrgeCorrection investigationComplete unlawfulInfringementFound = true := by
  cases investigationComplete <;> cases unlawfulInfringementFound <;> cases necessary <;> simp_all [mustSignAndDeliverOpinion, mustUrgeCorrection]

example : mustSignAndDeliverOpinion true true true = true := by decide
example : mustUrgeCorrection true true = true ∧ mustSignAndDeliverOpinion true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省工会劳动法律监督条例»
