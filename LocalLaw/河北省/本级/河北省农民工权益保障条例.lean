import Std

/- 《河北省农民工权益保障条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
-/

namespace LocalLaw.«河北省».«本级».«河北省农民工权益保障条例»

/- 原文
第十四条　招用农民工应当具备用工主体资格。建设单位、建筑施工企业等单位将工程（业务）发包或者分包给不具备用工主体资格的组织或者个人，对该组织或者个人招用的农民工，由建设单位、建筑施工企业等单位承担用工主体责任。
-/

/- 发包或分包情形下的用工主体责任。模型限于条文所列发包或分包单位，考察受领方有无用工主体资格及是否招用农民工 -/
inductive WorkTransfer where
  | contractingOut
  | subcontracting
  | none

def awardingEntityResponsible (transfer : WorkTransfer) (recipientQualified hiredWorker : Bool) :
    Bool :=
  match transfer with
  | .contractingOut | .subcontracting => !recipientQualified && hiredWorker
  | .none => false

theorem unqualifiedRecipientHiringTriggersResponsibility :
    awardingEntityResponsible .contractingOut false true = true ∧
    awardingEntityResponsible .subcontracting false true = true := by decide

example : awardingEntityResponsible .subcontracting false true = true := by decide
example : awardingEntityResponsible .contractingOut true true = false := by decide
example : awardingEntityResponsible .contractingOut false false = false := by decide

/- 原文
第五十九条　用人单位有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令限期支付农民工劳动报酬、经济补偿；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准向农民工支付赔偿金：
（一）拒不支付农民工工资的；
（二）未足额支付农民工工资的；
（三）低于集体合同约定或者当地最低工资标准支付农民工工资的；
（四）解除或者终止劳动合同，未依照规定向农民工支付经济补偿的。
-/

/- 限期支付与逾期赔偿。四类情形至少一项触发限期支付命令，逾期不支付时赔偿金为应付金额的百分之五十至百分之一百；金额以同一货币单位表示 -/
structure PaymentViolations where
  wagesRefused : Bool
  wagesUnderpaid : Bool
  wagesBelowApplicableStandard : Bool
  terminationCompensationUnpaid : Bool

def paymentOrderRequired (v : PaymentViolations) : Bool :=
  v.wagesRefused || v.wagesUnderpaid || v.wagesBelowApplicableStandard ||
    v.terminationCompensationUnpaid

def compensationOrderRequired (v : PaymentViolations) (unpaidAfterDeadline : Bool) : Bool :=
  paymentOrderRequired v && unpaidAfterDeadline

def compensationAmountInRange (due amount : Nat) : Prop :=
  due ≤ 2 * amount ∧ amount ≤ due

theorem compensationEndpointsIncluded (half : Nat) :
    compensationAmountInRange (2 * half) half ∧
    compensationAmountInRange (2 * half) (2 * half) := by
  unfold compensationAmountInRange
  omega

example : compensationOrderRequired ⟨false, true, false, false⟩ true = true := by decide
example : compensationOrderRequired ⟨false, true, false, false⟩ false = false := by decide
example : ¬ compensationAmountInRange 200 201 := by
  unfold compensationAmountInRange
  decide
example : compensationAmountInRange 200 100 := by
  unfold compensationAmountInRange
  decide

end LocalLaw.«河北省».«本级».«河北省农民工权益保障条例»
