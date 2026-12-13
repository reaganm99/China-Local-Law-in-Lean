import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十七条（节选）　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名的，依照本条例第三十六条关于拒不改正的规定处罚，并处以五千元以上五万元以下罚款。
新兵被除名的定额并处罚款区间
-/
-- 新兵被除名的定额并处罚款区间。限原文两类行为之一，核对逃避服役目的和已被除名事实，按整元计，第三十六条的其他处罚另计。
def newRecruitFine_2e6d9f9fe35d_37 (evasionIntent refusesDuty deserted expelled : Bool) (fineYuan : Nat) : Bool :=
  evasionIntent && (refusesDuty || deserted) && expelled && decide (5000 ≤ fineYuan ∧ fineYuan ≤ 50000)
theorem rule_2e6d9f9fe35d_37 : newRecruitFine_2e6d9f9fe35d_37 true true false true 5000 = true ∧ newRecruitFine_2e6d9f9fe35d_37 true true false true 4999 = false := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true true false true 5000 = true := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true false true true 50000 = true := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true true false true 4999 = false := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true false true true 50001 = false := by decide
example : newRecruitFine_2e6d9f9fe35d_37 false true false true 8000 = false := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true false false true 8000 = false := by decide
example : newRecruitFine_2e6d9f9fe35d_37 true true false false 9000 = false := by decide

end LocalLaw.Supplement
