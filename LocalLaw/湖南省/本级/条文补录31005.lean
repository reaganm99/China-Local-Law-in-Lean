import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第九条（节选）　报同级人民政府批准
明示程序对象和机关层级范围
-/
def participant_ec2268f15ef2_9 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["同级"])
theorem rule_ec2268f15ef2_9 (a s : Bool) (r tier b : String) :
    participant_ec2268f15ef2_9 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["同级"] := by
  simp [participant_ec2268f15ef2_9]
example : participant_ec2268f15ef2_9 true true "呈报对象" "同级" "人民政府" = true := by decide
example : participant_ec2268f15ef2_9 true true "接收方" "同级" "人民政府" = false := by decide
example : participant_ec2268f15ef2_9 true true "呈报对象" "同级" "其他主体" = false := by decide
example : participant_ec2268f15ef2_9 false true "呈报对象" "同级" "人民政府" = false := by decide

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十二条（节选）　应当报国务院地震行政主管部门批准
明示应办分句的履行与缺失
-/
def assess_119536dbe657_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报国务院地震行政主管部门批准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_119536dbe657_12 (s c e : Bool) (f : String → Option Bool) :
    assess_119536dbe657_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报国务院地震行政主管部门批准" = some true := by
  cases h : f "报国务院地震行政主管部门批准" with
  | none => simp [assess_119536dbe657_12, h]
  | some v => cases v <;> simp [assess_119536dbe657_12, h, and_assoc]
example : assess_119536dbe657_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_119536dbe657_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_119536dbe657_12 true true false (fun _ => none) = none := by decide
example : assess_119536dbe657_12 true true true (fun _ => some true) = none := by decide
example : assess_119536dbe657_12 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
