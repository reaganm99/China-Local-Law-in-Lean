import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第四十四条（节选）　（二）伴生放射性矿，是指列入伴生放射性矿开发利用辐射环境管理名录，含有较高水平天然放射性核素浓度的稀土矿、磷酸盐矿等非铀矿。
分项核对（伴生放射性矿的定义条件）
-/
-- 仅译第二项中的名录、较高水平和非铀矿三个条件，专业认定和名录归属均由外部给定。
def appliesTo_66410aa3f088_44 (inCatalogue elevatedNaturalConcentration nonUraniumMineral : Bool) : Bool :=
  inCatalogue && (elevatedNaturalConcentration && nonUraniumMineral)
theorem rule_66410aa3f088_44 (inCatalogue elevatedNaturalConcentration nonUraniumMineral : Bool) :
    appliesTo_66410aa3f088_44 inCatalogue elevatedNaturalConcentration nonUraniumMineral = true ↔ inCatalogue = true ∧ (elevatedNaturalConcentration = true ∧ nonUraniumMineral = true) := by
  simp [appliesTo_66410aa3f088_44]
example : appliesTo_66410aa3f088_44 true true true = true := by decide
example : appliesTo_66410aa3f088_44 true true false = false := by decide
example : appliesTo_66410aa3f088_44 true false true = false := by decide
example : appliesTo_66410aa3f088_44 true false false = false := by decide
example : appliesTo_66410aa3f088_44 false true true = false := by decide
example : appliesTo_66410aa3f088_44 false true false = false := by decide

end LocalLaw.Supplement
