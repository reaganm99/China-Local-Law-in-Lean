import Std

/- 《沧州市禁止燃放烟花爆竹规定》
沧州市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定»

/- 原文
第六条　市、县级人民政府负责统筹协调禁止燃放烟花爆竹工作。
乡（镇）人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
市、县、乡级人民政府应当将禁止燃放烟花爆竹的相关经费列入同级财政预算。
-/

/- 第三款经费列入同级财政预算义务。按人民政府层级及经费用途判断第三款预算义务。 -/
inductive BudgetAuthority where
  | city | county | township | subdistrict

def relatedFundingBudgetRequired (authority : BudgetAuthority) (relatedFunding : Bool) : Bool :=
  match authority with
  | .city | .county | .township => relatedFunding
  | .subdistrict => false

theorem relatedFundingAtGovernmentLevels :
    relatedFundingBudgetRequired .city true = true ∧
    relatedFundingBudgetRequired .county true = true ∧
    relatedFundingBudgetRequired .township true = true := by decide

example : relatedFundingBudgetRequired .township true = true := by decide
example : relatedFundingBudgetRequired .subdistrict true = false := by decide
example : relatedFundingBudgetRequired .county false = false := by decide

/- 原文
第十一条　任何单位和个人对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门处理。
举报线索经调查属实的，应当给予奖励，具体办法由市、县级人民政府制定。
-/

/- 第二款举报奖励。举报线索经调查属实后触发奖励义务，奖励办法由市、县级人民政府制定。 -/
inductive LeadReview where
  | pending | unsubstantiated | confirmed

def rewardRequired (reported : Bool) (review : LeadReview) : Bool :=
  match review with
  | .confirmed => reported
  | .pending | .unsubstantiated => false

theorem confirmedLeadQualifies :
    rewardRequired true .confirmed = true ∧
    rewardRequired true .pending = false ∧
    rewardRequired true .unsubstantiated = false := by decide

example : rewardRequired true .confirmed = true := by decide
example : rewardRequired true .pending = false := by decide
example : rewardRequired false .confirmed = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定»
