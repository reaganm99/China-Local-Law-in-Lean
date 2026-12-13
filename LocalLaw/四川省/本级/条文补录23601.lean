import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第四条（节选）　县级以上地方人民政府负责组织编制或者修订消防专项规划，审查批准公共消防设施建设政府投资年度计划，保障公共消防设施建设的投入，按照国土空间规划、消防专项规划和国家有关标准及规定，统筹协调公共消防设施的建设。
明示公职主体的承办范围
-/
def check_bb0f49ef4a59_4 : Rule :=
  ⟨"县级以上地方人民政府", "负责组织编制或者修订消防专项规划，审查批准公共消防设施建设政府投资年度计划，保障公共消防设施建设的投入，按照国土空间规划、消防专项规划和国家有关标准及规定，统筹协调公共消防设施的建设", .responsible⟩
def applies_bb0f49ef4a59_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bb0f49ef4a59_4 e == .carriedOut
theorem rule_bb0f49ef4a59_4 (s : String → Bool) (e : Evidence) :
    applies_bb0f49ef4a59_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上地方人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责组织编制或者修订消防专项规划，审查批准公共消防设施建设政府投资年度计划，保障公共消防设施建设的投入，按照国土空间规划、消防专项规划和国家有关标准及规定，统筹协调公共消防设施的建设" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上地方人民政府" "负责组织编制或者修订消防专项规划，审查批准公共消防设施建设政府投资年度计划，保障公共消防设施建设的投入，按照国土空间规划、消防专项规划和国家有关标准及规定，统筹协调公共消防设施的建设" = .yes := by
  unfold applies_bb0f49ef4a59_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bb0f49ef4a59_4 e
example : tests check_bb0f49ef4a59_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bb0f49ef4a59_4 (fun _ => false) e = false := rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五条（节选）　地方各级人民政府及其有关部门的主要负责人分别对本行政区域、本行业安全生产工作负全面领导责任；
明示公职主体的承办范围
-/
def check_57de30009e03_5 : Rule :=
  ⟨"地方各级人民政府及其有关部门的主要负责人", "分别对本行政区域、本行业安全生产工作负全面领导责任", .responsible⟩
def applies_57de30009e03_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_57de30009e03_5 e == .carriedOut
theorem rule_57de30009e03_5 (s : String → Bool) (e : Evidence) :
    applies_57de30009e03_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "地方各级人民政府及其有关部门的主要负责人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "分别对本行政区域、本行业安全生产工作负全面领导责任" = .yes ∧ e.conditions = .yes ∧ e.action "地方各级人民政府及其有关部门的主要负责人" "分别对本行政区域、本行业安全生产工作负全面领导责任" = .yes := by
  unfold applies_57de30009e03_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_57de30009e03_5 e
example : tests check_57de30009e03_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_57de30009e03_5 (fun _ => false) e = false := rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十九条（节选）　职工代表大会选举主席团，主持职工代表大会会议，领导大会期间的各项活动。
列明单位的具体履职事项
-/
def check_74559b725473_19 : Rule :=
  ⟨"职工代表大会", "选举主席团，主持职工代表大会会议，领导大会期间的各项活动", .responsible⟩
def applies_74559b725473_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_74559b725473_19 e == .carriedOut
theorem rule_74559b725473_19 (s : String → Bool) (e : Evidence) :
    applies_74559b725473_19 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "职工代表大会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "选举主席团，主持职工代表大会会议，领导大会期间的各项活动" = .yes ∧ e.conditions = .yes ∧ e.action "职工代表大会" "选举主席团，主持职工代表大会会议，领导大会期间的各项活动" = .yes := by
  unfold applies_74559b725473_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_74559b725473_19 e
example : tests check_74559b725473_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_74559b725473_19 (fun _ => false) e = false := rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第六十九条（节选）　高速公路交通执法机构依法实施高速公路封闭区内的道路运输行政处罚。
列明单位的具体履职事项
-/
def check_64d4165d6897_69 : Rule :=
  ⟨"高速公路交通执法机构", "依法实施高速公路封闭区内的道路运输行政处罚", .responsible⟩
def applies_64d4165d6897_69 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_64d4165d6897_69 e == .carriedOut
theorem rule_64d4165d6897_69 (s : String → Bool) (e : Evidence) :
    applies_64d4165d6897_69 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "高速公路交通执法机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法实施高速公路封闭区内的道路运输行政处罚" = .yes ∧ e.conditions = .yes ∧ e.action "高速公路交通执法机构" "依法实施高速公路封闭区内的道路运输行政处罚" = .yes := by
  unfold applies_64d4165d6897_69
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_64d4165d6897_69 e
example : tests check_64d4165d6897_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_64d4165d6897_69 (fun _ => false) e = false := rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十四条（节选）　（二）相关设施建设在后的，由设施管理部门或者设施经营单位负责设置、管理和维护；
指定单位办理及其前提
-/
def check_48c372b2187b_14 : Rule :=
  ⟨"设施管理部门或者设施经营单位", "负责设置、管理和维护", .responsible⟩
def applies_48c372b2187b_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）相关设施建设在后的" && review check_48c372b2187b_14 e == .carriedOut
theorem rule_48c372b2187b_14 (s : String → Bool) (e : Evidence) :
    applies_48c372b2187b_14 s e = true ↔ s "（二）相关设施建设在后的" = true ∧
    e.sameCase = true ∧ e.identity "设施管理部门或者设施经营单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责设置、管理和维护" = .yes ∧ e.conditions = .yes ∧ e.action "设施管理部门或者设施经营单位" "负责设置、管理和维护" = .yes := by
  unfold applies_48c372b2187b_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_48c372b2187b_14 e
example : tests check_48c372b2187b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_48c372b2187b_14 (fun _ => false) e = false := rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第六条（节选）　在长江防护林体系规划、建设、保护、管理工作中做出优异成绩的单位和个人，由人民政府给予表彰奖励。
指定单位办理及其前提
-/
def check_e5ac3e7d973e_6 : Rule :=
  ⟨"人民政府", "给予表彰奖励", .responsible⟩
def applies_e5ac3e7d973e_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "在长江防护林体系规划、建设、保护、管理工作中做出优异成绩的单位和个人" && review check_e5ac3e7d973e_6 e == .carriedOut
theorem rule_e5ac3e7d973e_6 (s : String → Bool) (e : Evidence) :
    applies_e5ac3e7d973e_6 s e = true ↔ s "在长江防护林体系规划、建设、保护、管理工作中做出优异成绩的单位和个人" = true ∧
    e.sameCase = true ∧ e.identity "人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "给予表彰奖励" = .yes ∧ e.conditions = .yes ∧ e.action "人民政府" "给予表彰奖励" = .yes := by
  unfold applies_e5ac3e7d973e_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e5ac3e7d973e_6 e
example : tests check_e5ac3e7d973e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e5ac3e7d973e_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
