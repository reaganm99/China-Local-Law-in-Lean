import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十四条（节选）　不同来源、品种、品系，不同实验目的及其他可能相互影响的实验动物，应当……
列举与兜底的范围
只译首句的范围。列举情形是否成立由外部认定。其他情形须另有可能相互影响这一限定，不能仅凭未被列举而纳入。
-/
def check_401aef5601ea_14 (listedCase otherCase possibleInteraction : Bool) : Bool :=
  (listedCase || (otherCase && possibleInteraction))

theorem rule_401aef5601ea_14 (listedCase otherCase possibleInteraction : Bool) :
    check_401aef5601ea_14 listedCase otherCase possibleInteraction = true ↔
      (listedCase = true ∨ (otherCase = true ∧ possibleInteraction = true)) := by
  simp [check_401aef5601ea_14]
example : check_401aef5601ea_14 true false false = true := by decide
example : check_401aef5601ea_14 false false false = false := by decide
example : check_401aef5601ea_14 false true true = true := by decide
example : check_401aef5601ea_14 false false true = false := by decide
example : check_401aef5601ea_14 false true false = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十三条（节选）　实验动物的预防免疫，应当结合实验动物的不同使用要求进行。……使用野生动物的，应当……
两类独立前提
首句核对是否考虑不同使用要求，第二句有独立的适用前提。两句均适用时分别核对，未把第二句理解成第一句的例外。
-/
-- none 表示结论缺失。false 只表示未证成本项，不能推出违法。
def check_401aef5601ea_23 (prevention wildlifeUse : Bool) (purposeReview separateReview : Option Bool) : Bool :=
  (prevention || wildlifeUse) && ((!prevention || (purposeReview == some true)) && (!wildlifeUse || (separateReview == some true)))

theorem rule_401aef5601ea_23 (prevention wildlifeUse : Bool) (purposeReview separateReview : Option Bool) :
    check_401aef5601ea_23 prevention wildlifeUse purposeReview separateReview = true ↔
      (prevention = true ∨ wildlifeUse = true) ∧
      (prevention = false ∨ purposeReview = some true) ∧
      (wildlifeUse = false ∨ separateReview = some true) := by
  simp [check_401aef5601ea_23]
example : check_401aef5601ea_23 true false (some true) none = true := by decide
example : check_401aef5601ea_23 false true none (some true) = true := by decide
example : check_401aef5601ea_23 true true (some true) (some true) = true := by decide
example : check_401aef5601ea_23 true true (some true) none = false := by decide
example : check_401aef5601ea_23 true true (some false) (some true) = false := by decide
example : check_401aef5601ea_23 false false none none = false := by decide

end LocalLaw.Supplement
