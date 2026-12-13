import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十五条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_d2e42380659c_15 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d2e42380659c_15 (a s : Bool) (r tier b : String) :
    participant_d2e42380659c_15 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_d2e42380659c_15]
example : participant_d2e42380659c_15 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_d2e42380659c_15 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_d2e42380659c_15 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_d2e42380659c_15 false true "办理方" "县级" "人民政府" = false := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d2e42380659c_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d2e42380659c_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d2e42380659c_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d2e42380659c_22]
example : tierCheck_d2e42380659c_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d2e42380659c_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d2e42380659c_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d2e42380659c_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十六条（节选）　市、县人民政府
按并列称谓核对人员和机关范围
-/
def participants_d2e42380659c_26 : List String := ["市人民政府", "县人民政府"]
def inClass_d2e42380659c_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d2e42380659c_26)
def roleFor_d2e42380659c_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d2e42380659c_26 p q e cat then some "原文并列范围" else none
theorem rule_d2e42380659c_26 (p q e : Bool) (cat : String) :
    roleFor_d2e42380659c_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d2e42380659c_26 := by
  simp [roleFor_d2e42380659c_26, inClass_d2e42380659c_26, and_assoc]
example : roleFor_d2e42380659c_26 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_d2e42380659c_26 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_d2e42380659c_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_d2e42380659c_26 true false false "市人民政府" = none := by decide
example : roleFor_d2e42380659c_26 true true true "市人民政府" = none := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十九条（节选）　防汛车辆标志牌由县级以上人民政府防汛指挥机构会同交通、公安等有关部门制发。
指定单位办理及其前提
-/
def check_d2e42380659c_29 : Rule :=
  ⟨"县级以上人民政府防汛指挥机构", "会同交通、公安等有关部门制发", .responsible⟩
def applies_d2e42380659c_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "防汛车辆标志牌" && review check_d2e42380659c_29 e == .carriedOut
theorem rule_d2e42380659c_29 (s : String → Bool) (e : Evidence) :
    applies_d2e42380659c_29 s e = true ↔ s "防汛车辆标志牌" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府防汛指挥机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同交通、公安等有关部门制发" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府防汛指挥机构" "会同交通、公安等有关部门制发" = .yes := by
  unfold applies_d2e42380659c_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d2e42380659c_29 e
example : tests check_d2e42380659c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d2e42380659c_29 (fun _ => false) e = false := rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十三条（节选）　水毁防洪工程的修复应当优先列入有关部门的年度建设计划
明示应办分句的履行与缺失
-/
def assess_d2e42380659c_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "优先列入有关部门的年度建设计划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_d2e42380659c_33 (s c e : Bool) (f : String → Option Bool) :
    assess_d2e42380659c_33 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "优先列入有关部门的年度建设计划" = some true := by
  cases h : f "优先列入有关部门的年度建设计划" with
  | none => simp [assess_d2e42380659c_33, h]
  | some v => cases v <;> simp [assess_d2e42380659c_33, h, and_assoc]
example : assess_d2e42380659c_33 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_d2e42380659c_33 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_d2e42380659c_33 true true false (fun _ => none) = none := by decide
example : assess_d2e42380659c_33 true true true (fun _ => some true) = none := by decide
example : assess_d2e42380659c_33 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四十条（节选）　由县级以上人民政府水行政主管部门
明示程序对象和机关层级范围
-/
def participant_d2e42380659c_40 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d2e42380659c_40 (a s : Bool) (r tier b : String) :
    participant_d2e42380659c_40 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_d2e42380659c_40]
example : participant_d2e42380659c_40 true true "办理方" "县级" "人民政府水行政主管部门" = true := by decide
example : participant_d2e42380659c_40 true true "接收方" "县级" "人民政府水行政主管部门" = false := by decide
example : participant_d2e42380659c_40 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_d2e42380659c_40 false true "办理方" "县级" "人民政府水行政主管部门" = false := by decide

end LocalLaw.Supplement
