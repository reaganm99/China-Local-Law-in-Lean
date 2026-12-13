import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二条（节选）　应当遵守本办法
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_2 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守本办法").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_2 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_2 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守本办法" = some true := by
  cases h : f "遵守本办法" with
  | none => simp [assess_dfe7bd8f41df_2, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_2, h, and_assoc]
example : assess_dfe7bd8f41df_2 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_2 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_2 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_2 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_2 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第四条（节选）　县级以上人民政府应当加强防沙治沙工作的领导
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强防沙治沙工作的领导").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_4 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强防沙治沙工作的领导" = some true := by
  cases h : f "加强防沙治沙工作的领导" with
  | none => simp [assess_dfe7bd8f41df_4, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_4, h, and_assoc]
example : assess_dfe7bd8f41df_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_4 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_4 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_4 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第五条（节选）　沙化土地相邻的州、市（地）、县（市、区）应当加强跨区域联防联治协作
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强跨区域联防联治协作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_5 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_5 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强跨区域联防联治协作" = some true := by
  cases h : f "加强跨区域联防联治协作" with
  | none => simp [assess_dfe7bd8f41df_5, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_5, h, and_assoc]
example : assess_dfe7bd8f41df_5 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_5 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_5 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_5 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_5 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第六条（节选）　各级人民政府应当加强防沙治沙知识的宣传教育和科学知识普及工作
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强防沙治沙知识的宣传教育和科学知识普及工作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_6 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_6 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强防沙治沙知识的宣传教育和科学知识普及工作" = some true := by
  cases h : f "加强防沙治沙知识的宣传教育和科学知识普及工作" with
  | none => simp [assess_dfe7bd8f41df_6, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_6, h, and_assoc]
example : assess_dfe7bd8f41df_6 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_6 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_6 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_6 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_6 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第七条（节选）　县级以上人民政府应当支持开展防沙治沙科学技术研究、技术推广和科技成果转化应用工作
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "支持开展防沙治沙科学技术研究、技术推广和科技成果转化应用工作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_7 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "支持开展防沙治沙科学技术研究、技术推广和科技成果转化应用工作" = some true := by
  cases h : f "支持开展防沙治沙科学技术研究、技术推广和科技成果转化应用工作" with
  | none => simp [assess_dfe7bd8f41df_7, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_7, h, and_assoc]
example : assess_dfe7bd8f41df_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_7 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_7 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_7 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第八条（节选）　应当遵守防沙治沙规划
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守防沙治沙规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_8 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守防沙治沙规划" = some true := by
  cases h : f "遵守防沙治沙规划" with
  | none => simp [assess_dfe7bd8f41df_8, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_8, h, and_assoc]
example : assess_dfe7bd8f41df_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_8 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_8 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_8 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第九条（节选）　报上一级人民政府批准
明示程序对象和机关层级范围
-/
def participant_dfe7bd8f41df_9 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["上一级"])
theorem rule_dfe7bd8f41df_9 (a s : Bool) (r tier b : String) :
    participant_dfe7bd8f41df_9 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["上一级"] := by
  simp [participant_dfe7bd8f41df_9]
example : participant_dfe7bd8f41df_9 true true "呈报对象" "上一级" "人民政府" = true := by decide
example : participant_dfe7bd8f41df_9 true true "接收方" "上一级" "人民政府" = false := by decide
example : participant_dfe7bd8f41df_9 true true "呈报对象" "上一级" "其他主体" = false := by decide
example : participant_dfe7bd8f41df_9 false true "呈报对象" "上一级" "人民政府" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十一条（节选）　沙化土地所在地区的县级以上人民政府应当加强防沙治沙规划的组织实施工作
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强防沙治沙规划的组织实施工作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_11 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强防沙治沙规划的组织实施工作" = some true := by
  cases h : f "加强防沙治沙规划的组织实施工作" with
  | none => simp [assess_dfe7bd8f41df_11, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_11, h, and_assoc]
example : assess_dfe7bd8f41df_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_11 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_11 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_11 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十二条（节选）　监测结果应当定期向社会公布
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "定期向社会公布").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_12 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "定期向社会公布" = some true := by
  cases h : f "定期向社会公布" with
  | none => simp [assess_dfe7bd8f41df_12, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_12, h, and_assoc]
