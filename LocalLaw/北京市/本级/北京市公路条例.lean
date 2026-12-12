import Std

/-
《北京市公路条例》 · 2007年7月27日通过，2010年12月23日修正
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
-/

namespace LocalLaw.«北京市».«公路»

/- 原文
第四十五条
政府还贷收费公路的车辆通行费，除必要的管理、养护费用从财政部门批准的车辆通行费预算中列支外，应当全部用于偿还贷款，不得挪作他用。

经营性收费公路的通行费收入应当按照国家和本市规定的标准，保证收费公路的养护费用。

收费公路经营管理者应当按照规定及时向市公路管理机构提供收费、还贷、路况、交通流量、养护和管理等有关信息资料。信息资料涉及商业秘密的，市公路管理机构应当予以保密。
-/

-- 限于政府还贷收费公路通行费，必要管理养护费用已获财政部门批准。
@[reducible]
def allocationMeetsArticle (total approvedCosts repayment : Nat) : Prop :=
  approvedCosts + repayment = total

theorem repaymentEqualsRemainder {total approvedCosts repayment : Nat}
    (h : allocationMeetsArticle total approvedCosts repayment) :
    repayment = total - approvedCosts := by
  unfold allocationMeetsArticle at h
  omega

example : allocationMeetsArticle 100 20 80 := by decide
example : ¬ allocationMeetsArticle 100 20 79 := by decide
example : ¬ allocationMeetsArticle 100 101 0 := by decide

/- 原文
第五十一条 乡道、村道建设资金应当按照本市有关规定列入政府的财政预算。

鼓励沿线受益单位捐助、企业和个人捐款用于乡道、村道建设；鼓励多渠道筹集社会资金投资乡道、村道建设。
-/

-- 仅建模乡道、村道建设资金的财政预算义务。
@[reducible]
def budgetDutyMet (includedInBudget : Bool) : Prop :=
  includedInBudget = true

theorem socialFundingDoesNotDischargeBudgetDuty :
    ¬ budgetDutyMet false := by decide

example : budgetDutyMet true := by decide
example : ¬ budgetDutyMet false := by decide

end LocalLaw.«北京市».«公路»
