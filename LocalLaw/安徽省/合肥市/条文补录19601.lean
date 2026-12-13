import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十三条（节选）　市政城市公共消防供水设施由城市供水单位管理和维护，其经费由同级财政予以保障。
指定办理主体与事项
-/
def check_26073ceee461_43 : Rule :=
  ⟨"城市供水单位", "管理和维护", .responsible⟩
def applies_26073ceee461_43 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市政城市公共消防供水设施" && review check_26073ceee461_43 e == .carriedOut
theorem rule_26073ceee461_43 (s : String → Bool) (e : Evidence) :
    applies_26073ceee461_43 s e = true ↔ s "市政城市公共消防供水设施" = true ∧
    e.sameCase = true ∧ e.identity "城市供水单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理和维护" = .yes ∧ e.conditions = .yes ∧ e.action "城市供水单位" "管理和维护" = .yes := by
  unfold applies_26073ceee461_43
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_26073ceee461_43 e
example : tests check_26073ceee461_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_26073ceee461_43 (fun _ => false) e = false := rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第五条（节选）　市、县（市）区、乡镇人民政府负责本行政区域内的消防工作，主要负责人为第一责任人，分管负责人为主要责任人，其他负责人对职责范围内的消防工作负领导责任。
职责主体与前置条件
-/
def check_d236f17a97c9_5 : Rule :=
  ⟨"市、县（市）区、乡镇人民政府", "本行政区域内的消防工作", .responsible⟩
def applies_d236f17a97c9_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d236f17a97c9_5 e == .carriedOut
theorem rule_d236f17a97c9_5 (s : String → Bool) (e : Evidence) :
    applies_d236f17a97c9_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、县（市）区、乡镇人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的消防工作" = .yes ∧ e.conditions = .yes ∧ e.action "市、县（市）区、乡镇人民政府" "本行政区域内的消防工作" = .yes := by
  unfold applies_d236f17a97c9_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d236f17a97c9_5 e
example : tests check_d236f17a97c9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d236f17a97c9_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