example : assess_dfe7bd8f41df_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_12 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_12 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_12 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_dfe7bd8f41df_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfe7bd8f41df_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfe7bd8f41df_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfe7bd8f41df_13]
example : tierCheck_dfe7bd8f41df_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfe7bd8f41df_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_dfe7bd8f41df_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfe7bd8f41df_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfe7bd8f41df_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfe7bd8f41df_14]
example : tierCheck_dfe7bd8f41df_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfe7bd8f41df_14 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_dfe7bd8f41df_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfe7bd8f41df_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfe7bd8f41df_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfe7bd8f41df_15]
example : tierCheck_dfe7bd8f41df_15 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfe7bd8f41df_15 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_15 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十六条（节选）　不得批准对防风固沙林网、林带进行采伐
明示禁止分句的触发与排除
-/
def assess_dfe7bd8f41df_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "批准对防风固沙林网、林带进行采伐").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_dfe7bd8f41df_16 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_16 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "批准对防风固沙林网、林带进行采伐" = some true := by
  cases h : f "批准对防风固沙林网、林带进行采伐" with
  | none => simp [assess_dfe7bd8f41df_16, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_16, h, and_assoc]
example : assess_dfe7bd8f41df_16 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_dfe7bd8f41df_16 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_dfe7bd8f41df_16 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_16 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_16 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十七条（节选）　沙化土地所在地区县级以上人民政府应当加强风沙危害区域的草原建设和管理
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强风沙危害区域的草原建设和管理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_17 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强风沙危害区域的草原建设和管理" = some true := by
  cases h : f "加强风沙危害区域的草原建设和管理" with
  | none => simp [assess_dfe7bd8f41df_17, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_17, h, and_assoc]
example : assess_dfe7bd8f41df_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_17 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_17 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_17 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_dfe7bd8f41df_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfe7bd8f41df_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfe7bd8f41df_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfe7bd8f41df_18]
example : tierCheck_dfe7bd8f41df_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfe7bd8f41df_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第十九条（节选）　应当统筹配置防沙治沙用水
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统筹配置防沙治沙用水").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_19 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统筹配置防沙治沙用水" = some true := by
  cases h : f "统筹配置防沙治沙用水" with
  | none => simp [assess_dfe7bd8f41df_19, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_19, h, and_assoc]
example : assess_dfe7bd8f41df_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_19 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_19 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_19 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十一条（节选）　应当依法进行环境影响评价和水资源论证
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法进行环境影响评价和水资源论证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_21 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法进行环境影响评价和水资源论证" = some true := by
  cases h : f "依法进行环境影响评价和水资源论证" with
  | none => simp [assess_dfe7bd8f41df_21, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_21, h, and_assoc]
example : assess_dfe7bd8f41df_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_21 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_21 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_21 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_dfe7bd8f41df_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfe7bd8f41df_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfe7bd8f41df_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfe7bd8f41df_22]
example : tierCheck_dfe7bd8f41df_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfe7bd8f41df_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfe7bd8f41df_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十三条（节选）　沙化土地治理应当坚持统筹森林、草原、湿地、荒漠生态系统保护
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "坚持统筹森林、草原、湿地、荒漠生态系统保护").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_23 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "坚持统筹森林、草原、湿地、荒漠生态系统保护" = some true := by
  cases h : f "坚持统筹森林、草原、湿地、荒漠生态系统保护" with
  | none => simp [assess_dfe7bd8f41df_23, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_23, h, and_assoc]
example : assess_dfe7bd8f41df_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_23 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_23 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_23 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十六条（节选）　鼓励单位和个人因地制宜建设人工草场
明示鼓励分句的参与记录
-/
def assess_dfe7bd8f41df_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单位和个人因地制宜建设人工草场").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_dfe7bd8f41df_26 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_26 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单位和个人因地制宜建设人工草场" = some true := by
  cases h : f "单位和个人因地制宜建设人工草场" with
  | none => simp [assess_dfe7bd8f41df_26, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_26, h, and_assoc]
example : assess_dfe7bd8f41df_26 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_dfe7bd8f41df_26 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_dfe7bd8f41df_26 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_26 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_26 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十八条（节选）　各级人民政府应当遵循自然和经济规律
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵循自然和经济规律").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_28 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵循自然和经济规律" = some true := by
  cases h : f "遵循自然和经济规律" with
  | none => simp [assess_dfe7bd8f41df_28, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_28, h, and_assoc]
example : assess_dfe7bd8f41df_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_28 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_28 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_28 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十九条（节选）　县级以上人民政府应当合理利用沙地资源
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "合理利用沙地资源").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_29 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "合理利用沙地资源" = some true := by
  cases h : f "合理利用沙地资源" with
  | none => simp [assess_dfe7bd8f41df_29, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_29, h, and_assoc]
example : assess_dfe7bd8f41df_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_29 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_29 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_29 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十条（节选）　县级以上人民政府应当引导和支持开展特色经济植物精深加工
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "引导和支持开展特色经济植物精深加工").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_30 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "引导和支持开展特色经济植物精深加工" = some true := by
  cases h : f "引导和支持开展特色经济植物精深加工" with
  | none => simp [assess_dfe7bd8f41df_30, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_30, h, and_assoc]
