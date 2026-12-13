import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十条（节选）　可以决定由公安、交通等有关部门实行陆地和水面交通管制
明示选择分句的行使与保留
-/
def assess_e15fc4cfeab0_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "决定由公安、交通等有关部门实行陆地和水面交通管制").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_e15fc4cfeab0_30 (s c e : Bool) (f : String → Option Bool) :
    assess_e15fc4cfeab0_30 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "决定由公安、交通等有关部门实行陆地和水面交通管制" = some true := by
  cases h : f "决定由公安、交通等有关部门实行陆地和水面交通管制" with
  | none => simp [assess_e15fc4cfeab0_30, h]
  | some v => cases v <;> simp [assess_e15fc4cfeab0_30, h, and_assoc]
example : assess_e15fc4cfeab0_30 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_e15fc4cfeab0_30 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_e15fc4cfeab0_30 true true false (fun _ => none) = none := by decide
example : assess_e15fc4cfeab0_30 true true true (fun _ => some true) = none := by decide
example : assess_e15fc4cfeab0_30 true false false (fun _ => some true) = none := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十七条（节选）　报请县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_e15fc4cfeab0_37 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报请对象" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e15fc4cfeab0_37 (a s : Bool) (r tier b : String) :
    participant_e15fc4cfeab0_37 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报请对象" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_e15fc4cfeab0_37]
example : participant_e15fc4cfeab0_37 true true "报请对象" "县级" "人民政府" = true := by decide
example : participant_e15fc4cfeab0_37 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_e15fc4cfeab0_37 true true "报请对象" "县级" "其他主体" = false := by decide
example : participant_e15fc4cfeab0_37 false true "报请对象" "县级" "人民政府" = false := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第四十一条（节选）　应当优先列入有关部门的年度建设计划
明示应办分句的履行与缺失
-/
def assess_e15fc4cfeab0_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "优先列入有关部门的年度建设计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e15fc4cfeab0_41 (s c e : Bool) (f : String → Option Bool) :
    assess_e15fc4cfeab0_41 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "优先列入有关部门的年度建设计划" = some true := by
  cases h : f "优先列入有关部门的年度建设计划" with
  | none => simp [assess_e15fc4cfeab0_41, h]
  | some v => cases v <;> simp [assess_e15fc4cfeab0_41, h, and_assoc]
example : assess_e15fc4cfeab0_41 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e15fc4cfeab0_41 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e15fc4cfeab0_41 true true false (fun _ => none) = none := by decide
example : assess_e15fc4cfeab0_41 true true true (fun _ => some true) = none := by decide
example : assess_e15fc4cfeab0_41 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
