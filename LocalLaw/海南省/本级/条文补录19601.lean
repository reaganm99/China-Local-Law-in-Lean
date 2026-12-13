import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十三条（节选）　除依法应由国家审核公布的重要地理信息数据之外，其他重要地理信息数据由省测绘地理信息主管部门进行审核，必要时与其他有关部门会商后，报省人民政府批准并公布。
指定办理主体与事项
-/
def check_259d9aa9d1dc_23 : Rule :=
  ⟨"省测绘地理信息主管部门", "进行审核", .responsible⟩
def applies_259d9aa9d1dc_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除依法应由国家审核公布的重要地理信息数据之外，其他重要地理信息数据" && review check_259d9aa9d1dc_23 e == .carriedOut
theorem rule_259d9aa9d1dc_23 (s : String → Bool) (e : Evidence) :
    applies_259d9aa9d1dc_23 s e = true ↔ s "除依法应由国家审核公布的重要地理信息数据之外，其他重要地理信息数据" = true ∧
    e.sameCase = true ∧ e.identity "省测绘地理信息主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "进行审核" = .yes ∧ e.conditions = .yes ∧ e.action "省测绘地理信息主管部门" "进行审核" = .yes := by
  unfold applies_259d9aa9d1dc_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_259d9aa9d1dc_23 e
example : tests check_259d9aa9d1dc_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_259d9aa9d1dc_23 (fun _ => false) e = false := rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十九条（节选）　工会、共青团、妇联等团体负责对其成员和联系的群众进行思想政治教育和法制教育，做好对有轻微违法行为的职工、青少年的教育工作。
职责主体与前置条件
-/
def check_87004d71769d_29 : Rule :=
  ⟨"工会、共青团、妇联等团体", "对其成员和联系的群众进行思想政治教育和法制教育", .responsible⟩
def applies_87004d71769d_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_87004d71769d_29 e == .carriedOut
theorem rule_87004d71769d_29 (s : String → Bool) (e : Evidence) :
    applies_87004d71769d_29 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "工会、共青团、妇联等团体" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "对其成员和联系的群众进行思想政治教育和法制教育" = .yes ∧ e.conditions = .yes ∧ e.action "工会、共青团、妇联等团体" "对其成员和联系的群众进行思想政治教育和法制教育" = .yes := by
  unfold applies_87004d71769d_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_87004d71769d_29 e
example : tests check_87004d71769d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_87004d71769d_29 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
