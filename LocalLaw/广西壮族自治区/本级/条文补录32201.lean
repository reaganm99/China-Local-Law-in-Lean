import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十八条（节选）　依照本条例第二十二条第二款
本地法规内部条款定位及引用条件
-/
def localArticle_f0b12360e673_28 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 22 2 0 = true ∧ evidence 22 2 0 "依照" = some true)
theorem rule_f0b12360e673_28 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_f0b12360e673_28 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 22 2 0 = true ∧ evidence 22 2 0 "依照" = some true := by simp [localArticle_f0b12360e673_28]
example : localArticle_f0b12360e673_28 true (fun a b c => a == 22 && b == 2 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_f0b12360e673_28 true (fun a _ _ => a == 23) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_f0b12360e673_28 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_f0b12360e673_28 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
