import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第三十六条（节选）　适用本条例第八条
本地法规内部条款定位及引用条件
-/
def localArticle_77ad534b25e0_36 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 8 0 0 = true ∧ evidence 8 0 0 "适用" = some true)
theorem rule_77ad534b25e0_36 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_77ad534b25e0_36 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 8 0 0 = true ∧ evidence 8 0 0 "适用" = some true := by simp [localArticle_77ad534b25e0_36]
example : localArticle_77ad534b25e0_36 true (fun a b c => a == 8 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_77ad534b25e0_36 true (fun a _ _ => a == 9) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_77ad534b25e0_36 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_77ad534b25e0_36 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
