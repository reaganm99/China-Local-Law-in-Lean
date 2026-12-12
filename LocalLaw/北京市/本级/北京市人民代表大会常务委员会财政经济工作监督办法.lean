import Std

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
国家库镜像公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法»

/- 原文 · 第五十七条
第五十七条　市财政部门应当自市级决算批准之日起二十日内，批复市级各预算单位的部门决算；自批复市级部门决算后三十日内，将批复情况抄送财政经济工作机构（预算工作委员会）。
市财政等部门应当在市级决算批准后，依法及时公开市级决算、部门及所属二级单位决算。
-/

/-- 1 号「自市级决算批准之日起二十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft57 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (20 - (elapsed : Int))
  | _, _ => none

theorem notOverdue57 (elapsed : Nat) :
    ((∃ r : Int, daysLeft57 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 20) := by
  all_goals simp [daysLeft57] <;> omega

example : (daysLeft57 1 false 19, daysLeft57 1 false 20, daysLeft57 1 false 21, daysLeft57 1 true 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法»
