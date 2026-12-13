import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十六条（节选）　市规划自然资源主管部门统筹指导本市城市设计实施，区人民政府负责本行政区域内城市设计的实施管理。
职责主体与前置条件
-/
def check_6265f046b122_26 : Rule :=
  ⟨"区人民政府", "本行政区域内城市设计的实施管理", .responsible⟩
def applies_6265f046b122_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市规划自然资源主管部门统筹指导本市城市设计实施" && review check_6265f046b122_26 e == .carriedOut
theorem rule_6265f046b122_26 (s : String → Bool) (e : Evidence) :
    applies_6265f046b122_26 s e = true ↔ s "市规划自然资源主管部门统筹指导本市城市设计实施" = true ∧
    e.sameCase = true ∧ e.identity "区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内城市设计的实施管理" = .yes ∧ e.conditions = .yes ∧ e.action "区人民政府" "本行政区域内城市设计的实施管理" = .yes := by
  unfold applies_6265f046b122_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6265f046b122_26 e
example : tests check_6265f046b122_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6265f046b122_26 (fun _ => false) e = false := rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十三条（节选）　前款所列场所的具体周边距离，由市人民政府规定。
指定办理主体与事项
-/
def check_9b2965b41970_13 : Rule :=
  ⟨"市人民政府", "规定", .responsible⟩
def applies_9b2965b41970_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所列场所的具体周边距离" && review check_9b2965b41970_13 e == .carriedOut
theorem rule_9b2965b41970_13 (s : String → Bool) (e : Evidence) :
    applies_9b2965b41970_13 s e = true ↔ s "前款所列场所的具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府" "规定" = .yes := by
  unfold applies_9b2965b41970_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9b2965b41970_13 e
example : tests check_9b2965b41970_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9b2965b41970_13 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
