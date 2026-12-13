import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第五条（节选）　旗县级以上人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_0f110ce352aa_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0f110ce352aa_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0f110ce352aa_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0f110ce352aa_5]
example : tierCheck_0f110ce352aa_5 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0f110ce352aa_5 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0f110ce352aa_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0f110ce352aa_5 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十二条（节选）　防汛车辆标志按行政区域由防汛指挥机构制发，通行证由交通部门统一办理。
指定承办关系与权限
-/
def check_0f110ce352aa_32 : Rule :=
  ⟨"交通部门", "通行证", .responsible⟩
def applies_0f110ce352aa_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "防汛车辆标志按行政区域由防汛指挥机构制发" && review check_0f110ce352aa_32 e == .carriedOut
theorem rule_0f110ce352aa_32 (s : String → Bool) (e : Evidence) :
    applies_0f110ce352aa_32 s e = true ↔ s "防汛车辆标志按行政区域由防汛指挥机构制发" = true ∧
    e.sameCase = true ∧ e.identity "交通部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "通行证" = .yes ∧ e.conditions = .yes ∧ e.action "交通部门" "通行证" = .yes := by
  unfold applies_0f110ce352aa_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0f110ce352aa_32 e
example : tests check_0f110ce352aa_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0f110ce352aa_32 (fun _ => false) e = false := rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第四十三条（节选）　由旗县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_0f110ce352aa_43 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0f110ce352aa_43 (a s : Bool) (r tier b : String) :
    participant_0f110ce352aa_43 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_0f110ce352aa_43]
example : participant_0f110ce352aa_43 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_0f110ce352aa_43 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_0f110ce352aa_43 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_0f110ce352aa_43 false true "办理方" "县级" "人民政府" = false := by decide

end LocalLaw.Supplement
