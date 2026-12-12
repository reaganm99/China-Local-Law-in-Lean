import Std

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
国家库镜像公布日 2026-07-31，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国村民委员会组织法》办法»

/- 原文 · 第十四条
第十四条　登记参加选举的村民名单应当在选举日的二十日前由村民选举委员会张榜公布。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会提出申诉；村民选举委员会应当自收到申诉之日起三日内作出书面处理决定，并公布处理结果。
已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
-/

/-- 1 号「自名单公布之日起五日内」、2 号「自收到申诉之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft14 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | 2, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue14 (elapsed : Nat) :
    ((∃ r : Int, daysLeft14 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) ∧
    ((∃ r : Int, daysLeft14 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft14] <;> omega

example : (daysLeft14 1 false 4, daysLeft14 1 false 5, daysLeft14 1 false 6, daysLeft14 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft14 2 false 2, daysLeft14 2 false 3, daysLeft14 2 false 4, daysLeft14 2 true 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国村民委员会组织法》办法»
