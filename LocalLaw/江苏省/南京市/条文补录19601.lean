import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十九条（节选）　建筑工程、医药卫生行业和政府采购等招标投标活动中，对有贿赂犯罪和其他严重不正当竞争行为的单位和个人，由有关职能部门依照国家法律法规的规定限制或者取消其在本市从事投标活动的资格，具体实施办法由市人民政府制定。
指定办理主体与事项
-/
def check_05ec6cf29c2d_19 : Rule :=
  ⟨"有关职能部门", "依照国家法律法规的规定限制或者取消其在本市从事投标活动的资格", .responsible⟩
def applies_05ec6cf29c2d_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "建筑工程、医药卫生行业和政府采购等招标投标活动中，对有贿赂犯罪和其他严重不正当竞争行为的单位和个人" && review check_05ec6cf29c2d_19 e == .carriedOut
theorem rule_05ec6cf29c2d_19 (s : String → Bool) (e : Evidence) :
    applies_05ec6cf29c2d_19 s e = true ↔ s "建筑工程、医药卫生行业和政府采购等招标投标活动中，对有贿赂犯罪和其他严重不正当竞争行为的单位和个人" = true ∧
    e.sameCase = true ∧ e.identity "有关职能部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依照国家法律法规的规定限制或者取消其在本市从事投标活动的资格" = .yes ∧ e.conditions = .yes ∧ e.action "有关职能部门" "依照国家法律法规的规定限制或者取消其在本市从事投标活动的资格" = .yes := by
  unfold applies_05ec6cf29c2d_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_05ec6cf29c2d_19 e
example : tests check_05ec6cf29c2d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_05ec6cf29c2d_19 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
