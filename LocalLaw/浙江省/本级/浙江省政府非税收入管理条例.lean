import Std

/- 《浙江省政府非税收入管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省政府非税收入管理条例»

/- 原文
第二十二条　除法定专项用途的政府非税收入实行专款专用的以外，政府非税收入实行收支脱钩管理，不得与执收单位支出挂钩。
政府非税收入执收费用纳入部门预算，执收单位不得在政府非税收入中坐支。
-/

/- 政府非税收入的收支和执收费用管理。法定专项用途收入实行专款专用，其他收入实行收支脱钩且不得与执收单位支出挂钩。执收费用纳入部门预算，执收单位不得坐支。 -/
def revenueManagementCompliant
    (statutorySpecialPurpose earmarked decoupled linkedToCollectorSpending
      collectionCostsBudgeted directlySpent : Bool) : Bool :=
  (if statutorySpecialPurpose then earmarked else decoupled && !linkedToCollectorSpending) &&
    collectionCostsBudgeted && !directlySpent

theorem statutorySpecialPurposeRequiresEarmarking
    (decoupled linkedToCollectorSpending collectionCostsBudgeted directlySpent : Bool) :
    revenueManagementCompliant true false decoupled linkedToCollectorSpending
      collectionCostsBudgeted directlySpent = false := rfl

example : revenueManagementCompliant true true false false true false = true := rfl
example : revenueManagementCompliant false false true true true false = false := rfl
example : revenueManagementCompliant false false true false true true = false := rfl

/- 原文
第二十七条　除省财政部门确定的印制企业外，任何单位和个人不得承印政府非税收入票据。
政府非税收入票据印制企业必须按照省财政部门批准的票据式样和数量印制；禁止向财政部门以外的任何单位和个人提供政府非税收入票据。
-/

/- 政府非税收入票据承印及提供。仅省财政部门确定的企业可承印，承印须符合省财政部门批准的票据式样和数量，印制企业不得向财政部门以外的主体提供票据。 -/
def receiptPrintingCompliant
    (designatedByProvincialFinance approvedFormat approvedQuantity : Bool) : Bool :=
  designatedByProvincialFinance && approvedFormat && approvedQuantity

def printerSupplyCompliant (recipientIsFinanceDepartment : Bool) : Bool :=
  recipientIsFinanceDepartment

theorem approvedPrinterRequiresApprovedQuantity :
    receiptPrintingCompliant true true false = false := rfl

example : receiptPrintingCompliant true true true = true := rfl
example : receiptPrintingCompliant false true true = false := rfl
example : printerSupplyCompliant true = true := rfl
example : printerSupplyCompliant false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省政府非税收入管理条例»
