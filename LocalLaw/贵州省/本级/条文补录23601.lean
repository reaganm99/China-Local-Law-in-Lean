import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第五条（节选）　县以上供销合作社联合社负责对本行政区域内的成员社进行指导、协调、监督、服务和对其社员进行教育培训。
列明单位的具体履职事项
-/
def check_8cb4a4378733_5 : Rule :=
  ⟨"县以上供销合作社联合社", "负责对本行政区域内的成员社进行指导、协调、监督、服务和对其社员进行教育培训", .responsible⟩
def applies_8cb4a4378733_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8cb4a4378733_5 e == .carriedOut
theorem rule_8cb4a4378733_5 (s : String → Bool) (e : Evidence) :
    applies_8cb4a4378733_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县以上供销合作社联合社" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责对本行政区域内的成员社进行指导、协调、监督、服务和对其社员进行教育培训" = .yes ∧ e.conditions = .yes ∧ e.action "县以上供销合作社联合社" "负责对本行政区域内的成员社进行指导、协调、监督、服务和对其社员进行教育培训" = .yes := by
  unfold applies_8cb4a4378733_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8cb4a4378733_5 e
example : tests check_8cb4a4378733_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8cb4a4378733_5 (fun _ => false) e = false := rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十三条（节选）　省人民政府有关部门安排基础设施、扶贫开发、工业和信息化建设、农村危房改造、交通运输、农田水利、文化建设、体育事业、医疗卫生以及产业扶持、教育发展、社会保障、旅游发展、公益事业等项目资金，向民族地区倾斜。
明示公职主体的承办范围
-/
def check_35fdb7b54d77_13 : Rule :=
  ⟨"省人民政府有关部门", "安排基础设施、扶贫开发、工业和信息化建设、农村危房改造、交通运输、农田水利、文化建设、体育事业、医疗卫生以及产业扶持、教育发展、社会保障、旅游发展、公益事业等项目资金，向民族地区倾斜", .responsible⟩
def applies_35fdb7b54d77_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_35fdb7b54d77_13 e == .carriedOut
theorem rule_35fdb7b54d77_13 (s : String → Bool) (e : Evidence) :
    applies_35fdb7b54d77_13 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府有关部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "安排基础设施、扶贫开发、工业和信息化建设、农村危房改造、交通运输、农田水利、文化建设、体育事业、医疗卫生以及产业扶持、教育发展、社会保障、旅游发展、公益事业等项目资金，向民族地区倾斜" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府有关部门" "安排基础设施、扶贫开发、工业和信息化建设、农村危房改造、交通运输、农田水利、文化建设、体育事业、医疗卫生以及产业扶持、教育发展、社会保障、旅游发展、公益事业等项目资金，向民族地区倾斜" = .yes := by
  unfold applies_35fdb7b54d77_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_35fdb7b54d77_13 e
example : tests check_35fdb7b54d77_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_35fdb7b54d77_13 (fun _ => false) e = false := rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十五条（节选）　大树原生长环境已不适宜大树继续生长，可能导致大树死亡的，或者大树的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除危险的，由县级人民政府古树名木大树主管部门组织专家制定移植方案后，按照移植方案进行移植。
指定单位办理及其前提
-/
def check_e79eae5b1b8a_35 : Rule :=
  ⟨"县级人民政府古树名木大树主管部门", "组织专家制定移植方案后，按照移植方案进行移植", .responsible⟩
def applies_e79eae5b1b8a_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "大树原生长环境已不适宜大树继续生长，可能导致大树死亡的，或者大树的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除危险的" && review check_e79eae5b1b8a_35 e == .carriedOut
theorem rule_e79eae5b1b8a_35 (s : String → Bool) (e : Evidence) :
    applies_e79eae5b1b8a_35 s e = true ↔ s "大树原生长环境已不适宜大树继续生长，可能导致大树死亡的，或者大树的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除危险的" = true ∧
    e.sameCase = true ∧ e.identity "县级人民政府古树名木大树主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织专家制定移植方案后，按照移植方案进行移植" = .yes ∧ e.conditions = .yes ∧ e.action "县级人民政府古树名木大树主管部门" "组织专家制定移植方案后，按照移植方案进行移植" = .yes := by
  unfold applies_e79eae5b1b8a_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e79eae5b1b8a_35 e
