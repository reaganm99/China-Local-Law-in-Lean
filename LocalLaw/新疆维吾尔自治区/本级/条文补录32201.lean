import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十七条（节选）　违反本办法第三十九条第（二）项
内部条款的不符合或违反条件
-/
def localArticle_bed1f4886268_67 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 39 0 2 = true ∧ evidence 39 0 2 "遵守" = some false)
theorem rule_bed1f4886268_67 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_bed1f4886268_67 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 39 0 2 = true ∧ evidence 39 0 2 "遵守" = some false := by simp [localArticle_bed1f4886268_67]
example : localArticle_bed1f4886268_67 true (fun a b c => a == 39 && b == 0 && c == 2) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_bed1f4886268_67 true (fun a _ _ => a == 40) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_bed1f4886268_67 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_bed1f4886268_67 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
