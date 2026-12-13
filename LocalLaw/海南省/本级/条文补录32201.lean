import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十七条（节选）　违反本条例第十四条
内部条款的不符合或违反条件
-/
def localArticle_6023e6f6b01e_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 14 0 0 = true ∧ evidence 14 0 0 "遵守" = some false)
theorem rule_6023e6f6b01e_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_6023e6f6b01e_27 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 14 0 0 = true ∧ evidence 14 0 0 "遵守" = some false := by simp [localArticle_6023e6f6b01e_27]
example : localArticle_6023e6f6b01e_27 true (fun a b c => a == 14 && b == 0 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_6023e6f6b01e_27 true (fun a _ _ => a == 15) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_6023e6f6b01e_27 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_6023e6f6b01e_27 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十六条（节选）　未按照本条例第二十五条
内部条款的不符合或违反条件
-/
def localArticle_b4a055744cc3_46 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 25 0 0 = true ∧ evidence 25 0 0 "按照" = some false)
theorem rule_b4a055744cc3_46 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_b4a055744cc3_46 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 25 0 0 = true ∧ evidence 25 0 0 "按照" = some false := by simp [localArticle_b4a055744cc3_46]
example : localArticle_b4a055744cc3_46 true (fun a b c => a == 25 && b == 0 && c == 0) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_b4a055744cc3_46 true (fun a _ _ => a == 26) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_b4a055744cc3_46 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_b4a055744cc3_46 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
