import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五十三条（节选）　本条例第二条第二款
本地法规内部条款定位及引用条件
-/
def localArticle_de5a51cdc7f9_53 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 2 2 0 = true ∧ evidence 2 2 0 "条款引用" = some true)
theorem rule_de5a51cdc7f9_53 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_de5a51cdc7f9_53 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 2 2 0 = true ∧ evidence 2 2 0 "条款引用" = some true := by simp [localArticle_de5a51cdc7f9_53]
example : localArticle_de5a51cdc7f9_53 true (fun a b c => a == 2 && b == 2 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_de5a51cdc7f9_53 true (fun a _ _ => a == 3) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_de5a51cdc7f9_53 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_de5a51cdc7f9_53 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