example : assess_dfe7bd8f41df_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_30 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_30 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_30 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十一条（节选）　县级以上人民政府应当合理利用沙漠自然资源发展特色生态旅游
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "合理利用沙漠自然资源发展特色生态旅游").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_31 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "合理利用沙漠自然资源发展特色生态旅游" = some true := by
  cases h : f "合理利用沙漠自然资源发展特色生态旅游" with
  | none => simp [assess_dfe7bd8f41df_31, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_31, h, and_assoc]
example : assess_dfe7bd8f41df_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_31 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_31 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_31 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十二条（节选）　县级以上人民政府应当规范并支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "规范并支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_32 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "规范并支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目" = some true := by
  cases h : f "规范并支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目" with
  | none => simp [assess_dfe7bd8f41df_32, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_32, h, and_assoc]
example : assess_dfe7bd8f41df_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_32 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_32 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_32 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十三条（节选）　县级以上人民政府应当在本级财政预算中按照防沙治沙规划通过项目预算安排资金
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在本级财政预算中按照防沙治沙规划通过项目预算安排资金").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_33 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_33 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在本级财政预算中按照防沙治沙规划通过项目预算安排资金" = some true := by
  cases h : f "在本级财政预算中按照防沙治沙规划通过项目预算安排资金" with
  | none => simp [assess_dfe7bd8f41df_33, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_33, h, and_assoc]
example : assess_dfe7bd8f41df_33 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_33 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_33 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_33 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_33 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十五条（节选）　县级以上人民政府应当落实天然林保护、公益林保护、草原生态保护补贴奖励等相关制度
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "落实天然林保护、公益林保护、草原生态保护补贴奖励等相关制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_35 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_35 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "落实天然林保护、公益林保护、草原生态保护补贴奖励等相关制度" = some true := by
  cases h : f "落实天然林保护、公益林保护、草原生态保护补贴奖励等相关制度" with
  | none => simp [assess_dfe7bd8f41df_35, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_35, h, and_assoc]
example : assess_dfe7bd8f41df_35 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_35 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_35 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_35 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_35 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十六条（节选）　鼓励金融机构创新金融产品
明示鼓励分句的参与记录
-/
def assess_dfe7bd8f41df_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "金融机构创新金融产品").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_dfe7bd8f41df_36 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_36 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "金融机构创新金融产品" = some true := by
  cases h : f "金融机构创新金融产品" with
  | none => simp [assess_dfe7bd8f41df_36, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_36, h, and_assoc]
example : assess_dfe7bd8f41df_36 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_dfe7bd8f41df_36 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_dfe7bd8f41df_36 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_36 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_36 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十七条（节选）　自治区人民政府应当对防沙治沙科学研究和技术推广提供相应的资金支持
明示应办分句的履行与缺失
-/
def assess_dfe7bd8f41df_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对防沙治沙科学研究和技术推广提供相应的资金支持").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dfe7bd8f41df_37 (s c e : Bool) (f : String → Option Bool) :
    assess_dfe7bd8f41df_37 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对防沙治沙科学研究和技术推广提供相应的资金支持" = some true := by
  cases h : f "对防沙治沙科学研究和技术推广提供相应的资金支持" with
  | none => simp [assess_dfe7bd8f41df_37, h]
  | some v => cases v <;> simp [assess_dfe7bd8f41df_37, h, and_assoc]
example : assess_dfe7bd8f41df_37 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dfe7bd8f41df_37 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dfe7bd8f41df_37 true true false (fun _ => none) = none := by decide
example : assess_dfe7bd8f41df_37 true true true (fun _ => some true) = none := by decide
example : assess_dfe7bd8f41df_37 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二条（节选）　各级人民政府应当将防洪工作纳入国民经济和社会发展规划
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_2 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将防洪工作纳入国民经济和社会发展规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_2 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_2 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将防洪工作纳入国民经济和社会发展规划" = some true := by
  cases h : f "将防洪工作纳入国民经济和社会发展规划" with
  | none => simp [assess_752bd0e5a611_2, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_2, h, and_assoc]
example : assess_752bd0e5a611_2 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_2 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_2 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_2 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_2 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三条（节选）　各级人民政府应当普及防洪知识
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_3 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "普及防洪知识").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_3 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_3 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "普及防洪知识" = some true := by
  cases h : f "普及防洪知识" with
  | none => simp [assess_752bd0e5a611_3, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_3, h, and_assoc]
