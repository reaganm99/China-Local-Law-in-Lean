import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第五条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_b330a62c6896_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_b330a62c6896_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b330a62c6896_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_b330a62c6896_5]
example : tierCheck_b330a62c6896_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b330a62c6896_5 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_b330a62c6896_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b330a62c6896_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_b330a62c6896_18 : List String := ["单位", "个人"]
def inClass_b330a62c6896_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b330a62c6896_18)
def roleFor_b330a62c6896_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b330a62c6896_18 p q e cat then some "原文并列范围" else none
theorem rule_b330a62c6896_18 (p q e : Bool) (cat : String) :
    roleFor_b330a62c6896_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b330a62c6896_18 := by
  simp [roleFor_b330a62c6896_18, inClass_b330a62c6896_18, and_assoc]
example : roleFor_b330a62c6896_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_b330a62c6896_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_b330a62c6896_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_b330a62c6896_18 true false false "单位" = none := by decide
example : roleFor_b330a62c6896_18 true true true "单位" = none := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十四条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_b330a62c6896_24 : List String := ["单位", "个人"]
def inClass_b330a62c6896_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b330a62c6896_24)
def roleFor_b330a62c6896_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b330a62c6896_24 p q e cat then some "鼓励事项" else none
theorem rule_b330a62c6896_24 (p q e : Bool) (cat : String) :
    roleFor_b330a62c6896_24 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b330a62c6896_24 := by
  simp [roleFor_b330a62c6896_24, inClass_b330a62c6896_24, and_assoc]
example : roleFor_b330a62c6896_24 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_b330a62c6896_24 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_b330a62c6896_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_b330a62c6896_24 true false false "单位" = none := by decide
example : roleFor_b330a62c6896_24 true true true "单位" = none := by decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第九条（节选）　应当向上一级水行政主管部门备案
明示应办分句的履行与缺失
-/
def assess_0fe6b905fee2_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向上一级水行政主管部门备案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0fe6b905fee2_9 (s c e : Bool) (f : String → Option Bool) :
    assess_0fe6b905fee2_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向上一级水行政主管部门备案" = some true := by
  cases h : f "向上一级水行政主管部门备案" with
  | none => simp [assess_0fe6b905fee2_9, h]
  | some v => cases v <;> simp [assess_0fe6b905fee2_9, h, and_assoc]
example : assess_0fe6b905fee2_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0fe6b905fee2_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0fe6b905fee2_9 true true false (fun _ => none) = none := by decide
example : assess_0fe6b905fee2_9 true true true (fun _ => some true) = none := by decide
example : assess_0fe6b905fee2_9 true false false (fun _ => some true) = none := by decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十一条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_0fe6b905fee2_41 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_0fe6b905fee2_41 (a s : Bool) (r tier b : String) :
    participant_0fe6b905fee2_41 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_0fe6b905fee2_41]
example : participant_0fe6b905fee2_41 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_0fe6b905fee2_41 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_0fe6b905fee2_41 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_0fe6b905fee2_41 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
