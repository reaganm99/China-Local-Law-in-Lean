import Std

/- 《新疆维吾尔自治区物业管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区物业管理条例»

/- 原文
第十四条　物业管理区域划定后需要调整的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，由县（市、区）人民政府住房城乡建设主管部门会同街道办事处、乡镇人民政府按照本条例的规定重新划分。
-/

/- 调整物业管理区域的表决。分别核验面积和人数的参与门槛及参与表决者中的同意门槛。 -/
def adjustmentVotePasses
    (totalArea totalOwners participatingArea participatingOwners approvingArea approvingOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * participatingArea ∧
  2 * totalOwners ≤ 3 * participatingOwners ∧
  participatingArea < 2 * approvingArea ∧
  participatingOwners < 2 * approvingOwners

theorem unanimityCannotReplaceHeadcountQuorum
    (totalArea totalOwners participatingArea participatingOwners : Nat)
    (shortfall : 3 * participatingOwners < 2 * totalOwners) :
    ¬ adjustmentVotePasses totalArea totalOwners participatingArea participatingOwners
        participatingArea participatingOwners := by
  intro passed
  exact (Nat.not_le_of_lt shortfall) passed.2.1

example : adjustmentVotePasses 300 30 200 20 101 11 := by
  unfold adjustmentVotePasses
  decide
example : ¬ adjustmentVotePasses 300 30 200 20 101 10 := by
  unfold adjustmentVotePasses
  decide

/- 原文
第四十条　新建物业的建设单位办理商品房预售许可或者现房销售备案前，应当通过招投标的方式选聘物业服务人；投标人少于三个或者住宅规模较小的，经物业所在地的县（市、区）人民政府住房城乡建设主管部门批准，可以采用协议方式选聘物业服务人。住宅规模较小的认定标准由州、市（地）人民政府（行政公署）确定。
-/

/- 新建物业协议选聘例外。将主管部门批准与投标人少于三人、住宅规模较小两项替代条件合并判断。 -/
def agreementSelectionAllowed (bidderCount : Nat) (smallResidentialProject approved : Bool) : Bool :=
  approved && (decide (bidderCount < 3) || smallResidentialProject)

theorem approvalAloneInsufficientWithThreeBidders
    (bidderCount : Nat) (enoughBidders : 3 ≤ bidderCount) :
    agreementSelectionAllowed bidderCount false true = false := by
  simp [agreementSelectionAllowed, Nat.not_lt_of_ge enoughBidders]

example : agreementSelectionAllowed 3 true true = true := by decide
example : agreementSelectionAllowed 2 false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区物业管理条例»
