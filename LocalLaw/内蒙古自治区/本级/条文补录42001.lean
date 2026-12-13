import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十二条（节选）　自治区对猪、牛、羊、禽等动物实行定点屠宰，但农村牧区自宰自食的除外。
定点屠宰的行政适用范围
-/
-- 定点屠宰的行政适用范围。仅核对首句列举的动物类别及农村牧区自宰自食例外。
def designatedSlaughter_5ece0de69ede_32 (listedAnimal ruralOrPastoral selfSlaughterForSelf : Bool)  : Bool :=
  listedAnimal && !(ruralOrPastoral && selfSlaughterForSelf)
theorem rule_5ece0de69ede_32 : designatedSlaughter_5ece0de69ede_32 true false true = true ∧ designatedSlaughter_5ece0de69ede_32 true true true = false := by decide
example : designatedSlaughter_5ece0de69ede_32 true false true = true := by decide
example : designatedSlaughter_5ece0de69ede_32 true true false = true := by decide
example : designatedSlaughter_5ece0de69ede_32 true true true = false := by decide
example : designatedSlaughter_5ece0de69ede_32 false true false = false := by decide

end LocalLaw.Supplement