example : assess_752bd0e5a611_3 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_3 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_3 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_3 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_3 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第四条（节选）　县级以上人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_752bd0e5a611_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_752bd0e5a611_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_752bd0e5a611_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_752bd0e5a611_4]
example : tierCheck_752bd0e5a611_4 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_752bd0e5a611_4 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_4 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第五条（节选）　报自治区人民政府批准
明示程序对象和机关层级范围
-/
def participant_752bd0e5a611_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_752bd0e5a611_5 (a s : Bool) (r tier b : String) :
    participant_752bd0e5a611_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_752bd0e5a611_5]
example : participant_752bd0e5a611_5 true true "呈报对象" "自治区" "人民政府" = true := by decide
example : participant_752bd0e5a611_5 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_752bd0e5a611_5 true true "呈报对象" "自治区" "其他主体" = false := by decide
example : participant_752bd0e5a611_5 false true "呈报对象" "自治区" "人民政府" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_752bd0e5a611_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_752bd0e5a611_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_752bd0e5a611_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_752bd0e5a611_6]
example : tierCheck_752bd0e5a611_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_752bd0e5a611_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第七条（节选）　应当兼顾上下游、左右岸的关系
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "兼顾上下游、左右岸的关系").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_7 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "兼顾上下游、左右岸的关系" = some true := by
  cases h : f "兼顾上下游、左右岸的关系" with
  | none => simp [assess_752bd0e5a611_7, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_7, h, and_assoc]
example : assess_752bd0e5a611_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_7 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_7 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_7 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第八条（节选）　应当依法附具规划同意书
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法附具规划同意书").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_8 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法附具规划同意书" = some true := by
  cases h : f "依法附具规划同意书" with
  | none => simp [assess_752bd0e5a611_8, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_8, h, and_assoc]
example : assess_752bd0e5a611_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_8 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_8 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_8 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第九条（节选）　应当避开山洪和地质灾害多发地带
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "避开山洪和地质灾害多发地带").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_9 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "避开山洪和地质灾害多发地带" = some true := by
  cases h : f "避开山洪和地质灾害多发地带" with
  | none => simp [assess_752bd0e5a611_9, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_9, h, and_assoc]
example : assess_752bd0e5a611_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_9 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_9 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_9 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十条（节选）　应当建设必要的防洪工程设施
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建设必要的防洪工程设施").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_10 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建设必要的防洪工程设施" = some true := by
  cases h : f "建设必要的防洪工程设施" with
  | none => simp [assess_752bd0e5a611_10, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_10, h, and_assoc]
example : assess_752bd0e5a611_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_10 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_10 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_10 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十一条（节选）　县级以上人民政府应当制定防洪工程设施建设计划
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "制定防洪工程设施建设计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_11 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "制定防洪工程设施建设计划" = some true := by
  cases h : f "制定防洪工程设施建设计划" with
  | none => simp [assess_752bd0e5a611_11, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_11, h, and_assoc]
example : assess_752bd0e5a611_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_11 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_11 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_11 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十二条（节选）　城市建设和改造应当符合城市防洪规划
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合城市防洪规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_12 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合城市防洪规划" = some true := by
  cases h : f "符合城市防洪规划" with
  | none => simp [assess_752bd0e5a611_12, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_12, h, and_assoc]
example : assess_752bd0e5a611_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_12 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_12 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_12 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十三条（节选）　县级以上人民政府应当组织有关部门对水库、水电站、大坝进行定期检查和监督管理
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "组织有关部门对水库、水电站、大坝进行定期检查和监督管理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_13 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "组织有关部门对水库、水电站、大坝进行定期检查和监督管理" = some true := by
  cases h : f "组织有关部门对水库、水电站、大坝进行定期检查和监督管理" with
  | none => simp [assess_752bd0e5a611_13, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_13, h, and_assoc]
example : assess_752bd0e5a611_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_13 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_13 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_13 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十五条（节选）　应当征求利害关系人的意见
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "征求利害关系人的意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_15 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "征求利害关系人的意见" = some true := by
  cases h : f "征求利害关系人的意见" with
  | none => simp [assess_752bd0e5a611_15, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_15, h, and_assoc]
example : assess_752bd0e5a611_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_15 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_15 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_15 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十六条（节选）　应当符合防洪标准、规划治导线要求和其他技术要求
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合防洪标准、规划治导线要求和其他技术要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_16 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合防洪标准、规划治导线要求和其他技术要求" = some true := by
  cases h : f "符合防洪标准、规划治导线要求和其他技术要求" with
  | none => simp [assess_752bd0e5a611_16, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_16, h, and_assoc]
