import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第七条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_b04108c9d107_7 : List String := ["乡人民政府", "镇人民政府"]
def inClass_b04108c9d107_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b04108c9d107_7)
def roleFor_b04108c9d107_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b04108c9d107_7 p q e cat then some "原文并列范围" else none
theorem rule_b04108c9d107_7 (p q e : Bool) (cat : String) :
    roleFor_b04108c9d107_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b04108c9d107_7 := by
  simp [roleFor_b04108c9d107_7, inClass_b04108c9d107_7, and_assoc]
example : roleFor_b04108c9d107_7 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_b04108c9d107_7 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_b04108c9d107_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_b04108c9d107_7 true false false "乡人民政府" = none := by decide
example : roleFor_b04108c9d107_7 true true true "乡人民政府" = none := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十五条（节选）　应当优先列入本级人民政府的年度建设计划
明示应办分句的履行与缺失
-/
def assess_b04108c9d107_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "优先列入本级人民政府的年度建设计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b04108c9d107_25 (s c e : Bool) (f : String → Option Bool) :
    assess_b04108c9d107_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "优先列入本级人民政府的年度建设计划" = some true := by
  cases h : f "优先列入本级人民政府的年度建设计划" with
  | none => simp [assess_b04108c9d107_25, h]
  | some v => cases v <;> simp [assess_b04108c9d107_25, h, and_assoc]
example : assess_b04108c9d107_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b04108c9d107_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b04108c9d107_25 true true false (fun _ => none) = none := by decide
example : assess_b04108c9d107_25 true true true (fun _ => some true) = none := by decide
example : assess_b04108c9d107_25 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
