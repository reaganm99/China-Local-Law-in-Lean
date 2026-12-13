import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十四条（节选）　沙化土地所在地区的县级以上地方人民政府林业草原和农业农村主管部门应当重点组织建设人工、半人工草场
明示应办分句的履行与缺失
-/
def assess_5b0557a60770_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "重点组织建设人工、半人工草场").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_5b0557a60770_14 (s c e : Bool) (f : String → Option Bool) :
    assess_5b0557a60770_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "重点组织建设人工、半人工草场" = some true := by
  cases h : f "重点组织建设人工、半人工草场" with
  | none => simp [assess_5b0557a60770_14, h]
  | some v => cases v <;> simp [assess_5b0557a60770_14, h, and_assoc]
example : assess_5b0557a60770_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_5b0557a60770_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_5b0557a60770_14 true true false (fun _ => none) = none := by decide
example : assess_5b0557a60770_14 true true true (fun _ => some true) = none := by decide
example : assess_5b0557a60770_14 true false false (fun _ => some true) = none := by decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第二十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_5b0557a60770_20 : List String := ["单位", "个人"]
def inClass_5b0557a60770_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5b0557a60770_20)
def roleFor_5b0557a60770_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5b0557a60770_20 p q e cat then some "原文并列范围" else none
theorem rule_5b0557a60770_20 (p q e : Bool) (cat : String) :
    roleFor_5b0557a60770_20 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5b0557a60770_20 := by
  simp [roleFor_5b0557a60770_20, inClass_5b0557a60770_20, and_assoc]
example : roleFor_5b0557a60770_20 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_5b0557a60770_20 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_5b0557a60770_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_5b0557a60770_20 true false false "单位" = none := by decide
example : roleFor_5b0557a60770_20 true true true "单位" = none := by decide

end LocalLaw.Supplement
