import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十条（节选）　等危害人畜安全的方法狩猎。
分项核对（狩猎禁止条件）
-/
-- 仅译原文所禁的危害人畜安全的狩猎方式，危害由外部认定，不据此判断未命中情形的合法性。
def appliesTo_af9bf155eacf_20 (hunting endangersPeople endangersLivestock : Bool) : Bool :=
  hunting && (endangersPeople || endangersLivestock)
theorem rule_af9bf155eacf_20 (hunting endangersPeople endangersLivestock : Bool) :
    appliesTo_af9bf155eacf_20 hunting endangersPeople endangersLivestock = true ↔ hunting = true ∧ (endangersPeople = true ∨ endangersLivestock = true) := by
  simp [appliesTo_af9bf155eacf_20]
example : appliesTo_af9bf155eacf_20 true true true = true := by decide
example : appliesTo_af9bf155eacf_20 true true false = true := by decide
example : appliesTo_af9bf155eacf_20 true false true = true := by decide
example : appliesTo_af9bf155eacf_20 true false false = false := by decide
example : appliesTo_af9bf155eacf_20 false true true = false := by decide
example : appliesTo_af9bf155eacf_20 false true false = false := by decide
example : appliesTo_af9bf155eacf_20 false false true = false := by decide
example : appliesTo_af9bf155eacf_20 false false false = false := by decide

end LocalLaw.Supplement
