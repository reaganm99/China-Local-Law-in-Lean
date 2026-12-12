import Std

/- 《宁夏回族自治区电力设施保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2012-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区电力设施保护条例»

/- 原文
第九条　县级以上人民政府应当将城乡电网建设与改造规划纳入城乡建设总体规划。
电力管理部门应当会同住房和城乡建设等有关部门、电力企业编制城乡电网建设与改造规划，经本级人民政府批准后实施。电力企业应当按照规划做好电力设施建设与改造工作。
-/

/- 城乡电网建设与改造规划的纳入、编制和批准。县级以上政府将电网建设改造规划纳入城乡建设总体规划。电力管理部门会同有关部门及电力企业编制，经本级政府批准后实施。 -/
def gridPlanProcedure (included jointPreparation localApproval : Bool) : Bool :=
  included && (jointPreparation && localApproval)

theorem gridPlanRequiresJointPreparationAndApproval
    (included jointPreparation localApproval : Bool)
    (h : gridPlanProcedure included jointPreparation localApproval = true) :
    jointPreparation = true ∧ localApproval = true := by
  cases included <;> cases jointPreparation <;> cases localApproval <;>
    simp_all [gridPlanProcedure]

example : gridPlanProcedure true true true = true := by decide
example : gridPlanProcedure true true false = false := by decide

/- 原文
第十四条　新建、改建、扩建电力设施，应当坚持保护耕地、合理利用土地的原则。
电力设施项目使用土地，应当依照有关法律、法规办理；依法征用土地的，应当支付土地补偿费和安置补偿费。
输电线路工程杆、塔基用地可以不办理用地预审和土地征收（用）手续，应当给予合理补偿。
-/

/- 第二、三款的土地补偿。依法征用土地应支付土地补偿费及安置补偿费。输电线路工程杆、塔基用地适用相应手续例外时仍须给予合理补偿。 -/
inductive CompensationCase where
  | lawfulRequisition
  | towerFootingProcedureException

def compensationCompliant (landUse : CompensationCase)
    (landFee resettlementFee reasonableCompensation : Bool) : Bool :=
  match landUse with
  | .lawfulRequisition => landFee && resettlementFee
  | .towerFootingProcedureException => reasonableCompensation

theorem towerFootingExceptionRetainsReasonableCompensation
    (landFee resettlementFee reasonableCompensation : Bool)
    (h : compensationCompliant .towerFootingProcedureException landFee
      resettlementFee reasonableCompensation = true) :
    reasonableCompensation = true := by
  simpa [compensationCompliant] using h

example : compensationCompliant .towerFootingProcedureException false false true = true := by decide
example : compensationCompliant .lawfulRequisition true false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区电力设施保护条例»
