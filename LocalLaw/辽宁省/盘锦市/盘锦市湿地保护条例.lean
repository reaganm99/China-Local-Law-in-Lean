import Std

/- 《盘锦市湿地保护条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2017-04-13，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市湿地保护条例»

/- 原文
第三十四条　违反本条例规定，市、县（区）人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，按照规定实行行政问责，依法给予行政处分；构成犯罪的，依法追究刑事责任：
1.  在湿地保护范围内违法审批建设项目的；
2.  未实施湿地保护规划的；
3.  未依法采取湿地保护措施的；
4.  发现违反湿地保护规定的行为不依法及时查处的；
5.  其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 行政问责部分。对条例所列违法履职行为，依规定向直接负责的主管人员和其他直接责任人员实行行政问责 -/
def wetlandAccountability (responsible unlawfulApproval omittedPlan omittedProtection
    omittedEnforcement otherListedMisconduct : Bool) : Prop :=
  responsible = true ∧ (unlawfulApproval = true ∨ omittedPlan = true ∨ omittedProtection = true ∨
    omittedEnforcement = true ∨ otherListedMisconduct = true)

theorem approvalOrPlanFailureTriggersAccountability
    (responsible unlawfulApproval omittedPlan omittedProtection omittedEnforcement other : Bool)
    (direct : responsible = true) (breach : unlawfulApproval = true ∨ omittedPlan = true) :
    wetlandAccountability responsible unlawfulApproval omittedPlan omittedProtection omittedEnforcement other := by
  refine ⟨direct, ?_⟩
  rcases breach with approval | plan
  · exact Or.inl approval
  · exact Or.inr (Or.inl plan)

example : wetlandAccountability true false true false false false := by
  unfold wetlandAccountability
  decide
example : ¬ wetlandAccountability false true true false false false := by
  unfold wetlandAccountability
  decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市湿地保护条例»
