import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第四十二条（节选）　违反本实施办法第二十五条第二款
内部条款的不符合或违反条件
-/
def localArticle_2734ba00ba2a_42 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 25 2 0 = true ∧ evidence 25 2 0 "遵守" = some false)
theorem rule_2734ba00ba2a_42 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_2734ba00ba2a_42 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 25 2 0 = true ∧ evidence 25 2 0 "遵守" = some false := by simp [localArticle_2734ba00ba2a_42]
example : localArticle_2734ba00ba2a_42 true (fun a b c => a == 25 && b == 2 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_2734ba00ba2a_42 true (fun a _ _ => a == 26) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_2734ba00ba2a_42 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_2734ba00ba2a_42 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
