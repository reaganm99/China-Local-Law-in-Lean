import Std

/- 以来源链接确定同一法规和版本。核对原文中一处明确所指的条、款、项以及明示的引用关系。
   十进制条号、款号、项号按原文字面换算，未细分以零表示。存在性与法律判断均由所指版本的外部核对记录提供。
   引用不表示适用整条。多处并列时只检查本处。未核实不作违反处理，其他条件和后果另查。 -/
namespace LocalLaw.Supplement

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十七条（节选）　本条例第十七条
本地法规内部条款定位及引用条件
-/
def localArticle_0a05f7f7fd9a_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 17 0 0 = true ∧ evidence 17 0 0 "条款引用" = some true)
theorem rule_0a05f7f7fd9a_27 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_0a05f7f7fd9a_27 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 17 0 0 = true ∧ evidence 17 0 0 "条款引用" = some true := by simp [localArticle_0a05f7f7fd9a_27]
example : localArticle_0a05f7f7fd9a_27 true (fun a b c => a == 17 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_0a05f7f7fd9a_27 true (fun a _ _ => a == 18) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_0a05f7f7fd9a_27 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_0a05f7f7fd9a_27 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第七十条（节选）　本办法第四十条
本地法规内部条款定位及引用条件
-/
def localArticle_db8c38cd5f79_70 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 40 0 0 = true ∧ evidence 40 0 0 "条款引用" = some true)
theorem rule_db8c38cd5f79_70 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_db8c38cd5f79_70 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 40 0 0 = true ∧ evidence 40 0 0 "条款引用" = some true := by simp [localArticle_db8c38cd5f79_70]
example : localArticle_db8c38cd5f79_70 true (fun a b c => a == 40 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_db8c38cd5f79_70 true (fun a _ _ => a == 41) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_db8c38cd5f79_70 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_db8c38cd5f79_70 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第三十一条（节选）　本办法第二条
本地法规内部条款定位及引用条件
-/
def localArticle_653be1cb680f_31 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 2 0 0 = true ∧ evidence 2 0 0 "条款引用" = some true)
theorem rule_653be1cb680f_31 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_653be1cb680f_31 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 2 0 0 = true ∧ evidence 2 0 0 "条款引用" = some true := by simp [localArticle_653be1cb680f_31]
example : localArticle_653be1cb680f_31 true (fun a b c => a == 2 && b == 0 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_653be1cb680f_31 true (fun a _ _ => a == 3) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_653be1cb680f_31 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_653be1cb680f_31 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十二条（节选）　本条例第二十一条第一款
本地法规内部条款定位及引用条件
-/
def localArticle_e12f1ac97a7b_22 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) : Bool :=
  decide (sameEdition = true ∧ existsAt 21 1 0 = true ∧ evidence 21 1 0 "条款引用" = some true)
theorem rule_e12f1ac97a7b_22 (sameEdition : Bool) (existsAt : Nat → Nat → Nat → Bool) (evidence : Nat → Nat → Nat → String → Option Bool) :
    localArticle_e12f1ac97a7b_22 sameEdition existsAt evidence = true ↔ sameEdition = true ∧ existsAt 21 1 0 = true ∧ evidence 21 1 0 "条款引用" = some true := by simp [localArticle_e12f1ac97a7b_22]
example : localArticle_e12f1ac97a7b_22 true (fun a b c => a == 21 && b == 1 && c == 0) (fun _ _ _ _ => some true) = true := by decide
example : localArticle_e12f1ac97a7b_22 true (fun a _ _ => a == 22) (fun _ _ _ _ => some true) = false := by decide
example : localArticle_e12f1ac97a7b_22 true (fun _ _ _ => true) (fun _ _ _ _ => some false) = false := by decide
example : localArticle_e12f1ac97a7b_22 true (fun _ _ _ => true) (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
