import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十七条（节选）　违反本条例第十三条第（三）项
内部条款的不符合或违反条件
-/
def localArticle_2a212e78adea_17 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 13 0 3 = true ∧ evidence 13 0 3 "遵守" = some false)
theorem rule_2a212e78adea_17 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_2a212e78adea_17 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 13 0 3 = true ∧ evidence 13 0 3 "遵守" = some false := by simp [localArticle_2a212e78adea_17]
example : localArticle_2a212e78adea_17 true (fun a b c => a == 13 && b == 0 && c == 3) (fun _ _ _ _ => some false) = true := by decide
example : localArticle_2a212e78adea_17 true (fun a _ _ => a == 14) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_2a212e78adea_17 true (fun _ _ _ => true) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_2a212e78adea_17 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
