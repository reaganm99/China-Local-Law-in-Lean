import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十一条（节选）　应当重点加强保护和管理
明示应办分句的履行与缺失
-/
def assess_1355fee6d584_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "重点加强保护和管理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1355fee6d584_11 (s c e : Bool) (f : String → Option Bool) :
    assess_1355fee6d584_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "重点加强保护和管理" = some true := by
  cases h : f "重点加强保护和管理" with
  | none => simp [assess_1355fee6d584_11, h]
  | some v => cases v <;> simp [assess_1355fee6d584_11, h, and_assoc]
example : assess_1355fee6d584_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1355fee6d584_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1355fee6d584_11 true true false (fun _ => none) = none := by decide
example : assess_1355fee6d584_11 true true true (fun _ => some true) = none := by decide
example : assess_1355fee6d584_11 true false false (fun _ => some true) = none := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第五条（节选）　县级以上人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1f2c3ed51a00_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1f2c3ed51a00_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1f2c3ed51a00_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1f2c3ed51a00_5]
example : tierCheck_1f2c3ed51a00_5 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1f2c3ed51a00_5 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1f2c3ed51a00_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1f2c3ed51a00_5 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第六条（节选）　由县（市、区）人民政府水行政主管部门负责
明示程序对象和机关层级范围
-/
def participant_1f2c3ed51a00_6 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县", "县级市", "区"])
theorem rule_1f2c3ed51a00_6 (a s : Bool) (r tier b : String) :
    participant_1f2c3ed51a00_6 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["县", "县级市", "区"] := by
  simp [participant_1f2c3ed51a00_6]
example : participant_1f2c3ed51a00_6 true true "办理方" "县" "人民政府水行政主管部门" = true := by decide
example : participant_1f2c3ed51a00_6 true true "接收方" "县" "人民政府水行政主管部门" = false := by decide
example : participant_1f2c3ed51a00_6 true true "办理方" "县" "其他主体" = false := by decide
example : participant_1f2c3ed51a00_6 false true "办理方" "县" "人民政府水行政主管部门" = false := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第七条（节选）　应当报经原批准机关批准
明示应办分句的履行与缺失
-/
def assess_1f2c3ed51a00_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报经原批准机关批准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1f2c3ed51a00_7 (s c e : Bool) (f : String → Option Bool) :
    assess_1f2c3ed51a00_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报经原批准机关批准" = some true := by
  cases h : f "报经原批准机关批准" with
  | none => simp [assess_1f2c3ed51a00_7, h]
  | some v => cases v <;> simp [assess_1f2c3ed51a00_7, h, and_assoc]
example : assess_1f2c3ed51a00_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1f2c3ed51a00_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1f2c3ed51a00_7 true true false (fun _ => none) = none := by decide
example : assess_1f2c3ed51a00_7 true true true (fun _ => some true) = none := by decide
example : assess_1f2c3ed51a00_7 true false false (fun _ => some true) = none := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1f2c3ed51a00_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1f2c3ed51a00_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1f2c3ed51a00_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1f2c3ed51a00_12]
example : tierCheck_1f2c3ed51a00_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1f2c3ed51a00_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1f2c3ed51a00_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1f2c3ed51a00_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十一条（节选）　县级以上人民政府公安、交通运输等有关部门应当保障防汛指挥车辆和抢险救灾车辆的通行
明示应办分句的履行与缺失
-/
def assess_1f2c3ed51a00_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "保障防汛指挥车辆和抢险救灾车辆的通行").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1f2c3ed51a00_31 (s c e : Bool) (f : String → Option Bool) :
    assess_1f2c3ed51a00_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "保障防汛指挥车辆和抢险救灾车辆的通行" = some true := by
  cases h : f "保障防汛指挥车辆和抢险救灾车辆的通行" with
  | none => simp [assess_1f2c3ed51a00_31, h]
  | some v => cases v <;> simp [assess_1f2c3ed51a00_31, h, and_assoc]
example : assess_1f2c3ed51a00_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1f2c3ed51a00_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1f2c3ed51a00_31 true true false (fun _ => none) = none := by decide
example : assess_1f2c3ed51a00_31 true true true (fun _ => some true) = none := by decide
example : assess_1f2c3ed51a00_31 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
