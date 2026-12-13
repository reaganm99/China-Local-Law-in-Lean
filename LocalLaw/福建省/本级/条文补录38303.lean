import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十三条（节选）　随军的军人配偶参加职业技能培训且符合相关规定的，可享受相应职业技能培训补贴。
随军配偶职业培训补贴
-/
-- 判定可享受相应补贴的条件，金额另核。
def appliesTo_e28281b09d7b_33 (accompanyingSpouse vocationalTraining qualifies : Bool) : Bool :=
  accompanyingSpouse && vocationalTraining && qualifies
theorem rule_e28281b09d7b_33 : appliesTo_e28281b09d7b_33 true true true = true ∧ appliesTo_e28281b09d7b_33 false true true = false := by decide
example : appliesTo_e28281b09d7b_33 true true true = true := by decide
example : appliesTo_e28281b09d7b_33 false true true = false := by decide
example : appliesTo_e28281b09d7b_33 true false true = false := by decide
example : appliesTo_e28281b09d7b_33 true true false = false := by decide

end LocalLaw.Supplement
