import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十九条（节选）　报请有关人民政府
明示程序对象和机关层级范围
-/
def participant_b5d1a5ca8b9e_19 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报请对象" ∧ body = "人民政府" ∧ tier ∈ ["有关"])
theorem rule_b5d1a5ca8b9e_19 (a s : Bool) (r tier b : String) :
    participant_b5d1a5ca8b9e_19 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报请对象" ∧ b = "人民政府" ∧ tier ∈ ["有关"] := by
  simp [participant_b5d1a5ca8b9e_19]
example : participant_b5d1a5ca8b9e_19 true true "报请对象" "有关" "人民政府" = true := by decide
example : participant_b5d1a5ca8b9e_19 true true "接收方" "有关" "人民政府" = false := by decide
example : participant_b5d1a5ca8b9e_19 true true "报请对象" "有关" "其他主体" = false := by decide
example : participant_b5d1a5ca8b9e_19 false true "报请对象" "有关" "人民政府" = false := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十七条（节选）　防汛车辆通行证由省人民政府防汛指挥机构会同省公安、交通行政主管部门制发。
指定单位办理及其前提
-/
def check_b5d1a5ca8b9e_37 : Rule :=
  ⟨"省人民政府防汛指挥机构", "会同省公安、交通行政主管部门制发", .responsible⟩
def applies_b5d1a5ca8b9e_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "防汛车辆通行证" && review check_b5d1a5ca8b9e_37 e == .carriedOut
theorem rule_b5d1a5ca8b9e_37 (s : String → Bool) (e : Evidence) :
    applies_b5d1a5ca8b9e_37 s e = true ↔ s "防汛车辆通行证" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府防汛指挥机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同省公安、交通行政主管部门制发" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府防汛指挥机构" "会同省公安、交通行政主管部门制发" = .yes := by
  unfold applies_b5d1a5ca8b9e_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b5d1a5ca8b9e_37 e
example : tests check_b5d1a5ca8b9e_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b5d1a5ca8b9e_37 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
