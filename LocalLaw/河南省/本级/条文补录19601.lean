import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十四条（节选）　前款所列场所的具体周边距离，由省人民政府规定。
指定办理主体与事项
-/
def check_8fdd60fcc0de_24 : Rule :=
  ⟨"省人民政府", "规定", .responsible⟩
def applies_8fdd60fcc0de_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所列场所的具体周边距离" && review check_8fdd60fcc0de_24 e == .carriedOut
theorem rule_8fdd60fcc0de_24 (s : String → Bool) (e : Evidence) :
    applies_8fdd60fcc0de_24 s e = true ↔ s "前款所列场所的具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "规定" = .yes := by
  unfold applies_8fdd60fcc0de_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8fdd60fcc0de_24 e
example : tests check_8fdd60fcc0de_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8fdd60fcc0de_24 (fun _ => false) e = false := rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十七条（节选）　本办法具体应用的问题由省公安厅负责解释。
指定办理主体与事项
-/
def check_8fdd60fcc0de_37 : Rule :=
  ⟨"省公安厅", "负责解释", .responsible⟩
def applies_8fdd60fcc0de_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法具体应用的问题" && review check_8fdd60fcc0de_37 e == .carriedOut
theorem rule_8fdd60fcc0de_37 (s : String → Bool) (e : Evidence) :
    applies_8fdd60fcc0de_37 s e = true ↔ s "本办法具体应用的问题" = true ∧
    e.sameCase = true ∧ e.identity "省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省公安厅" "负责解释" = .yes := by
  unfold applies_8fdd60fcc0de_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8fdd60fcc0de_37 e
example : tests check_8fdd60fcc0de_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8fdd60fcc0de_37 (fun _ => false) e = false := rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十六条（节选）　县级以上人民政府征兵办公室成立由本级公安机关负责，兵役机关和教育、人力资源社会保障等部门参加的政治考核组，对预定征集的应征公民进行政治考核。
指定事项与负责主体
-/
def check_84b20201eed3_26 : Rule :=
  ⟨"本级公安机关", "县级以上人民政府征兵办公室成立", .responsible⟩
def applies_84b20201eed3_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府征兵办公室成立" && review check_84b20201eed3_26 e == .carriedOut
theorem rule_84b20201eed3_26 (s : String → Bool) (e : Evidence) :
    applies_84b20201eed3_26 s e = true ↔ s "县级以上人民政府征兵办公室成立" = true ∧
    e.sameCase = true ∧ e.identity "本级公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "县级以上人民政府征兵办公室成立" = .yes ∧ e.conditions = .yes ∧ e.action "本级公安机关" "县级以上人民政府征兵办公室成立" = .yes := by
  unfold applies_84b20201eed3_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_84b20201eed3_26 e
example : tests check_84b20201eed3_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_84b20201eed3_26 (fun _ => false) e = false := rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第二十六条（节选）　暂住证、暂住户口簿由河南省公安厅统一印制。
指定办理主体与事项
-/
def check_97a24fc89460_26 : Rule :=
  ⟨"河南省公安厅", "统一印制", .responsible⟩
def applies_97a24fc89460_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "暂住证、暂住户口簿" && review check_97a24fc89460_26 e == .carriedOut
theorem rule_97a24fc89460_26 (s : String → Bool) (e : Evidence) :
    applies_97a24fc89460_26 s e = true ↔ s "暂住证、暂住户口簿" = true ∧
    e.sameCase = true ∧ e.identity "河南省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一印制" = .yes ∧ e.conditions = .yes ∧ e.action "河南省公安厅" "统一印制" = .yes := by
  unfold applies_97a24fc89460_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_97a24fc89460_26 e
example : tests check_97a24fc89460_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_97a24fc89460_26 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
