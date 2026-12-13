import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五十一条（节选）　违反本条例第三十一条
内部条款的不符合或违反条件
-/
def localArticle_a2d805f53855_51 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 31 0 0 = true ∧ evidence 31 0 0 "遵守" = some false)
theorem rule_a2d805f53855_51 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_a2d805f53855_51 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 31 0 0 = true ∧ evidence 31 0 0 "遵守" = some false := by simp [localArticle_a2d805f53855_51]
example : localArticle_a2d805f53855_51 true (fun a b c => a == 31 && b == 0 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_a2d805f53855_51 true (fun a _ _ => a == 32) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_a2d805f53855_51 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_a2d805f53855_51 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
