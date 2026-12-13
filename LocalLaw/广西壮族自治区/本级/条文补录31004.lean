import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第四条（节选）　应当进行防洪治涝的专项论证
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行防洪治涝的专项论证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_4 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行防洪治涝的专项论证" = some true := by
  cases h : f "进行防洪治涝的专项论证" with
  | none => simp [assess_a284f41ce930_4, h]
  | some v => cases v <;> simp [assess_a284f41ce930_4, h, and_assoc]
example : assess_a284f41ce930_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_4 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_4 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_4 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第五条（节选）　由自治区人民政府水行政主管部门
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"])
theorem rule_a284f41ce930_5 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"] := by
  simp [participant_a284f41ce930_5]
example : participant_a284f41ce930_5 true true "办理方" "自治区" "人民政府水行政主管部门" = true := by decide
example : participant_a284f41ce930_5 true true "接收方" "自治区" "人民政府水行政主管部门" = false := by decide
example : participant_a284f41ce930_5 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_a284f41ce930_5 false true "办理方" "自治区" "人民政府水行政主管部门" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第六条（节选）　由自治区人民政府水行政主管部门
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_6 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"])
theorem rule_a284f41ce930_6 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_6 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"] := by
  simp [participant_a284f41ce930_6]
example : participant_a284f41ce930_6 true true "办理方" "自治区" "人民政府水行政主管部门" = true := by decide
example : participant_a284f41ce930_6 true true "接收方" "自治区" "人民政府水行政主管部门" = false := by decide
example : participant_a284f41ce930_6 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_a284f41ce930_6 false true "办理方" "自治区" "人民政府水行政主管部门" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第七条（节选）　入海河口整治、海岸滩涂开发治理应当符合防洪（潮）规划
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合防洪（潮）规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_7 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合防洪（潮）规划" = some true := by
  cases h : f "符合防洪（潮）规划" with
  | none => simp [assess_a284f41ce930_7, h]
  | some v => cases v <;> simp [assess_a284f41ce930_7, h, and_assoc]
example : assess_a284f41ce930_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_7 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_7 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_7 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第八条（节选）　会同有关部门
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_8 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_a284f41ce930_8 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_8 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_a284f41ce930_8]
example : participant_a284f41ce930_8 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_a284f41ce930_8 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_a284f41ce930_8 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_a284f41ce930_8 false true "共同办理方" "本级" "有关部门" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第九条（节选）　应当予以公告
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以公告").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_9 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以公告" = some true := by
  cases h : f "予以公告" with
  | none => simp [assess_a284f41ce930_9, h]
  | some v => cases v <;> simp [assess_a284f41ce930_9, h, and_assoc]
example : assess_a284f41ce930_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_9 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_9 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_9 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十条（节选）　县级以上人民政府应当组织林业、水利等有关部门有计划地开展流域和区域林草植被建设
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "组织林业、水利等有关部门有计划地开展流域和区域林草植被建设").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_10 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "组织林业、水利等有关部门有计划地开展流域和区域林草植被建设" = some true := by
  cases h : f "组织林业、水利等有关部门有计划地开展流域和区域林草植被建设" with
  | none => simp [assess_a284f41ce930_10, h]
  | some v => cases v <;> simp [assess_a284f41ce930_10, h, and_assoc]
example : assess_a284f41ce930_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_10 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_10 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_10 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_a284f41ce930_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a284f41ce930_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a284f41ce930_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a284f41ce930_11]
example : tierCheck_a284f41ce930_11 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a284f41ce930_11 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_11 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十二条（节选）　由自治区人民政府水行政主管部门组织
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_12 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"])
theorem rule_a284f41ce930_12 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_12 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["自治区"] := by
  simp [participant_a284f41ce930_12]
