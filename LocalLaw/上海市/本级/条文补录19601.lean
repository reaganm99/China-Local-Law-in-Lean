import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第四十条（节选）　对不动产登记中的相关失信行为，由不动产机构依法将相关主体的失信信息归集至本市公共信用信息服务平台，由相关部门依法对失信主体实施惩戒措施。
指定办理主体与事项
-/
def check_bf55877ae53a_40 : Rule :=
  ⟨"不动产机构", "依法将相关主体的失信信息归集至本市公共信用信息服务平台", .responsible⟩
def applies_bf55877ae53a_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "对不动产登记中的相关失信行为" && review check_bf55877ae53a_40 e == .carriedOut
theorem rule_bf55877ae53a_40 (s : String → Bool) (e : Evidence) :
    applies_bf55877ae53a_40 s e = true ↔ s "对不动产登记中的相关失信行为" = true ∧
    e.sameCase = true ∧ e.identity "不动产机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法将相关主体的失信信息归集至本市公共信用信息服务平台" = .yes ∧ e.conditions = .yes ∧ e.action "不动产机构" "依法将相关主体的失信信息归集至本市公共信用信息服务平台" = .yes := by
  unfold applies_bf55877ae53a_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bf55877ae53a_40 e
example : tests check_bf55877ae53a_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bf55877ae53a_40 (fun _ => false) e = false := rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十条（节选）　除本条例第四条、第五条、第六条、第七条、第八条、第九条规定的本市国家机关工作人员由市人大常委会任免外，市人大常委会还可以根据国家的有关规定任免本市国家机关的其他工作人员。
指定办理主体与事项
-/
def check_01c31fa0278a_10 : Rule :=
  ⟨"市人大常委会", "任免外", .responsible⟩
def applies_01c31fa0278a_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除本条例第四条、第五条、第六条、第七条、第八条、第九条规定的本市国家机关工作人员" && review check_01c31fa0278a_10 e == .carriedOut
theorem rule_01c31fa0278a_10 (s : String → Bool) (e : Evidence) :
    applies_01c31fa0278a_10 s e = true ↔ s "除本条例第四条、第五条、第六条、第七条、第八条、第九条规定的本市国家机关工作人员" = true ∧
    e.sameCase = true ∧ e.identity "市人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "任免外" = .yes ∧ e.conditions = .yes ∧ e.action "市人大常委会" "任免外" = .yes := by
  unfold applies_01c31fa0278a_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_01c31fa0278a_10 e
example : tests check_01c31fa0278a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_01c31fa0278a_10 (fun _ => false) e = false := rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五条（节选）　医疗保障部门负责本行政区域内医疗保障管理工作，其所属的医疗保障经办机构按照规定职责承担医疗保障相关管理服务职能。
职责主体与前置条件
-/
def check_ce5b2d44e722_5 : Rule :=
  ⟨"医疗保障部门", "本行政区域内医疗保障管理工作", .responsible⟩
def applies_ce5b2d44e722_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ce5b2d44e722_5 e == .carriedOut
theorem rule_ce5b2d44e722_5 (s : String → Bool) (e : Evidence) :
    applies_ce5b2d44e722_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "医疗保障部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内医疗保障管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "医疗保障部门" "本行政区域内医疗保障管理工作" = .yes := by
  unfold applies_ce5b2d44e722_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ce5b2d44e722_5 e
example : tests check_ce5b2d44e722_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ce5b2d44e722_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