example : assess_752bd0e5a611_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_16 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_16 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_16 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十七条（节选）　应当在作业前与有管辖权的水行政主管部门或者流域管理机构签订清除尾堆和废渣、恢复河道和堤防功能的责任书
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在作业前与有管辖权的水行政主管部门或者流域管理机构签订清除尾堆和废渣、恢复河道和堤防功能的责任书").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_17 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在作业前与有管辖权的水行政主管部门或者流域管理机构签订清除尾堆和废渣、恢复河道和堤防功能的责任书" = some true := by
  cases h : f "在作业前与有管辖权的水行政主管部门或者流域管理机构签订清除尾堆和废渣、恢复河道和堤防功能的责任书" with
  | none => simp [assess_752bd0e5a611_17, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_17, h, and_assoc]
example : assess_752bd0e5a611_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_17 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_17 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_17 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_752bd0e5a611_20 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_752bd0e5a611_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_752bd0e5a611_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_752bd0e5a611_20]
example : tierCheck_752bd0e5a611_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_752bd0e5a611_20 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_752bd0e5a611_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十三条（节选）　应当向上一级防汛指挥机构备案
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向上一级防汛指挥机构备案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_23 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向上一级防汛指挥机构备案" = some true := by
  cases h : f "向上一级防汛指挥机构备案" with
  | none => simp [assess_752bd0e5a611_23, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_23, h, and_assoc]
example : assess_752bd0e5a611_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_23 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_23 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_23 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十四条（节选）　水库、水电站的灌溉、发电应当服从防洪的总体安排和要求
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "服从防洪的总体安排和要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_24 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "服从防洪的总体安排和要求" = some true := by
  cases h : f "服从防洪的总体安排和要求" with
  | none => simp [assess_752bd0e5a611_24, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_24, h, and_assoc]
example : assess_752bd0e5a611_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_24 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_24 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_24 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十五条（节选）　可以申请人民法院强制执行
明示选择分句的行使与保留
-/
def assess_752bd0e5a611_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "申请人民法院强制执行").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_752bd0e5a611_25 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_25 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "申请人民法院强制执行" = some true := by
  cases h : f "申请人民法院强制执行" with
  | none => simp [assess_752bd0e5a611_25, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_25, h, and_assoc]
example : assess_752bd0e5a611_25 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_752bd0e5a611_25 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_752bd0e5a611_25 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_25 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_25 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十六条（节选）　必须服从防汛指挥机构的调度指挥
明示必办分句的履行与缺失
-/
def assess_752bd0e5a611_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "服从防汛指挥机构的调度指挥").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_26 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "服从防汛指挥机构的调度指挥" = some true := by
  cases h : f "服从防汛指挥机构的调度指挥" with
  | none => simp [assess_752bd0e5a611_26, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_26, h, and_assoc]
example : assess_752bd0e5a611_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_26 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_26 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_26 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十七条（节选）　县级以上人民政府防汛指挥机构应当在汛前对本行政区域的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作组织检查
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在汛前对本行政区域的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作组织检查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_27 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在汛前对本行政区域的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作组织检查" = some true := by
  cases h : f "在汛前对本行政区域的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作组织检查" with
  | none => simp [assess_752bd0e5a611_27, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_27, h, and_assoc]
example : assess_752bd0e5a611_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_27 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_27 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_27 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十八条（节选）　应当提前向下游和有关部门通报泄洪信息
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提前向下游和有关部门通报泄洪信息").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_28 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提前向下游和有关部门通报泄洪信息" = some true := by
  cases h : f "提前向下游和有关部门通报泄洪信息" with
  | none => simp [assess_752bd0e5a611_28, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_28, h, and_assoc]
example : assess_752bd0e5a611_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_28 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_28 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_28 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十九条（节选）　县（市）人民政府应当对居住在山洪灾害易发河道、山洪沟附近的居民和散居牧民有计划地组织外迁
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对居住在山洪灾害易发河道、山洪沟附近的居民和散居牧民有计划地组织外迁").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_29 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对居住在山洪灾害易发河道、山洪沟附近的居民和散居牧民有计划地组织外迁" = some true := by
  cases h : f "对居住在山洪灾害易发河道、山洪沟附近的居民和散居牧民有计划地组织外迁" with
  | none => simp [assess_752bd0e5a611_29, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_29, h, and_assoc]
example : assess_752bd0e5a611_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_29 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_29 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_29 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十条（节选）　民政、教育等部门应当做好受灾人员的生活救济、学校复课等救灾工作
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "做好受灾人员的生活救济、学校复课等救灾工作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_30 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "做好受灾人员的生活救济、学校复课等救灾工作" = some true := by
  cases h : f "做好受灾人员的生活救济、学校复课等救灾工作" with
  | none => simp [assess_752bd0e5a611_30, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_30, h, and_assoc]
