import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十条（节选）　发生重大动物疫情时，在封锁期间，禁止染疫、疑似染疫和易感染的动物、动物产品流出疫区，禁止非疫区的易感染动物进入疫区，并根据需要对出入疫区的人员、运输工具及有关物品采取消毒和其他限制性措施；
封锁期动物及产品流出禁令的触发
-/
-- 仅译第一种流出疫区的禁止情形，类别与疫区状态由外部认定。
def appliesTo_d2738782f38e_30 (majorAnimalOutbreak lockdown leavingAffectedZone animal animalProduct infected suspected susceptible : Bool) : Bool :=
  majorAnimalOutbreak && lockdown && leavingAffectedZone && (animal || animalProduct) && (infected || suspected || susceptible)
theorem rule_d2738782f38e_30 : appliesTo_d2738782f38e_30 true true true false true false false true = true ∧ appliesTo_d2738782f38e_30 false true true false true false false true = false := by decide
example : appliesTo_d2738782f38e_30 true true true false true false false true = true := by decide
example : appliesTo_d2738782f38e_30 true true true false true false true false = true := by decide
example : appliesTo_d2738782f38e_30 true true true false true true false false = true := by decide
example : appliesTo_d2738782f38e_30 true true true true false false false true = true := by decide
example : appliesTo_d2738782f38e_30 true true true true false false true false = true := by decide
example : appliesTo_d2738782f38e_30 true true true true false true false false = true := by decide
example : appliesTo_d2738782f38e_30 false true true false true false false true = false := by decide
example : appliesTo_d2738782f38e_30 true false true false true false false true = false := by decide
example : appliesTo_d2738782f38e_30 true true false false true false false true = false := by decide
example : appliesTo_d2738782f38e_30 true true true false false false false true = false := by decide
example : appliesTo_d2738782f38e_30 true true true false true false false false = false := by decide

end LocalLaw.Supplement
