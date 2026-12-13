import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第七条（节选）　跨区（市）县水域的渔业工作，由有关区（市）县人民政府协商制定管理办法，也可由市渔业行政主管部门及其所属的渔政监督管理机构监督管理。
指定办理主体与事项
-/
def check_10943c2a2fd2_7 : Rule :=
  ⟨"有关区（市）县人民政府", "协商制定管理办法", .responsible⟩
def applies_10943c2a2fd2_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "跨区（市）县水域的渔业工作" && review check_10943c2a2fd2_7 e == .carriedOut
theorem rule_10943c2a2fd2_7 (s : String → Bool) (e : Evidence) :
    applies_10943c2a2fd2_7 s e = true ↔ s "跨区（市）县水域的渔业工作" = true ∧
    e.sameCase = true ∧ e.identity "有关区（市）县人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协商制定管理办法" = .yes ∧ e.conditions = .yes ∧ e.action "有关区（市）县人民政府" "协商制定管理办法" = .yes := by
  unfold applies_10943c2a2fd2_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_10943c2a2fd2_7 e
example : tests check_10943c2a2fd2_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_10943c2a2fd2_7 (fun _ => false) e = false := rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十七条（节选）　法规解释草案由常务委员会法制工作机构，在征求有关专门委员会、有关部门的意见后拟订，由主任会议决定列入常务委员会会议议程。
指定办理主体与事项
-/
def check_13842227fe27_57 : Rule :=
  ⟨"主任会议", "决定列入常务委员会会议议程", .responsible⟩
def applies_13842227fe27_57 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "法规解释草案由常务委员会法制工作机构，在征求有关专门委员会、有关部门的意见后拟订" && review check_13842227fe27_57 e == .carriedOut
theorem rule_13842227fe27_57 (s : String → Bool) (e : Evidence) :
    applies_13842227fe27_57 s e = true ↔ s "法规解释草案由常务委员会法制工作机构，在征求有关专门委员会、有关部门的意见后拟订" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定列入常务委员会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "决定列入常务委员会会议议程" = .yes := by
  unfold applies_13842227fe27_57
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_13842227fe27_57 e
example : tests check_13842227fe27_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_13842227fe27_57 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
