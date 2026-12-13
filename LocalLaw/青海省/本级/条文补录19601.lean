import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十八条（节选）　地方性法规解释草案由常务委员会工作机构研究拟订，由主任会议决定列入常务委员会会议议程。
指定办理主体与事项
-/
def check_e847b4816944_48 : Rule :=
  ⟨"主任会议", "决定列入常务委员会会议议程", .responsible⟩
def applies_e847b4816944_48 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "地方性法规解释草案由常务委员会工作机构研究拟订" && review check_e847b4816944_48 e == .carriedOut
theorem rule_e847b4816944_48 (s : String → Bool) (e : Evidence) :
    applies_e847b4816944_48 s e = true ↔ s "地方性法规解释草案由常务委员会工作机构研究拟订" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定列入常务委员会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "决定列入常务委员会会议议程" = .yes := by
  unfold applies_e847b4816944_48
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e847b4816944_48 e
example : tests check_e847b4816944_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e847b4816944_48 (fun _ => false) e = false := rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十三条（节选）　矿长和主管安全、生产、技术工作的副矿长，由安全生产监督管理部门会同矿山企业的主管部门考核，取得安全生产监督管理部门核发的《矿长安全技术业务资格证书》后，方可上岗。
指定办理主体与事项
-/
def check_92ee84967417_23 : Rule :=
  ⟨"安全生产监督管理部门", "会同矿山企业的主管部门考核", .responsible⟩
def applies_92ee84967417_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "矿长和主管安全、生产、技术工作的副矿长" && review check_92ee84967417_23 e == .carriedOut
theorem rule_92ee84967417_23 (s : String → Bool) (e : Evidence) :
    applies_92ee84967417_23 s e = true ↔ s "矿长和主管安全、生产、技术工作的副矿长" = true ∧
    e.sameCase = true ∧ e.identity "安全生产监督管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同矿山企业的主管部门考核" = .yes ∧ e.conditions = .yes ∧ e.action "安全生产监督管理部门" "会同矿山企业的主管部门考核" = .yes := by
  unfold applies_92ee84967417_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_92ee84967417_23 e
example : tests check_92ee84967417_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_92ee84967417_23 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
