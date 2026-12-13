import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第五条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_2c856d295ec0_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2c856d295ec0_5 (a s : Bool) (r tier b : String) :
    participant_2c856d295ec0_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_2c856d295ec0_5]
example : participant_2c856d295ec0_5 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_2c856d295ec0_5 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_2c856d295ec0_5 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_2c856d295ec0_5 false true "办理方" "县级" "人民政府" = false := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第九条（节选）　应当符合防洪规划要求
明示应办分句的履行与缺失
-/
def assess_2c856d295ec0_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合防洪规划要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2c856d295ec0_9 (s c e : Bool) (f : String → Option Bool) :
    assess_2c856d295ec0_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合防洪规划要求" = some true := by
  cases h : f "符合防洪规划要求" with
  | none => simp [assess_2c856d295ec0_9, h]
  | some v => cases v <;> simp [assess_2c856d295ec0_9, h, and_assoc]
example : assess_2c856d295ec0_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2c856d295ec0_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2c856d295ec0_9 true true false (fun _ => none) = none := by decide
example : assess_2c856d295ec0_9 true true true (fun _ => some true) = none := by decide
example : assess_2c856d295ec0_9 true false false (fun _ => some true) = none := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十六条（节选）　报送有关水行政主管部门审查
明示程序对象和机关层级范围
-/
def participant_2c856d295ec0_16 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报送对象" ∧ body = "水行政主管部门" ∧ tier ∈ ["有关"])
theorem rule_2c856d295ec0_16 (a s : Bool) (r tier b : String) :
    participant_2c856d295ec0_16 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报送对象" ∧ b = "水行政主管部门" ∧ tier ∈ ["有关"] := by
  simp [participant_2c856d295ec0_16]
example : participant_2c856d295ec0_16 true true "报送对象" "有关" "水行政主管部门" = true := by decide
example : participant_2c856d295ec0_16 true true "接收方" "有关" "水行政主管部门" = false := by decide
example : participant_2c856d295ec0_16 true true "报送对象" "有关" "其他主体" = false := by decide
example : participant_2c856d295ec0_16 false true "报送对象" "有关" "水行政主管部门" = false := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十四条（节选）　水毁防洪工程设施的修复应当优先列入有关部门的年度建设计划
明示应办分句的履行与缺失
-/
def assess_2c856d295ec0_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "优先列入有关部门的年度建设计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2c856d295ec0_34 (s c e : Bool) (f : String → Option Bool) :
    assess_2c856d295ec0_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "优先列入有关部门的年度建设计划" = some true := by
  cases h : f "优先列入有关部门的年度建设计划" with
  | none => simp [assess_2c856d295ec0_34, h]
  | some v => cases v <;> simp [assess_2c856d295ec0_34, h, and_assoc]
example : assess_2c856d295ec0_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2c856d295ec0_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2c856d295ec0_34 true true false (fun _ => none) = none := by decide
example : assess_2c856d295ec0_34 true true true (fun _ => some true) = none := by decide
example : assess_2c856d295ec0_34 true false false (fun _ => some true) = none := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十八条（节选）　水利建设基金必须按规定用于防洪工程和水利工程的维护和建设
明示必办分句的履行与缺失
-/
def assess_2c856d295ec0_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "按规定用于防洪工程和水利工程的维护和建设").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2c856d295ec0_38 (s c e : Bool) (f : String → Option Bool) :
    assess_2c856d295ec0_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "按规定用于防洪工程和水利工程的维护和建设" = some true := by
  cases h : f "按规定用于防洪工程和水利工程的维护和建设" with
  | none => simp [assess_2c856d295ec0_38, h]
  | some v => cases v <;> simp [assess_2c856d295ec0_38, h, and_assoc]
example : assess_2c856d295ec0_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2c856d295ec0_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2c856d295ec0_38 true true false (fun _ => none) = none := by decide
example : assess_2c856d295ec0_38 true true true (fun _ => some true) = none := by decide
example : assess_2c856d295ec0_38 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
