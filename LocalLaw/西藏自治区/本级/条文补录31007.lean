import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c8a4fd7ea7a5_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c8a4fd7ea7a5_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c8a4fd7ea7a5_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c8a4fd7ea7a5_18]
example : tierCheck_c8a4fd7ea7a5_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c8a4fd7ea7a5_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c8a4fd7ea7a5_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c8a4fd7ea7a5_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十六条（节选）　应当达到抗震设防要求
明示应办分句的履行与缺失
-/
def assess_c8a4fd7ea7a5_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "达到抗震设防要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c8a4fd7ea7a5_36 (s c e : Bool) (f : String → Option Bool) :
    assess_c8a4fd7ea7a5_36 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "达到抗震设防要求" = some true := by
  cases h : f "达到抗震设防要求" with
  | none => simp [assess_c8a4fd7ea7a5_36, h]
  | some v => cases v <;> simp [assess_c8a4fd7ea7a5_36, h, and_assoc]
example : assess_c8a4fd7ea7a5_36 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c8a4fd7ea7a5_36 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c8a4fd7ea7a5_36 true true false (fun _ => none) = none := by decide
example : assess_c8a4fd7ea7a5_36 true true true (fun _ => some true) = none := by decide
example : assess_c8a4fd7ea7a5_36 true false false (fun _ => some true) = none := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十八条（节选）　县（市、区）人民政府负责
地方分句所列主体与事项类别
-/
def participants_c8a4fd7ea7a5_48 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_c8a4fd7ea7a5_48 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c8a4fd7ea7a5_48)
def roleFor_c8a4fd7ea7a5_48 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c8a4fd7ea7a5_48 p q e cat then some "职责范围" else none
theorem rule_c8a4fd7ea7a5_48 (p q e : Bool) (cat : String) :
    roleFor_c8a4fd7ea7a5_48 p q e cat = some "职责范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c8a4fd7ea7a5_48 := by
  simp [roleFor_c8a4fd7ea7a5_48, inClass_c8a4fd7ea7a5_48, and_assoc]
example : roleFor_c8a4fd7ea7a5_48 true true false "县人民政府" = some "职责范围" := by decide
example : roleFor_c8a4fd7ea7a5_48 true true false "区人民政府" = some "职责范围" := by decide
example : roleFor_c8a4fd7ea7a5_48 true true false "未列入的其他类别" = none := by decide
example : roleFor_c8a4fd7ea7a5_48 true false false "县人民政府" = none := by decide
example : roleFor_c8a4fd7ea7a5_48 true true true "县人民政府" = none := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c8a4fd7ea7a5_60 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c8a4fd7ea7a5_60 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c8a4fd7ea7a5_60 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c8a4fd7ea7a5_60]
example : tierCheck_c8a4fd7ea7a5_60 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c8a4fd7ea7a5_60 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c8a4fd7ea7a5_60 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c8a4fd7ea7a5_60 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第七十四条（节选）　报请同级人民政府予以
明示程序对象和机关层级范围
-/
def participant_c8a4fd7ea7a5_74 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报请对象" ∧ body = "人民政府" ∧ tier ∈ ["同级"])
theorem rule_c8a4fd7ea7a5_74 (a s : Bool) (r tier b : String) :
    participant_c8a4fd7ea7a5_74 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报请对象" ∧ b = "人民政府" ∧ tier ∈ ["同级"] := by
  simp [participant_c8a4fd7ea7a5_74]
example : participant_c8a4fd7ea7a5_74 true true "报请对象" "同级" "人民政府" = true := by decide
example : participant_c8a4fd7ea7a5_74 true true "接收方" "同级" "人民政府" = false := by decide
example : participant_c8a4fd7ea7a5_74 true true "报请对象" "同级" "其他主体" = false := by decide
example : participant_c8a4fd7ea7a5_74 false true "报请对象" "同级" "人民政府" = false := by decide

end LocalLaw.Supplement
