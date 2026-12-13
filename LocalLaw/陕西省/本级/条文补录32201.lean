import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第二十条（节选）　违反本条例第九条
内部条款的不符合或违反条件
-/
def localArticle_83f1a18ed8b6_20 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 9 0 0 = true ∧ evidence 9 0 0 "遵守" = some false)
theorem rule_83f1a18ed8b6_20 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_83f1a18ed8b6_20 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 9 0 0 = true ∧ evidence 9 0 0 "遵守" = some false := by simp [localArticle_83f1a18ed8b6_20]
example : localArticle_83f1a18ed8b6_20 true (fun a b c => a == 9 && b == 0 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_83f1a18ed8b6_20 true (fun a _ _ => a == 10) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_83f1a18ed8b6_20 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_83f1a18ed8b6_20 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