example : participant_a284f41ce930_12 true true "办理方" "自治区" "人民政府水行政主管部门" = true := by decide
example : participant_a284f41ce930_12 true true "接收方" "自治区" "人民政府水行政主管部门" = false := by decide
example : participant_a284f41ce930_12 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_a284f41ce930_12 false true "办理方" "自治区" "人民政府水行政主管部门" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十七条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_a284f41ce930_17 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_a284f41ce930_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a284f41ce930_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_a284f41ce930_17]
example : tierCheck_a284f41ce930_17 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a284f41ce930_17 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_17 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十条（节选）　由自治区人民政府
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_20 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_a284f41ce930_20 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_20 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_a284f41ce930_20]
example : participant_a284f41ce930_20 true true "办理方" "自治区" "人民政府" = true := by decide
example : participant_a284f41ce930_20 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_a284f41ce930_20 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_a284f41ce930_20 false true "办理方" "自治区" "人民政府" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_a284f41ce930_21 : List String := ["单位", "个人"]
def inClass_a284f41ce930_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a284f41ce930_21)
def roleFor_a284f41ce930_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a284f41ce930_21 p q e cat then some "禁止事项" else none
theorem rule_a284f41ce930_21 (p q e : Bool) (cat : String) :
    roleFor_a284f41ce930_21 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a284f41ce930_21 := by
  simp [roleFor_a284f41ce930_21, inClass_a284f41ce930_21, and_assoc]
example : roleFor_a284f41ce930_21 true true false "单位" = some "禁止事项" := by decide
example : roleFor_a284f41ce930_21 true true false "个人" = some "禁止事项" := by decide
example : roleFor_a284f41ce930_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_a284f41ce930_21 true false false "单位" = none := by decide
example : roleFor_a284f41ce930_21 true true true "单位" = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十三条（节选）　不得擅自在汛期限制水位以上蓄水和任意减少或者加大泄洪流量
明示禁止分句的触发与排除
-/
def assess_a284f41ce930_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自在汛期限制水位以上蓄水和任意减少或者加大泄洪流量").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a284f41ce930_23 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自在汛期限制水位以上蓄水和任意减少或者加大泄洪流量" = some true := by
  cases h : f "擅自在汛期限制水位以上蓄水和任意减少或者加大泄洪流量" with
  | none => simp [assess_a284f41ce930_23, h]
  | some v => cases v <;> simp [assess_a284f41ce930_23, h, and_assoc]
example : assess_a284f41ce930_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a284f41ce930_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a284f41ce930_23 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_23 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_23 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十四条（节选）　县级以上人民政府应当在本级财政预算中
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在本级财政预算中").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_24 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在本级财政预算中" = some true := by
  cases h : f "在本级财政预算中" with
  | none => simp [assess_a284f41ce930_24, h]
  | some v => cases v <;> simp [assess_a284f41ce930_24, h, and_assoc]
example : assess_a284f41ce930_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_24 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_24 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_24 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十五条（节选）　防汛物资应当分级负担、分级储备、分级使用、分级管理
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "分级负担、分级储备、分级使用、分级管理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_25 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "分级负担、分级储备、分级使用、分级管理" = some true := by
  cases h : f "分级负担、分级储备、分级使用、分级管理" with
  | none => simp [assess_a284f41ce930_25, h]
  | some v => cases v <;> simp [assess_a284f41ce930_25, h, and_assoc]
example : assess_a284f41ce930_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_25 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_25 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_25 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a284f41ce930_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a284f41ce930_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a284f41ce930_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a284f41ce930_26]
example : tierCheck_a284f41ce930_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a284f41ce930_26 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a284f41ce930_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十七条（节选）　县级以上人民政府水行政主管部门应当加强防汛工作的监督检查
明示应办分句的履行与缺失
-/
def assess_a284f41ce930_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强防汛工作的监督检查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a284f41ce930_27 (s c e : Bool) (f : String → Option Bool) :
    assess_a284f41ce930_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强防汛工作的监督检查" = some true := by
  cases h : f "加强防汛工作的监督检查" with
  | none => simp [assess_a284f41ce930_27, h]
  | some v => cases v <;> simp [assess_a284f41ce930_27, h, and_assoc]
example : assess_a284f41ce930_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a284f41ce930_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a284f41ce930_27 true true false (fun _ => none) = none := by decide
example : assess_a284f41ce930_27 true true true (fun _ => some true) = none := by decide
example : assess_a284f41ce930_27 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第三十条（节选）　由县级以上人民政府水行政主管部门责令
明示程序对象和机关层级范围
-/
def participant_a284f41ce930_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a284f41ce930_30 (a s : Bool) (r tier b : String) :
    participant_a284f41ce930_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_a284f41ce930_30]
example : participant_a284f41ce930_30 true true "办理方" "县级" "人民政府水行政主管部门" = true := by decide
example : participant_a284f41ce930_30 true true "接收方" "县级" "人民政府水行政主管部门" = false := by decide
example : participant_a284f41ce930_30 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_a284f41ce930_30 false true "办理方" "县级" "人民政府水行政主管部门" = false := by decide

end LocalLaw.Supplement
