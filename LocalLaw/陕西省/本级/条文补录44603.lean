import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四条（节选）　本省实行牲畜定点屠宰、集中检疫制度。农村地区个人自宰自食的除外。
牲畜定点屠宰和集中检疫的个体例外
-/
-- 限本省牲畜的一般制度，农村地区个人自宰自食的除外，禽类另计。
def appliesTo_68a00af2e0b4_4 (localLivestock rural individual selfSlaughter ownConsumption : Bool) : Bool :=
  localLivestock && !(rural && individual && selfSlaughter && ownConsumption)
theorem rule_68a00af2e0b4_4 : appliesTo_68a00af2e0b4_4 true false false false false = true ∧ appliesTo_68a00af2e0b4_4 false false false false false = false := by decide
example : appliesTo_68a00af2e0b4_4 true false false false false = true := by decide
example : appliesTo_68a00af2e0b4_4 false false false false false = false := by decide
example : appliesTo_68a00af2e0b4_4 true true true true true = false := by decide

end LocalLaw.Supplement
