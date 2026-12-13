import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十九条（节选）　本条例第四十五条
本地法规内部条款定位及引用条件
-/
def localArticle_36b1793e431f_49 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 45 0 0 = true ∧ evidence 45 0 0 "条款引用" = some true)
theorem rule_36b1793e431f_49 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_36b1793e431f_49 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 45 0 0 = true ∧ evidence 45 0 0 "条款引用" = some true := by simp [localArticle_36b1793e431f_49]
example : localArticle_36b1793e431f_49 true (fun a b c => a == 45 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_36b1793e431f_49 true (fun a _ _ => a == 46) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_36b1793e431f_49 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_36b1793e431f_49 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
