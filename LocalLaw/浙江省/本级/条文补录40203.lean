import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第十三条（节选）　湿地按照其生态区位、面积及维护生态系统功能、生物多样性的重要程度，划分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。
一般湿地的归类
-/
-- 以国家和省级重要湿地认定结果为前提，核对一般湿地归类。
def appliesTo_bb778b941e24_13 (wetland nationalImportant provincialImportant : Bool) : Bool :=
  wetland && !nationalImportant && !provincialImportant
theorem rule_bb778b941e24_13 : appliesTo_bb778b941e24_13 true false false = true ∧ appliesTo_bb778b941e24_13 false false false = false := by decide
example : appliesTo_bb778b941e24_13 true false false = true := by decide
example : appliesTo_bb778b941e24_13 false false false = false := by decide
example : appliesTo_bb778b941e24_13 true true false = false := by decide
example : appliesTo_bb778b941e24_13 true false true = false := by decide

end LocalLaw.Supplement