example : assess_752bd0e5a611_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_30 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_30 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_30 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十二条（节选）　各级人民政府应当组织有关部门、单位
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "组织有关部门、单位").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_32 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "组织有关部门、单位" = some true := by
  cases h : f "组织有关部门、单位" with
  | none => simp [assess_752bd0e5a611_32, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_32, h, and_assoc]
example : assess_752bd0e5a611_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_32 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_32 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_32 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十五条（节选）　县级以上人民政府防汛指挥机构用于防汛指挥的车辆，由公安交通管理部门核发特种车辆标志牌；
指定单位办理及其前提
-/
def check_752bd0e5a611_35 : Rule :=
  ⟨"公安交通管理部门", "核发特种车辆标志牌", .responsible⟩
def applies_752bd0e5a611_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府防汛指挥机构用于防汛指挥的车辆" && review check_752bd0e5a611_35 e == .carriedOut
theorem rule_752bd0e5a611_35 (s : String → Bool) (e : Evidence) :
    applies_752bd0e5a611_35 s e = true ↔ s "县级以上人民政府防汛指挥机构用于防汛指挥的车辆" = true ∧
    e.sameCase = true ∧ e.identity "公安交通管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "核发特种车辆标志牌" = .yes ∧ e.conditions = .yes ∧ e.action "公安交通管理部门" "核发特种车辆标志牌" = .yes := by
  unfold applies_752bd0e5a611_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_752bd0e5a611_35 e
example : tests check_752bd0e5a611_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_752bd0e5a611_35 (fun _ => false) e = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十九条（节选）　应当征求生产建设兵团有关管理机构的意见
明示应办分句的履行与缺失
-/
def assess_752bd0e5a611_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "征求生产建设兵团有关管理机构的意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_752bd0e5a611_39 (s c e : Bool) (f : String → Option Bool) :
    assess_752bd0e5a611_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "征求生产建设兵团有关管理机构的意见" = some true := by
  cases h : f "征求生产建设兵团有关管理机构的意见" with
  | none => simp [assess_752bd0e5a611_39, h]
  | some v => cases v <;> simp [assess_752bd0e5a611_39, h, and_assoc]
example : assess_752bd0e5a611_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_752bd0e5a611_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_752bd0e5a611_39 true true false (fun _ => none) = none := by decide
example : assess_752bd0e5a611_39 true true true (fun _ => some true) = none := by decide
example : assess_752bd0e5a611_39 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第五条（节选）　乡镇人民政府和街道办事处
按并列称谓核对人员和机关范围
-/
def participants_314815dd714e_5 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_314815dd714e_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_314815dd714e_5)
def roleFor_314815dd714e_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_314815dd714e_5 p q e cat then some "原文并列范围" else none
theorem rule_314815dd714e_5 (p q e : Bool) (cat : String) :
    roleFor_314815dd714e_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_314815dd714e_5 := by
  simp [roleFor_314815dd714e_5, inClass_314815dd714e_5, and_assoc]
example : roleFor_314815dd714e_5 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_314815dd714e_5 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_314815dd714e_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_314815dd714e_5 true false false "乡人民政府" = none := by decide
example : roleFor_314815dd714e_5 true true true "乡人民政府" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第六条（节选）　本级地震工作主管部门
本级机关与本地层级的匹配
-/
def tierCheck_314815dd714e_6 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "地震工作主管部门" ∧ tier = reference)
theorem rule_314815dd714e_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "地震工作主管部门" ∧ tier = reference := by
  simp [tierCheck_314815dd714e_6]
example : tierCheck_314815dd714e_6 true true "地震工作主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_6 true true "地震工作主管部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_6 true false "地震工作主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第七条（节选）　县级以上人民政府应当建立防震减灾宣传教育工作机制
明示应办分句的履行与缺失
-/
def assess_314815dd714e_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立防震减灾宣传教育工作机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_7 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立防震减灾宣传教育工作机制" = some true := by
  cases h : f "建立防震减灾宣传教育工作机制" with
  | none => simp [assess_314815dd714e_7, h]
  | some v => cases v <;> simp [assess_314815dd714e_7, h, and_assoc]
example : assess_314815dd714e_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_7 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_7 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_7 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第九条（节选）　县级以上人民政府有关部门应当无偿提供编制防震减灾规划需要的相关资料
明示应办分句的履行与缺失
-/
def assess_314815dd714e_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "无偿提供编制防震减灾规划需要的相关资料").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_9 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "无偿提供编制防震减灾规划需要的相关资料" = some true := by
  cases h : f "无偿提供编制防震减灾规划需要的相关资料" with
  | none => simp [assess_314815dd714e_9, h]
  | some v => cases v <;> simp [assess_314815dd714e_9, h, and_assoc]
