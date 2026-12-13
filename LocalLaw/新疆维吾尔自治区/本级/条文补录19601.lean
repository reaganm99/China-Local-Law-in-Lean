import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十八条（节选）　自治区人民政府市场监督管理部门负责棉花质量公证检验的监督管理，组织实施监督抽验，依法查处在公证检验中违规检验、弄虚作假、违规收费等违法行为。
职责主体与前置条件
-/
def check_f236b964ad48_18 : Rule :=
  ⟨"自治区人民政府市场监督管理部门", "棉花质量公证检验的监督管理", .responsible⟩
def applies_f236b964ad48_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f236b964ad48_18 e == .carriedOut
theorem rule_f236b964ad48_18 (s : String → Bool) (e : Evidence) :
    applies_f236b964ad48_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区人民政府市场监督管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "棉花质量公证检验的监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "自治区人民政府市场监督管理部门" "棉花质量公证检验的监督管理" = .yes := by
  unfold applies_f236b964ad48_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f236b964ad48_18 e
example : tests check_f236b964ad48_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f236b964ad48_18 (fun _ => false) e = false := rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十八条（节选）　自治区边防领导机构负责边境管控设施规划、建设、管理、保障工作的组织领导、统筹协调。
职责主体与前置条件
-/
def check_a83d2f297a4a_18 : Rule :=
  ⟨"自治区边防领导机构", "边境管控设施规划、建设、管理、保障工作的组织领导、统筹协调", .responsible⟩
def applies_a83d2f297a4a_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a83d2f297a4a_18 e == .carriedOut
theorem rule_a83d2f297a4a_18 (s : String → Bool) (e : Evidence) :
    applies_a83d2f297a4a_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区边防领导机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "边境管控设施规划、建设、管理、保障工作的组织领导、统筹协调" = .yes ∧ e.conditions = .yes ∧ e.action "自治区边防领导机构" "边境管控设施规划、建设、管理、保障工作的组织领导、统筹协调" = .yes := by
  unfold applies_a83d2f297a4a_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a83d2f297a4a_18 e
example : tests check_a83d2f297a4a_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a83d2f297a4a_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
