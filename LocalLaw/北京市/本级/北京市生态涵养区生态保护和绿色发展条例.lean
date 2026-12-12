import Std

/-
《北京市生态涵养区生态保护和绿色发展条例》 · 2021年4月16日通过，2021年6月5日起施行
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
-/

namespace LocalLaw.«北京市».«生态涵养区»

/- 原文
第五十三条　违反本条例第十五条第一款或者第二款第（一）项、第（二）项、第（四）项规定，开展国家禁止的人为活动，法律法规有相关规定的，从其规定；法律法规没有规定，经评估该行为已对生态系统的服务功能造成损害的，由生态环境部门处以生态修复成本一倍以上三倍以下罚款。

原住居民违反本条例第十五条第二款第（三）项规定，开展国家禁止的人为活动，由所在地乡镇人民政府责令其限期改正，并恢复原状。
-/

-- 限于第一款。coveredActivity 须已满足对应条款与国家禁止的人为活动条件。
-- assessedDamage 表示经评估已损害生态系统的服务功能。金额使用同一非负整数单位。
@[reducible]
def withinArticleFine
    (coveredActivity otherRule assessedDamage : Bool) (cost fine : Nat) : Prop :=
  coveredActivity = true ∧ otherRule = false ∧ assessedDamage = true ∧
    cost ≤ fine ∧ fine ≤ 3 * cost

theorem tripleRestorationCostAllowed (cost : Nat) :
    withinArticleFine true false true cost (3 * cost) := by
  refine ⟨rfl, rfl, rfl, ?_, Nat.le_refl _⟩
  omega

example : withinArticleFine true false true 100 100 := by decide
example : ¬ withinArticleFine true false true 100 99 := by decide
example : ¬ withinArticleFine true false true 100 301 := by decide
example : ¬ withinArticleFine true true true 100 200 := by decide
example : ¬ withinArticleFine true false false 100 200 := by decide

end LocalLaw.«北京市».«生态涵养区»
