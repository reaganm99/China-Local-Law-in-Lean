import Std

/- 《河北省征兵工作条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
-/

namespace LocalLaw.«河北省».«本级».«河北省征兵工作条例»

/- 原文
第三十七条　公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，通知其户籍所在地的户口登记机关。新兵自批准入伍之日起，按照规定享受现役军人有关待遇保障。新兵家属享受法律法规规定的义务兵家庭优待金和其他优待保障。
-/

/- 条末义务兵家庭优待金及其他优待保障。新兵家属依法律法规享受义务兵家庭优待金和其他优待保障，此处分别抽象两类受相应法律法规约束的权益 -/
def familyBenefitKinds (recruitFamily allowanceProvided otherBenefitsProvided : Bool) : Bool × Bool :=
  (recruitFamily && allowanceProvided, recruitFamily && otherBenefitsProvided)

theorem bothFamilyBenefits (allowanceProvided otherBenefitsProvided : Bool)
    (h : familyBenefitKinds true allowanceProvided otherBenefitsProvided = (true, true)) :
    allowanceProvided = true ∧ otherBenefitsProvided = true := by
  simpa [familyBenefitKinds] using h

example : familyBenefitKinds true true true = (true, true) := by decide
example : familyBenefitKinds false true true = (false, false) := by decide

/- 原文
第三十九条　在征集期间，应征公民被征集服现役，同时被机关、团体、企业事业组织招录或者聘用的，应当优先履行服兵役义务；有关机关、团体、企业事业组织应当支持其应征入伍，有条件的应当允许其延后入职。
被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由原单位发给离职当月的全部工资、奖金以及各种补贴。
被批准服现役的应征公民，是普通高等学校学生的，按照国家和本省有关规定享受优惠政策。
-/

/- 第二款离职当月的工资、奖金及补贴。经批准服现役的机关、团体或企业事业组织工作人员，由原单位发给离职当月的全部工资、奖金以及各种补贴 -/
def departurePaySatisfied (approved employedByCoveredOrganization
    fullWages fullBonuses fullSubsidies : Bool) : Bool :=
  !(approved && employedByCoveredOrganization) || (fullWages && fullBonuses && fullSubsidies)

theorem missingSubsidiesFailsPayment (fullWages fullBonuses : Bool) :
    departurePaySatisfied true true fullWages fullBonuses false = false := by
  simp [departurePaySatisfied]

example : departurePaySatisfied true true true true true = true := by decide
example : departurePaySatisfied true true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省征兵工作条例»
