import Std

/- 《抚顺市技术市场管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市技术市场管理条例»

/- 原文
第五条　除国家有特殊规定的以外，凡有益于经济建设、社会发展和科技进步的技术、技术信息，均可进入技术市场。
技术交易活动不受地区、行业、隶属关系、经济性质和专业范围的限制。
-/

/- 第五条第一款一般准入及国家特别规定例外。没有国家特别规定时，具有条文所列效益的技术或技术信息可依一般条款进入市场 -/
def GeneralTechnologyMarketAdmission (qualifyingTechnologyOrInformation beneficial specialRule : Prop) :
    Prop :=
  qualifyingTechnologyOrInformation ∧ beneficial ∧ ¬ specialRule

theorem specialRuleDisplacesGeneralAdmission {qualifying beneficial specialRule : Prop}
    (h : specialRule) : ¬ GeneralTechnologyMarketAdmission qualifying beneficial specialRule :=
  fun admission => admission.2.2 h

example : GeneralTechnologyMarketAdmission True True False := by
  unfold GeneralTechnologyMarketAdmission
  decide

example : ¬ GeneralTechnologyMarketAdmission True True True := by
  unfold GeneralTechnologyMarketAdmission
  decide

/- 原文
第十八条　技术合同买方可以从投产项目的新增纯收入中一次性提取3%至5%作为酬金，奖励为实施该项技术做出显著成绩的有关人员。
-/

/- 第十八条的一次性奖励酬金。技术合同买方可从投产项目新增纯收入中一次性提取百分之三至五奖励有显著实施成绩的人员 -/
def TechnologyRewardAllowed (buyer qualifyingIncome notableContribution oneTime : Prop)
    (rateBasisPoints : Nat) : Prop :=
  buyer ∧ qualifyingIncome ∧ notableContribution ∧ oneTime ∧
    300 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 500

theorem rewardIncludesEndpoints {buyer income contribution once : Prop}
    (hBuyer : buyer) (hIncome : income) (hContribution : contribution) (hOnce : once) :
    TechnologyRewardAllowed buyer income contribution once 300 ∧
    TechnologyRewardAllowed buyer income contribution once 500 :=
  ⟨⟨hBuyer, hIncome, hContribution, hOnce, by decide, by decide⟩,
    ⟨hBuyer, hIncome, hContribution, hOnce, by decide, by decide⟩⟩

example : TechnologyRewardAllowed True True True True 500 := by
  unfold TechnologyRewardAllowed
  decide

example : ¬ TechnologyRewardAllowed True True True True 501 := by
  unfold TechnologyRewardAllowed
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市技术市场管理条例»
