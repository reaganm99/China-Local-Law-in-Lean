import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三十四条（节选）　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名的，依照本条例第三十三条关于拒不改正的规定处罚，并处的罚款金额按照入伍地当年义务兵家庭优待金二倍以上五倍以下执行。
新兵被除名并处罚款的二至五倍界限
-/
-- 新兵被除名并处罚款的二至五倍界限。限本条逃避服役目的及法定事由，基数为入伍地当年义务兵家庭优待金，与罚款同单位，第三十三条其他处罚另计。
def serviceBenefitFine_426e0aff018a_34 (intentToEvade refusesDuties leavesUnit expelled : Bool) (annualBenefit fine : Nat) : Bool :=
  intentToEvade && (refusesDuties || leavesUnit) && expelled && decide (2 * annualBenefit ≤ fine ∧ fine ≤ 5 * annualBenefit)
theorem rule_426e0aff018a_34 : serviceBenefitFine_426e0aff018a_34 true true false true 100 200 = true ∧ serviceBenefitFine_426e0aff018a_34 true true false true 100 199 = false := by decide
example : serviceBenefitFine_426e0aff018a_34 true true false true 100 200 = true := by decide
example : serviceBenefitFine_426e0aff018a_34 true false true true 100 500 = true := by decide
example : serviceBenefitFine_426e0aff018a_34 true true false true 100 199 = false := by decide
example : serviceBenefitFine_426e0aff018a_34 true false true true 100 501 = false := by decide
example : serviceBenefitFine_426e0aff018a_34 false true false true 100 250 = false := by decide
example : serviceBenefitFine_426e0aff018a_34 true false false true 100 250 = false := by decide
example : serviceBenefitFine_426e0aff018a_34 true true false false 100 250 = false := by decide

end LocalLaw.Supplement
