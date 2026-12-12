import Std

/- 《福建省农民负担监督管理条例》
福建省人民代表大会常务委员会 · 索引公布日 1994-03-09
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
-/

namespace LocalLaw.«福建省».«本级».«福建省农民负担监督管理条例»

/- 原文
第九条　集体经济组织向农民提取的村提留，不得超过上一年农民人均纯收入的百分之三；向农民提取的乡统筹费，不得超过上一年农民人均纯收入的百分之二。
-/

/- 村提留和乡统筹费的提取上限。集体经济组织提取的村提留和乡统筹费分别以上一年农民人均纯收入的百分之三、百分之二为上限。金额按同一最小货币单位计。 -/
def WithinCollectionCaps (priorIncome village town : Nat) : Prop :=
  100 * village ≤ 3 * priorIncome ∧ 100 * town ≤ 2 * priorIncome

theorem caps_at_exact_percentages (base : Nat) :
    WithinCollectionCaps (100 * base) (3 * base) (2 * base) := by
  unfold WithinCollectionCaps
  constructor <;> omega

example : WithinCollectionCaps 10000 300 200 := by
  unfold WithinCollectionCaps
  decide

example : ¬ WithinCollectionCaps 10000 301 199 := by
  unfold WithinCollectionCaps
  decide

example : ¬ WithinCollectionCaps 10000 299 201 := by
  unfold WithinCollectionCaps
  decide

/- 原文
第十二条　集体经济组织向农民提取的村提留和乡统筹费，应当分别按照乡、县级农民负担监督管理部门审核同意的村提留和乡统筹费预算方案提取。
提取村提留和乡统筹费时，应开具县级农业行政主管部门统一印制的收款单据。
-/

/- 提取村提留和乡统筹费的手续。村提留按经乡级农民负担监督管理部门审核同意的预算方案提取，乡统筹费按经县级对应部门审核同意的预算方案提取。两项均应开具县级农业行政主管部门统一印制的收款单据。 -/
def CollectionProcedure (villageFollowsTownApprovedBudget
    townFollowsCountyApprovedBudget countyPrintedReceiptsIssued : Bool) : Bool :=
  villageFollowsTownApprovedBudget && townFollowsCountyApprovedBudget &&
    countyPrintedReceiptsIssued

theorem approved_budgets_do_not_replace_receipts :
    CollectionProcedure true true false = false := by
  rfl

example : CollectionProcedure true true true = true := by
  decide

example : CollectionProcedure true false true = false := by
  decide

/- 原文
第十八条　向农民收购农副产品，应当现金兑现，不得拖欠或打白条，不得代扣各种收费。
-/

/- 向农民收购农副产品的支付要求。收购应现金兑现，禁止拖欠、打白条及代扣各种收费。 -/
def PurchasePaymentCompliant (paidInCash arrears iou feesWithheld : Bool) : Bool :=
  paidInCash && !arrears && !iou && !feesWithheld

theorem deduction_invalidates_cash_payment :
    PurchasePaymentCompliant true false false true = false := by
  rfl

example : PurchasePaymentCompliant true false false false = true := by
  decide

example : PurchasePaymentCompliant true true false false = false := by
  decide

end LocalLaw.«福建省».«本级».«福建省农民负担监督管理条例»
