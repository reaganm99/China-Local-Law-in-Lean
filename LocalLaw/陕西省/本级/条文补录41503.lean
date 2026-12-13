import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十七条（节选）　依法应当服兵役的公民，未参加民兵组织的，应当到户籍所在地的县（市、区）兵役机关指定的地点办理预备役登记。
未参加民兵组织的登记义务
-/
-- 仅确认本条预备役登记的适用对象。
def appliesTo_44d0d7093bf8_17 (legallyRequiredService militiaMember : Bool) : Bool :=
  legallyRequiredService && !militiaMember
theorem rule_44d0d7093bf8_17 : appliesTo_44d0d7093bf8_17 true false = true ∧ appliesTo_44d0d7093bf8_17 false false = false := by decide
example : appliesTo_44d0d7093bf8_17 true false = true := by decide
example : appliesTo_44d0d7093bf8_17 false false = false := by decide
example : appliesTo_44d0d7093bf8_17 true true = false := by decide

end LocalLaw.Supplement
