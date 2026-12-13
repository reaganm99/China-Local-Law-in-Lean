import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十九条（节选）　自治区卫生健康行政部门指定的医疗、保健机构负责本行政区域内的母婴保健监测和技术指导。
职责主体与前置条件
-/
def check_2d3f842df26e_19 : Rule :=
  ⟨"自治区卫生健康行政部门指定的医疗、保健机构", "本行政区域内的母婴保健监测和技术指导", .responsible⟩
def applies_2d3f842df26e_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_2d3f842df26e_19 e == .carriedOut
theorem rule_2d3f842df26e_19 (s : String → Bool) (e : Evidence) :
    applies_2d3f842df26e_19 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区卫生健康行政部门指定的医疗、保健机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的母婴保健监测和技术指导" = .yes ∧ e.conditions = .yes ∧ e.action "自治区卫生健康行政部门指定的医疗、保健机构" "本行政区域内的母婴保健监测和技术指导" = .yes := by
  unfold applies_2d3f842df26e_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2d3f842df26e_19 e
example : tests check_2d3f842df26e_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2d3f842df26e_19 (fun _ => false) e = false := rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十一条（节选）　地方性法规、自治条例、单行条例解释草案由自治区人民代表大会常务委员会法制工作委员会研究拟订，由主任会议决定列入常务委员会会议议程。
指定办理主体与事项
-/
def check_53969ad9ee78_61 : Rule :=
  ⟨"主任会议", "决定列入常务委员会会议议程", .responsible⟩
def applies_53969ad9ee78_61 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "地方性法规、自治条例、单行条例解释草案由自治区人民代表大会常务委员会法制工作委员会研究拟订" && review check_53969ad9ee78_61 e == .carriedOut
theorem rule_53969ad9ee78_61 (s : String → Bool) (e : Evidence) :
    applies_53969ad9ee78_61 s e = true ↔ s "地方性法规、自治条例、单行条例解释草案由自治区人民代表大会常务委员会法制工作委员会研究拟订" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定列入常务委员会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "决定列入常务委员会会议议程" = .yes := by
  unfold applies_53969ad9ee78_61
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_53969ad9ee78_61 e
example : tests check_53969ad9ee78_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_53969ad9ee78_61 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
