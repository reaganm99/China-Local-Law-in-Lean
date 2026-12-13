import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十四条（节选）　职工董事、职工监事由职工（代表）大会选举产生，其候选人由企业工会负责在工会工作人员和职工中组织推选，具体人数由公司章程规定。
指定办理主体与事项
-/
def check_b25e711425e5_44 : Rule :=
  ⟨"企业工会", "负责在工会工作人员和职工中组织推选", .responsible⟩
def applies_b25e711425e5_44 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "职工董事、职工监事由职工（代表）大会选举产生，其候选人" && review check_b25e711425e5_44 e == .carriedOut
theorem rule_b25e711425e5_44 (s : String → Bool) (e : Evidence) :
    applies_b25e711425e5_44 s e = true ↔ s "职工董事、职工监事由职工（代表）大会选举产生，其候选人" = true ∧
    e.sameCase = true ∧ e.identity "企业工会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责在工会工作人员和职工中组织推选" = .yes ∧ e.conditions = .yes ∧ e.action "企业工会" "负责在工会工作人员和职工中组织推选" = .yes := by
  unfold applies_b25e711425e5_44
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b25e711425e5_44 e
example : tests check_b25e711425e5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b25e711425e5_44 (fun _ => false) e = false := rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十三条（节选）　落户各类园区的投资项目，免费共享由各园区管理机构统一组织的环境影响评价、安全评估、节能评估、地质灾害危险性评估、水土保持评估等事项的区域性评估（评价）成果。
指定办理主体与事项
-/
def check_589507efeda6_23 : Rule :=
  ⟨"各园区管理机构", "统一组织的环境影响评价、安全评估、节能评估、地质灾害危险性评估、水土保持评估等事项的区域性评估（评价）成果", .responsible⟩
def applies_589507efeda6_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "落户各类园区的投资项目，免费共享" && review check_589507efeda6_23 e == .carriedOut
theorem rule_589507efeda6_23 (s : String → Bool) (e : Evidence) :
    applies_589507efeda6_23 s e = true ↔ s "落户各类园区的投资项目，免费共享" = true ∧
    e.sameCase = true ∧ e.identity "各园区管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一组织的环境影响评价、安全评估、节能评估、地质灾害危险性评估、水土保持评估等事项的区域性评估（评价）成果" = .yes ∧ e.conditions = .yes ∧ e.action "各园区管理机构" "统一组织的环境影响评价、安全评估、节能评估、地质灾害危险性评估、水土保持评估等事项的区域性评估（评价）成果" = .yes := by
  unfold applies_589507efeda6_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_589507efeda6_23 e
example : tests check_589507efeda6_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_589507efeda6_23 (fun _ => false) e = false := rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第六条（节选）　各级综治委的职责是协调、指导、检查和督促本行政区域内的社会治安综合治理工作，其办事机构负责本行政区域内的社会治安综合治理日常事务。
职责主体与前置条件
-/
def check_64d571494e35_6 : Rule :=
  ⟨"其办事机构", "本行政区域内的社会治安综合治理日常事务", .responsible⟩
def applies_64d571494e35_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各级综治委的职责是协调、指导、检查和督促本行政区域内的社会治安综合治理工作" && review check_64d571494e35_6 e == .carriedOut
theorem rule_64d571494e35_6 (s : String → Bool) (e : Evidence) :
    applies_64d571494e35_6 s e = true ↔ s "各级综治委的职责是协调、指导、检查和督促本行政区域内的社会治安综合治理工作" = true ∧
    e.sameCase = true ∧ e.identity "其办事机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的社会治安综合治理日常事务" = .yes ∧ e.conditions = .yes ∧ e.action "其办事机构" "本行政区域内的社会治安综合治理日常事务" = .yes := by
  unfold applies_64d571494e35_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_64d571494e35_6 e
example : tests check_64d571494e35_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_64d571494e35_6 (fun _ => false) e = false := rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十三条（节选）　补助、抚恤的范围和标准由自治区人民政府规定。
指定办理主体与事项
-/
def check_6bd0c9510954_43 : Rule :=
  ⟨"自治区人民政府", "规定", .responsible⟩
def applies_6bd0c9510954_43 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "补助、抚恤的范围和标准" && review check_6bd0c9510954_43 e == .carriedOut
theorem rule_6bd0c9510954_43 (s : String → Bool) (e : Evidence) :
    applies_6bd0c9510954_43 s e = true ↔ s "补助、抚恤的范围和标准" = true ∧
    e.sameCase = true ∧ e.identity "自治区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "自治区人民政府" "规定" = .yes := by
  unfold applies_6bd0c9510954_43
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6bd0c9510954_43 e
example : tests check_6bd0c9510954_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6bd0c9510954_43 (fun _ => false) e = false := rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第五条（节选）　县级以上自然资源主管部门负责本行政区域内钟乳石资源的保护监督工作，市场监督管理、文化和旅游、公安、交通运输、海关、水利、住房和城乡建设、生态环境等有关主管部门按照各自的职责协助自然资源主管部门做好钟乳石资源的保护、监督工作。
职责主体与前置条件
-/
def check_411729dea105_5 : Rule :=
  ⟨"县级以上自然资源主管部门", "本行政区域内钟乳石资源的保护监督工作", .responsible⟩
def applies_411729dea105_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_411729dea105_5 e == .carriedOut
theorem rule_411729dea105_5 (s : String → Bool) (e : Evidence) :
    applies_411729dea105_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上自然资源主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内钟乳石资源的保护监督工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上自然资源主管部门" "本行政区域内钟乳石资源的保护监督工作" = .yes := by
  unfold applies_411729dea105_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_411729dea105_5 e
example : tests check_411729dea105_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_411729dea105_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
