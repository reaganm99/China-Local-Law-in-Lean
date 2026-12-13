import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第十四条（节选）　省人大常委会委托各选举单位组织省人大代表进行视察或者专题调查，省人大常委会和各选举单位要经常互通情况，总结经验，共同做好代表联系工作。
明示公职主体的承办范围
-/
def check_aab7dead4818_14 : Rule :=
  ⟨"省人大常委会", "委托各选举单位组织省人大代表进行视察或者专题调查，省人大常委会和各选举单位要经常互通情况，总结经验，共同做好代表联系工作", .responsible⟩
def applies_aab7dead4818_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_aab7dead4818_14 e == .carriedOut
theorem rule_aab7dead4818_14 (s : String → Bool) (e : Evidence) :
    applies_aab7dead4818_14 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "委托各选举单位组织省人大代表进行视察或者专题调查，省人大常委会和各选举单位要经常互通情况，总结经验，共同做好代表联系工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人大常委会" "委托各选举单位组织省人大代表进行视察或者专题调查，省人大常委会和各选举单位要经常互通情况，总结经验，共同做好代表联系工作" = .yes := by
  unfold applies_aab7dead4818_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_aab7dead4818_14 e
example : tests check_aab7dead4818_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_aab7dead4818_14 (fun _ => false) e = false := rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十九条（节选）　已建成的项目由环境保护行政主管部门会同有关部门提出关闭或者搬迁建议，经同级人民政府批准后实施。
指定单位办理及其前提
-/
def check_3bce4ed058a1_19 : Rule :=
  ⟨"环境保护行政主管部门", "会同有关部门提出关闭或者搬迁建议，经同级人民政府批准后实施", .responsible⟩
def applies_3bce4ed058a1_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "已建成的项目" && review check_3bce4ed058a1_19 e == .carriedOut
theorem rule_3bce4ed058a1_19 (s : String → Bool) (e : Evidence) :
    applies_3bce4ed058a1_19 s e = true ↔ s "已建成的项目" = true ∧
    e.sameCase = true ∧ e.identity "环境保护行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同有关部门提出关闭或者搬迁建议，经同级人民政府批准后实施" = .yes ∧ e.conditions = .yes ∧ e.action "环境保护行政主管部门" "会同有关部门提出关闭或者搬迁建议，经同级人民政府批准后实施" = .yes := by
  unfold applies_3bce4ed058a1_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3bce4ed058a1_19 e
example : tests check_3bce4ed058a1_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3bce4ed058a1_19 (fun _ => false) e = false := rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第六条（节选）　县级以上人民政府设立禁毒委员会，负责组织、协调、指导本行政区域内的禁毒工作，组织编制禁毒工作规划、督促禁毒委员会成员单位和下级人民政府完成年度禁毒工作任务、完成上级禁毒委员会和本级人民政府交办的其他禁毒工作。
明示公职主体的承办范围
-/
def check_dc3f6704bba5_6 : Rule :=
  ⟨"县级以上人民政府", "设立禁毒委员会，负责组织、协调、指导本行政区域内的禁毒工作，组织编制禁毒工作规划、督促禁毒委员会成员单位和下级人民政府完成年度禁毒工作任务、完成上级禁毒委员会和本级人民政府交办的其他禁毒工作", .responsible⟩
def applies_dc3f6704bba5_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_dc3f6704bba5_6 e == .carriedOut
theorem rule_dc3f6704bba5_6 (s : String → Bool) (e : Evidence) :
    applies_dc3f6704bba5_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立禁毒委员会，负责组织、协调、指导本行政区域内的禁毒工作，组织编制禁毒工作规划、督促禁毒委员会成员单位和下级人民政府完成年度禁毒工作任务、完成上级禁毒委员会和本级人民政府交办的其他禁毒工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府" "设立禁毒委员会，负责组织、协调、指导本行政区域内的禁毒工作，组织编制禁毒工作规划、督促禁毒委员会成员单位和下级人民政府完成年度禁毒工作任务、完成上级禁毒委员会和本级人民政府交办的其他禁毒工作" = .yes := by
  unfold applies_dc3f6704bba5_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_dc3f6704bba5_6 e
example : tests check_dc3f6704bba5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_dc3f6704bba5_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