example : assess_314815dd714e_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_9 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_9 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_9 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十二条（节选）　应当对规划实施情况进行评估
明示应办分句的履行与缺失
-/
def assess_314815dd714e_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对规划实施情况进行评估").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_12 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对规划实施情况进行评估" = some true := by
  cases h : f "对规划实施情况进行评估" with
  | none => simp [assess_314815dd714e_12, h]
  | some v => cases v <;> simp [assess_314815dd714e_12, h, and_assoc]
example : assess_314815dd714e_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_12 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_12 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_12 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十三条（节选）　自治区地震监测台网建设方案应当符合自治区地震环境和经济社会发展需求
明示应办分句的履行与缺失
-/
def assess_314815dd714e_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合自治区地震环境和经济社会发展需求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_13 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合自治区地震环境和经济社会发展需求" = some true := by
  cases h : f "符合自治区地震环境和经济社会发展需求" with
  | none => simp [assess_314815dd714e_13, h]
  | some v => cases v <;> simp [assess_314815dd714e_13, h, and_assoc]
example : assess_314815dd714e_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_13 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_13 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_13 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十四条（节选）　地震工作主管部门应当对专用地震监测台网、强震动监测设施的建设和运行给予技术指导
明示应办分句的履行与缺失
-/
def assess_314815dd714e_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对专用地震监测台网、强震动监测设施的建设和运行给予技术指导").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_14 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对专用地震监测台网、强震动监测设施的建设和运行给予技术指导" = some true := by
  cases h : f "对专用地震监测台网、强震动监测设施的建设和运行给予技术指导" with
  | none => simp [assess_314815dd714e_14, h]
  | some v => cases v <;> simp [assess_314815dd714e_14, h, and_assoc]
example : assess_314815dd714e_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_14 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_14 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_14 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十五条（节选）　自治区地震工作主管部门应当建立和完善地震烈度速报系统
明示应办分句的履行与缺失
-/
def assess_314815dd714e_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立和完善地震烈度速报系统").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_15 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立和完善地震烈度速报系统" = some true := by
  cases h : f "建立和完善地震烈度速报系统" with
  | none => simp [assess_314815dd714e_15, h]
  | some v => cases v <;> simp [assess_314815dd714e_15, h, and_assoc]
example : assess_314815dd714e_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_15 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_15 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_15 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十六条（节选）　县级以上人民政府应当加强群测群防工作
明示应办分句的履行与缺失
-/
def assess_314815dd714e_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强群测群防工作").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_16 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强群测群防工作" = some true := by
  cases h : f "加强群测群防工作" with
  | none => simp [assess_314815dd714e_16, h]
  | some v => cases v <;> simp [assess_314815dd714e_16, h, and_assoc]
example : assess_314815dd714e_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_16 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_16 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_16 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十七条（节选）　任何单位和个人不得编造、散布地震谣言
明示禁止分句的触发与排除
-/
def assess_314815dd714e_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "编造、散布地震谣言").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_314815dd714e_17 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "编造、散布地震谣言" = some true := by
  cases h : f "编造、散布地震谣言" with
  | none => simp [assess_314815dd714e_17, h]
  | some v => cases v <;> simp [assess_314815dd714e_17, h, and_assoc]
example : assess_314815dd714e_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_314815dd714e_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_314815dd714e_17 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_17 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_17 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十八条（节选）　任何单位和个人不得侵占、毁损、拆除或者擅自移动地震监测设施
明示禁止分句的触发与排除
-/
def assess_314815dd714e_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "侵占、毁损、拆除或者擅自移动地震监测设施").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_314815dd714e_18 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "侵占、毁损、拆除或者擅自移动地震监测设施" = some true := by
  cases h : f "侵占、毁损、拆除或者擅自移动地震监测设施" with
  | none => simp [assess_314815dd714e_18, h]
  | some v => cases v <;> simp [assess_314815dd714e_18, h, and_assoc]
example : assess_314815dd714e_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_314815dd714e_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_314815dd714e_18 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_18 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_18 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_19]
example : tierCheck_314815dd714e_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_20]
example : tierCheck_314815dd714e_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十一条（节选）　应当达到抗震设防要求
明示应办分句的履行与缺失
-/
def assess_314815dd714e_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "达到抗震设防要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_21 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "达到抗震设防要求" = some true := by
  cases h : f "达到抗震设防要求" with
  | none => simp [assess_314815dd714e_21, h]
  | some v => cases v <;> simp [assess_314815dd714e_21, h, and_assoc]
