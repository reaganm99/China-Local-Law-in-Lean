import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十条（节选）　省人民政府口岸主管部门协同省人民政府外事主管部门、口岸查验机构等部门和单位加强口岸领域国际交流合作，严格遵守我国与毗邻国家相关边界条约协定，推动实施对等通关便利化措施，推进口岸对等开放、基础设施同步建设、通关制度创新、工作制度协同、应急处置协调等领域合作。
明示公职主体的承办范围
-/
def check_0d599cdc0152_30 : Rule :=
  ⟨"省人民政府口岸主管部门协同省人民政府外事主管部门、口岸查验机构等部门和单位", "加强口岸领域国际交流合作，严格遵守我国与毗邻国家相关边界条约协定，推动实施对等通关便利化措施，推进口岸对等开放、基础设施同步建设、通关制度创新、工作制度协同、应急处置协调等领域合作", .responsible⟩
def applies_0d599cdc0152_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_0d599cdc0152_30 e == .carriedOut
theorem rule_0d599cdc0152_30 (s : String → Bool) (e : Evidence) :
    applies_0d599cdc0152_30 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府口岸主管部门协同省人民政府外事主管部门、口岸查验机构等部门和单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "加强口岸领域国际交流合作，严格遵守我国与毗邻国家相关边界条约协定，推动实施对等通关便利化措施，推进口岸对等开放、基础设施同步建设、通关制度创新、工作制度协同、应急处置协调等领域合作" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府口岸主管部门协同省人民政府外事主管部门、口岸查验机构等部门和单位" "加强口岸领域国际交流合作，严格遵守我国与毗邻国家相关边界条约协定，推动实施对等通关便利化措施，推进口岸对等开放、基础设施同步建设、通关制度创新、工作制度协同、应急处置协调等领域合作" = .yes := by
  unfold applies_0d599cdc0152_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0d599cdc0152_30 e
example : tests check_0d599cdc0152_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0d599cdc0152_30 (fun _ => false) e = false := rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十三条（节选）　水源涵养林、水土保持林及其他防护林的具体范围，由县级以上人民政府划定。
指定单位办理及其前提
-/
def check_0ce113956418_13 : Rule :=
  ⟨"县级以上人民政府", "划定", .responsible⟩
def applies_0ce113956418_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "水源涵养林、水土保持林及其他防护林的具体范围" && review check_0ce113956418_13 e == .carriedOut
theorem rule_0ce113956418_13 (s : String → Bool) (e : Evidence) :
    applies_0ce113956418_13 s e = true ↔ s "水源涵养林、水土保持林及其他防护林的具体范围" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "划定" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府" "划定" = .yes := by
  unfold applies_0ce113956418_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0ce113956418_13 e
example : tests check_0ce113956418_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0ce113956418_13 (fun _ => false) e = false := rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十八条（节选）　防护林和特种用途林由各级林业行政主管部门或者其他主管部门组织营造和管理；
指定单位办理及其前提
-/
def check_7b28f62dd237_18 : Rule :=
  ⟨"各级林业行政主管部门或者其他主管部门", "组织营造和管理", .responsible⟩
def applies_7b28f62dd237_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "防护林和特种用途林" && review check_7b28f62dd237_18 e == .carriedOut
theorem rule_7b28f62dd237_18 (s : String → Bool) (e : Evidence) :
    applies_7b28f62dd237_18 s e = true ↔ s "防护林和特种用途林" = true ∧
    e.sameCase = true ∧ e.identity "各级林业行政主管部门或者其他主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织营造和管理" = .yes ∧ e.conditions = .yes ∧ e.action "各级林业行政主管部门或者其他主管部门" "组织营造和管理" = .yes := by
  unfold applies_7b28f62dd237_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7b28f62dd237_18 e
example : tests check_7b28f62dd237_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7b28f62dd237_18 (fun _ => false) e = false := rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第四十条（节选）　省人民政府组织和协调部队、公安、消防、地震、卫生健康、民政、住房城乡建设、通信、电力、交通、水利等单位，按照一队多用的原则，建立地震灾害紧急救援队伍，承担本省地震应急救援，或者根据国家命令参加国内、国际地震应急救援。
明示公职主体的承办范围
-/
def check_d4cbab675a47_40 : Rule :=
  ⟨"省人民政府", "组织和协调部队、公安、消防、地震、卫生健康、民政、住房城乡建设、通信、电力、交通、水利等单位，按照一队多用的原则，建立地震灾害紧急救援队伍，承担本省地震应急救援，或者根据国家命令参加国内、国际地震应急救援", .responsible⟩
def applies_d4cbab675a47_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d4cbab675a47_40 e == .carriedOut
theorem rule_d4cbab675a47_40 (s : String → Bool) (e : Evidence) :
    applies_d4cbab675a47_40 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织和协调部队、公安、消防、地震、卫生健康、民政、住房城乡建设、通信、电力、交通、水利等单位，按照一队多用的原则，建立地震灾害紧急救援队伍，承担本省地震应急救援，或者根据国家命令参加国内、国际地震应急救援" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "组织和协调部队、公安、消防、地震、卫生健康、民政、住房城乡建设、通信、电力、交通、水利等单位，按照一队多用的原则，建立地震灾害紧急救援队伍，承担本省地震应急救援，或者根据国家命令参加国内、国际地震应急救援" = .yes := by
  unfold applies_d4cbab675a47_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d4cbab675a47_40 e
example : tests check_d4cbab675a47_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d4cbab675a47_40 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
