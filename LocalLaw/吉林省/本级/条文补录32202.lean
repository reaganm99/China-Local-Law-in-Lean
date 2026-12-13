import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十七条（节选）　依照本办法第二十条
本地法规内部条款定位及引用条件
-/
def localArticle_2a25dc7ad2b1_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 20 0 0 = true ∧ evidence 20 0 0 "依照" = some true)
theorem rule_2a25dc7ad2b1_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_2a25dc7ad2b1_27 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 20 0 0 = true ∧ evidence 20 0 0 "依照" = some true := by simp [localArticle_2a25dc7ad2b1_27]
example : localArticle_2a25dc7ad2b1_27 true (fun a b c => a == 20 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_2a25dc7ad2b1_27 true (fun a _ _ => a == 21) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_2a25dc7ad2b1_27 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_2a25dc7ad2b1_27 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十五条（节选）　本条例第二条第（一）项
本地法规内部条款定位及引用条件
-/
def localArticle_6af593f55ae3_15 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 2 0 1 = true ∧ evidence 2 0 1 "条款引用" = some true)
theorem rule_6af593f55ae3_15 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_6af593f55ae3_15 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 2 0 1 = true ∧ evidence 2 0 1 "条款引用" = some true := by simp [localArticle_6af593f55ae3_15]
example : localArticle_6af593f55ae3_15 true (fun a b c => a == 2 && b == 0 && c == 1) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_6af593f55ae3_15 true (fun a _ _ => a == 3) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_6af593f55ae3_15 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_6af593f55ae3_15 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十六条（节选）　本条例第二条第（二）项
本地法规内部条款定位及引用条件
-/
def localArticle_6af593f55ae3_16 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 2 0 2 = true ∧ evidence 2 0 2 "条款引用" = some true)
theorem rule_6af593f55ae3_16 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_6af593f55ae3_16 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 2 0 2 = true ∧ evidence 2 0 2 "条款引用" = some true := by simp [localArticle_6af593f55ae3_16]
example : localArticle_6af593f55ae3_16 true (fun a b c => a == 2 && b == 0 && c == 2) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_6af593f55ae3_16 true (fun a _ _ => a == 3) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_6af593f55ae3_16 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_6af593f55ae3_16 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
