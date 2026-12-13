import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十九条（节选）　符合本办法第十条
本地法规内部条款定位及引用条件
-/
def localArticle_c96271d04ce1_19 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 10 0 0 = true ∧ evidence 10 0 0 "符合" = some true)
theorem rule_c96271d04ce1_19 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_c96271d04ce1_19 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 10 0 0 = true ∧ evidence 10 0 0 "符合" = some true := by simp [localArticle_c96271d04ce1_19]
example : localArticle_c96271d04ce1_19 true (fun a b c => a == 10 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_c96271d04ce1_19 true (fun a _ _ => a == 11) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_c96271d04ce1_19 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_c96271d04ce1_19 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
