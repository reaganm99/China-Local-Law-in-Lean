import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十四条（节选）　非物质文化遗产的知识产权及其基于传统知识、民间文艺所产生的其他权利，依法予以保护。
非物质文化遗产权益保护
-/
-- 核对明示保护范围，传统知识或民间文艺须为该项其他权利的产生基础。
def heritageInterest_3790a84de09f_44 (intangibleHeritage intellectualProperty otherRight traditionalKnowledge folkArt : Bool) : Bool :=
  intangibleHeritage && (intellectualProperty || (otherRight && (traditionalKnowledge || folkArt)))
theorem rule_3790a84de09f_44 : heritageInterest_3790a84de09f_44 true true false false false = true ∧ heritageInterest_3790a84de09f_44 true false true false false = false := by decide
example : heritageInterest_3790a84de09f_44 true true false false false = true := by decide
example : heritageInterest_3790a84de09f_44 true false true true false = true := by decide
example : heritageInterest_3790a84de09f_44 true false true false true = true := by decide
example : heritageInterest_3790a84de09f_44 true false true false false = false := by decide
example : heritageInterest_3790a84de09f_44 false true false false false = false := by decide

end LocalLaw.Supplement
