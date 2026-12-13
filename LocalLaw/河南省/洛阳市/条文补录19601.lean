import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第五条（节选）　市、县（市、区）交通行政管理部门是本行政区域内县乡公路养护管理的主管部门，其县乡公路管理机构具体负责县乡公路的养护管理工作。
职责主体与前置条件
-/
def check_488d2070ba75_5 : Rule :=
  ⟨"其县乡公路管理机构", "县乡公路的养护管理工作", .responsible⟩
def applies_488d2070ba75_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市、县（市、区）交通行政管理部门是本行政区域内县乡公路养护管理的主管部门" && review check_488d2070ba75_5 e == .carriedOut
theorem rule_488d2070ba75_5 (s : String → Bool) (e : Evidence) :
    applies_488d2070ba75_5 s e = true ↔ s "市、县（市、区）交通行政管理部门是本行政区域内县乡公路养护管理的主管部门" = true ∧
    e.sameCase = true ∧ e.identity "其县乡公路管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "县乡公路的养护管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "其县乡公路管理机构" "县乡公路的养护管理工作" = .yes := by
  unfold applies_488d2070ba75_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_488d2070ba75_5 e
example : tests check_488d2070ba75_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_488d2070ba75_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
