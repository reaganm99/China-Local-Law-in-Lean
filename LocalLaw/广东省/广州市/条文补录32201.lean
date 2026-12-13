import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十六条（节选）　违反本条例第十五条第二款
内部条款的不符合或违反条件
-/
def localArticle_ae4730b3c2da_56 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 15 2 0 = true ∧ evidence 15 2 0 "遵守" = some false)
theorem rule_ae4730b3c2da_56 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_ae4730b3c2da_56 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 15 2 0 = true ∧ evidence 15 2 0 "遵守" = some false := by simp [localArticle_ae4730b3c2da_56]
example : localArticle_ae4730b3c2da_56 true (fun a b c => a == 15 && b == 2 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_ae4730b3c2da_56 true (fun a _ _ => a == 16) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_ae4730b3c2da_56 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_ae4730b3c2da_56 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