example : tests check_e79eae5b1b8a_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e79eae5b1b8a_35 (fun _ => false) e = false := rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第七条（节选）　县级以上政务服务机构组织和推进本行业本系统的政务服务工作。
列明单位的具体履职事项
-/
def check_8c04426c8c57_7 : Rule :=
  ⟨"县级以上政务服务机构", "组织和推进本行业本系统的政务服务工作", .responsible⟩
def applies_8c04426c8c57_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8c04426c8c57_7 e == .carriedOut
theorem rule_8c04426c8c57_7 (s : String → Bool) (e : Evidence) :
    applies_8c04426c8c57_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上政务服务机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织和推进本行业本系统的政务服务工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上政务服务机构" "组织和推进本行业本系统的政务服务工作" = .yes := by
  unfold applies_8c04426c8c57_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8c04426c8c57_7 e
example : tests check_8c04426c8c57_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8c04426c8c57_7 (fun _ => false) e = false := rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十条（节选）　县级以上人民政府医保部门会同相关部门，对参保的精神障碍患者相关诊疗费用按照规定落实基本医疗保障，持续完善医保信息系统，实行基本医疗保险、补充医疗保险、医疗救助等一站式结算，切实减轻精神障碍患者医疗费用负担。
明示公职主体的承办范围
-/
def check_5022c4c628c6_40 : Rule :=
  ⟨"县级以上人民政府医保部门", "会同相关部门，对参保的精神障碍患者相关诊疗费用按照规定落实基本医疗保障，持续完善医保信息系统，实行基本医疗保险、补充医疗保险、医疗救助等一站式结算，切实减轻精神障碍患者医疗费用负担", .responsible⟩
def applies_5022c4c628c6_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_5022c4c628c6_40 e == .carriedOut
theorem rule_5022c4c628c6_40 (s : String → Bool) (e : Evidence) :
    applies_5022c4c628c6_40 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府医保部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同相关部门，对参保的精神障碍患者相关诊疗费用按照规定落实基本医疗保障，持续完善医保信息系统，实行基本医疗保险、补充医疗保险、医疗救助等一站式结算，切实减轻精神障碍患者医疗费用负担" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府医保部门" "会同相关部门，对参保的精神障碍患者相关诊疗费用按照规定落实基本医疗保障，持续完善医保信息系统，实行基本医疗保险、补充医疗保险、医疗救助等一站式结算，切实减轻精神障碍患者医疗费用负担" = .yes := by
  unfold applies_5022c4c628c6_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5022c4c628c6_40 e
example : tests check_5022c4c628c6_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5022c4c628c6_40 (fun _ => false) e = false := rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十三条（节选）　国家尚未制定建筑节能标准的，省住房和城乡建设部门会同省标准化主管部门根据全省建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范。
明示公职主体的承办范围
-/
def check_ff441e9bcb99_23 : Rule :=
  ⟨"省住房和城乡建设部门", "会同省标准化主管部门根据全省建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范", .responsible⟩
def applies_ff441e9bcb99_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "国家尚未制定建筑节能标准的" && review check_ff441e9bcb99_23 e == .carriedOut
theorem rule_ff441e9bcb99_23 (s : String → Bool) (e : Evidence) :
    applies_ff441e9bcb99_23 s e = true ↔ s "国家尚未制定建筑节能标准的" = true ∧
    e.sameCase = true ∧ e.identity "省住房和城乡建设部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同省标准化主管部门根据全省建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范" = .yes ∧ e.conditions = .yes ∧ e.action "省住房和城乡建设部门" "会同省标准化主管部门根据全省建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范" = .yes := by
  unfold applies_ff441e9bcb99_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ff441e9bcb99_23 e
example : tests check_ff441e9bcb99_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ff441e9bcb99_23 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