example : assess_314815dd714e_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_21 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_21 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_21 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十二条（节选）　应当征求同级人民政府地震工作主管部门意见
明示应办分句的履行与缺失
-/
def assess_314815dd714e_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "征求同级人民政府地震工作主管部门意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_22 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_22 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "征求同级人民政府地震工作主管部门意见" = some true := by
  cases h : f "征求同级人民政府地震工作主管部门意见" with
  | none => simp [assess_314815dd714e_22, h]
  | some v => cases v <;> simp [assess_314815dd714e_22, h, and_assoc]
example : assess_314815dd714e_22 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_22 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_22 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_22 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_22 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十三条（节选）　县级以上人民政府应当建立农村居民住宅建设质量监管机制
明示应办分句的履行与缺失
-/
def assess_314815dd714e_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立农村居民住宅建设质量监管机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_23 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立农村居民住宅建设质量监管机制" = some true := by
  cases h : f "建立农村居民住宅建设质量监管机制" with
  | none => simp [assess_314815dd714e_23, h]
  | some v => cases v <;> simp [assess_314815dd714e_23, h, and_assoc]
example : assess_314815dd714e_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_23 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_23 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_23 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十六条（节选）　地震安全性评价单位承接地震安全性评价工作应当向自治区地震工作主管部门备案
明示应办分句的履行与缺失
-/
def assess_314815dd714e_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向自治区地震工作主管部门备案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_26 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向自治区地震工作主管部门备案" = some true := by
  cases h : f "向自治区地震工作主管部门备案" with
  | none => simp [assess_314815dd714e_26, h]
  | some v => cases v <;> simp [assess_314815dd714e_26, h, and_assoc]
example : assess_314815dd714e_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_26 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_26 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_26 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十八条（节选）　报本级人民政府批准
明示程序对象和机关层级范围
-/
def participant_314815dd714e_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["本级"])
theorem rule_314815dd714e_28 (a s : Bool) (r tier b : String) :
    participant_314815dd714e_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["本级"] := by
  simp [participant_314815dd714e_28]
example : participant_314815dd714e_28 true true "呈报对象" "本级" "人民政府" = true := by decide
example : participant_314815dd714e_28 true true "接收方" "本级" "人民政府" = false := by decide
example : participant_314815dd714e_28 true true "呈报对象" "本级" "其他主体" = false := by decide
example : participant_314815dd714e_28 false true "呈报对象" "本级" "人民政府" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_29]
example : tierCheck_314815dd714e_29 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_29 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_29 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_32]
example : tierCheck_314815dd714e_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_33]
example : tierCheck_314815dd714e_33 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_33 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_33 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十七条（节选）　地震灾区、波及区人民政府应当收集、汇总地震灾情
明示应办分句的履行与缺失
-/
def assess_314815dd714e_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "收集、汇总地震灾情").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_37 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_37 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "收集、汇总地震灾情" = some true := by
  cases h : f "收集、汇总地震灾情" with
  | none => simp [assess_314815dd714e_37, h]
  | some v => cases v <;> simp [assess_314815dd714e_37, h, and_assoc]
example : assess_314815dd714e_37 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_37 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_37 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_37 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_37 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十八条（节选）　县级以上人民政府有关部门
县级以上地方机关的种类和层级
-/
def tierCheck_314815dd714e_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_314815dd714e_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_314815dd714e_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_314815dd714e_38]
example : tierCheck_314815dd714e_38 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_314815dd714e_38 true true "人民政府有关部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_314815dd714e_38 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十九条（节选）　向自治区人民政府报告
明示程序对象和机关层级范围
-/
def participant_314815dd714e_39 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_314815dd714e_39 (a s : Bool) (r tier b : String) :
    participant_314815dd714e_39 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_314815dd714e_39]
example : participant_314815dd714e_39 true true "接收方" "自治区" "人民政府" = true := by decide
example : participant_314815dd714e_39 true true "办理方" "自治区" "人民政府" = false := by decide
example : participant_314815dd714e_39 true true "接收方" "自治区" "其他主体" = false := by decide
example : participant_314815dd714e_39 false true "接收方" "自治区" "人民政府" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十三条（节选）　县级以上人民政府应当通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金
明示应办分句的履行与缺失
-/
def assess_314815dd714e_43 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_314815dd714e_43 (s c e : Bool) (f : String → Option Bool) :
    assess_314815dd714e_43 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金" = some true := by
  cases h : f "通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金" with
  | none => simp [assess_314815dd714e_43, h]
  | some v => cases v <;> simp [assess_314815dd714e_43, h, and_assoc]
example : assess_314815dd714e_43 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_314815dd714e_43 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_314815dd714e_43 true true false (fun _ => none) = none := by decide
example : assess_314815dd714e_43 true true true (fun _ => some true) = none := by decide
example : assess_314815dd714e_43 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
