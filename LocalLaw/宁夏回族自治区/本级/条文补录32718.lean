import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十二条（节选）　本条例第三条
本地法规内部条款定位及引用条件
-/
def localArticle_0397479e945d_12 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 3 0 0 = true ∧ evidence 3 0 0 "条款引用" = some true)
theorem rule_0397479e945d_12 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_0397479e945d_12 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 3 0 0 = true ∧ evidence 3 0 0 "条款引用" = some true := by simp [localArticle_0397479e945d_12]
example : localArticle_0397479e945d_12 true (fun a b c => a == 3 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_0397479e945d_12 true (fun a _ _ => a == 4) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_0397479e945d_12 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_0397479e945d_12 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十五条（节选）　本条例第三条
本地法规内部条款定位及引用条件
-/
def localArticle_0397479e945d_25 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 3 0 0 = true ∧ evidence 3 0 0 "条款引用" = some true)
theorem rule_0397479e945d_25 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_0397479e945d_25 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 3 0 0 = true ∧ evidence 3 0 0 "条款引用" = some true := by simp [localArticle_0397479e945d_25]
example : localArticle_0397479e945d_25 true (fun a b c => a == 3 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_0397479e945d_25 true (fun a _ _ => a == 4) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_0397479e945d_25 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_0397479e945d_25 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
