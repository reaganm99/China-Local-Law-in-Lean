import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第七条（节选）　根据本条例第六条
本地法规内部条款定位及引用条件
-/
def localArticle_ee18577bbcff_7 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 6 0 0 = true ∧ evidence 6 0 0 "根据" = some true)
theorem rule_ee18577bbcff_7 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_ee18577bbcff_7 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 6 0 0 = true ∧ evidence 6 0 0 "根据" = some true := by simp [localArticle_ee18577bbcff_7]
example : localArticle_ee18577bbcff_7 true (fun a b c => a == 6 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_ee18577bbcff_7 true (fun a _ _ => a == 7) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_ee18577bbcff_7 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_ee18577bbcff_7 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十条（节选）　符合本条例第二十一条
本地法规内部条款定位及引用条件
-/
def localArticle_0256bb63654b_20 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 21 0 0 = true ∧ evidence 21 0 0 "符合" = some true)
theorem rule_0256bb63654b_20 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_0256bb63654b_20 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 21 0 0 = true ∧ evidence 21 0 0 "符合" = some true := by simp [localArticle_0256bb63654b_20]
example : localArticle_0256bb63654b_20 true (fun a b c => a == 21 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_0256bb63654b_20 true (fun a _ _ => a == 22) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_0256bb63654b_20 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_0256bb63654b_20 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
