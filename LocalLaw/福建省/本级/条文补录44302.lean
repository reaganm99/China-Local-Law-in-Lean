import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五十四条（节选）　深化国防和军队改革期间军人转改的文职人员，按照本条例有关军人抚恤优待的规定执行。
转改文职人员的抚恤优待适用
-/
-- 须为改革期间由军人转改的文职人员，才命中本项所列军人抚恤优待规定。
def appliesTo_e28281b09d7b_54 (formerServiceMember convertedToCivilian duringReform : Bool) : Bool :=
  formerServiceMember && convertedToCivilian && duringReform
theorem rule_e28281b09d7b_54 : appliesTo_e28281b09d7b_54 true true true = true ∧ appliesTo_e28281b09d7b_54 false true true = false := by decide
example : appliesTo_e28281b09d7b_54 true true true = true := by decide
example : appliesTo_e28281b09d7b_54 false true true = false := by decide
example : appliesTo_e28281b09d7b_54 true false true = false := by decide
example : appliesTo_e28281b09d7b_54 true true false = false := by decide

end LocalLaw.Supplement
