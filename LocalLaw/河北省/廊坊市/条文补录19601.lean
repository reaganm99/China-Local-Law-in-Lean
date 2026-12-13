import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第九条（节选）　管理责任人负责责任区域内垃圾的清扫和分类投放管理，对违反垃圾管理规定的行为予以劝阻；
职责主体与前置条件
-/
def check_863980df5f08_9 : Rule :=
  ⟨"管理责任人", "责任区域内垃圾的清扫和分类投放管理", .responsible⟩
def applies_863980df5f08_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_863980df5f08_9 e == .carriedOut
theorem rule_863980df5f08_9 (s : String → Bool) (e : Evidence) :
    applies_863980df5f08_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管理责任人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责任区域内垃圾的清扫和分类投放管理" = .yes ∧ e.conditions = .yes ∧ e.action "管理责任人" "责任区域内垃圾的清扫和分类投放管理" = .yes := by
  unfold applies_863980df5f08_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_863980df5f08_9 e
example : tests check_863980df5f08_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_863980df5f08_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
