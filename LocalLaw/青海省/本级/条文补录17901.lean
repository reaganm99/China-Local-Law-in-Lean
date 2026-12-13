import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第五条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，密切联系人民群众，倾听人民的意见和建议，接受人民监督。
制度和政策行动的记录与成效分核
-/
def check_07c7abefa00e_5 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，密切联系人民群众，倾听人民的意见和建议，接受人民监督"⟩
theorem rule_07c7abefa00e_5 (e : Evidence) (f : String → Fact) :
    ((review check_07c7abefa00e_5 e).1 = .recorded ↔
      check_07c7abefa00e_5.verbs ≠ [] ∧ e.scope check_07c7abefa00e_5.context = .yes ∧
      e.sameSubject check_07c7abefa00e_5.subject = .yes ∧
      ∀ v ∈ check_07c7abefa00e_5.verbs, e.measure v check_07c7abefa00e_5.subject = .yes) ∧
    review check_07c7abefa00e_5 {e with outcome := f} = ((review check_07c7abefa00e_5 e).1, f check_07c7abefa00e_5.subject) :=
  ⟨recorded_iff check_07c7abefa00e_5 e, outcome_independent check_07c7abefa00e_5 e f⟩
example : tests check_07c7abefa00e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十九条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_e2000a668a9f_19 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_e2000a668a9f_19 (e : Evidence) (f : String → Fact) :
    ((review check_e2000a668a9f_19 e).1 = .recorded ↔
      check_e2000a668a9f_19.verbs ≠ [] ∧ e.scope check_e2000a668a9f_19.context = .yes ∧
      e.sameSubject check_e2000a668a9f_19.subject = .yes ∧
      ∀ v ∈ check_e2000a668a9f_19.verbs, e.measure v check_e2000a668a9f_19.subject = .yes) ∧
    review check_e2000a668a9f_19 {e with outcome := f} = ((review check_e2000a668a9f_19 e).1, f check_e2000a668a9f_19.subject) :=
  ⟨recorded_iff check_e2000a668a9f_19 e, outcome_independent check_e2000a668a9f_19 e f⟩
example : tests check_e2000a668a9f_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十四条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_b84ce2eb02a2_24 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_b84ce2eb02a2_24 (e : Evidence) (f : String → Fact) :
    ((review check_b84ce2eb02a2_24 e).1 = .recorded ↔
      check_b84ce2eb02a2_24.verbs ≠ [] ∧ e.scope check_b84ce2eb02a2_24.context = .yes ∧
      e.sameSubject check_b84ce2eb02a2_24.subject = .yes ∧
      ∀ v ∈ check_b84ce2eb02a2_24.verbs, e.measure v check_b84ce2eb02a2_24.subject = .yes) ∧
    review check_b84ce2eb02a2_24 {e with outcome := f} = ((review check_b84ce2eb02a2_24 e).1, f check_b84ce2eb02a2_24.subject) :=
  ⟨recorded_iff check_b84ce2eb02a2_24 e, outcome_independent check_b84ce2eb02a2_24 e f⟩
example : tests check_b84ce2eb02a2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第五条（节选）　行政事业性国有资产监督管理，突出维护国有资产的安全和完整，优化国有资产配置，提高国有资产使用效益，保障行政事业单位有效运转和高效履职。
制度和政策行动的记录与成效分核
-/
def check_cf03917619ca_5 : Rule :=
  ⟨"行政事业性国有资产监督管理，突出维护国有资产的安全和完整，", ["优化"], "国有资产配置，提高国有资产使用效益，保障行政事业单位有效运转和高效履职"⟩
theorem rule_cf03917619ca_5 (e : Evidence) (f : String → Fact) :
    ((review check_cf03917619ca_5 e).1 = .recorded ↔
      check_cf03917619ca_5.verbs ≠ [] ∧ e.scope check_cf03917619ca_5.context = .yes ∧
      e.sameSubject check_cf03917619ca_5.subject = .yes ∧
      ∀ v ∈ check_cf03917619ca_5.verbs, e.measure v check_cf03917619ca_5.subject = .yes) ∧
    review check_cf03917619ca_5 {e with outcome := f} = ((review check_cf03917619ca_5 e).1, f check_cf03917619ca_5.subject) :=
  ⟨recorded_iff check_cf03917619ca_5 e, outcome_independent check_cf03917619ca_5 e f⟩
example : tests check_cf03917619ca_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障主管部门，会同工会、企业代表组织，建立健全协调劳动关系三方机制以及企业工资集体协商工作考核机制，共同研究处理工资集体协商中的重大问题。
制度和政策行动的记录与成效分核
-/
def check_2e4dd505878b_6 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障主管部门，会同工会、企业代表组织，", ["建立健全"], "协调劳动关系三方机制以及企业工资集体协商工作考核机制，共同研究处理工资集体协商中的重大问题"⟩
theorem rule_2e4dd505878b_6 (e : Evidence) (f : String → Fact) :
    ((review check_2e4dd505878b_6 e).1 = .recorded ↔
      check_2e4dd505878b_6.verbs ≠ [] ∧ e.scope check_2e4dd505878b_6.context = .yes ∧
      e.sameSubject check_2e4dd505878b_6.subject = .yes ∧
      ∀ v ∈ check_2e4dd505878b_6.verbs, e.measure v check_2e4dd505878b_6.subject = .yes) ∧
    review check_2e4dd505878b_6 {e with outcome := f} = ((review check_2e4dd505878b_6 e).1, f check_2e4dd505878b_6.subject) :=
  ⟨recorded_iff check_2e4dd505878b_6 e, outcome_independent check_2e4dd505878b_6 e f⟩
example : tests check_2e4dd505878b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十一条（节选）　依法享有政治权利并与本企业建立劳动关系的职工，有选举和被选举为职工代表的权利。
制度和政策行动的记录与成效分核
-/
def check_33061315807e_21 : Rule :=
  ⟨"依法享有政治权利并与本企业", ["建立"], "劳动关系的职工，有选举和被选举为职工代表的权利"⟩
theorem rule_33061315807e_21 (e : Evidence) (f : String → Fact) :
    ((review check_33061315807e_21 e).1 = .recorded ↔
      check_33061315807e_21.verbs ≠ [] ∧ e.scope check_33061315807e_21.context = .yes ∧
      e.sameSubject check_33061315807e_21.subject = .yes ∧
      ∀ v ∈ check_33061315807e_21.verbs, e.measure v check_33061315807e_21.subject = .yes) ∧
    review check_33061315807e_21 {e with outcome := f} = ((review check_33061315807e_21 e).1, f check_33061315807e_21.subject) :=
  ⟨recorded_iff check_33061315807e_21 e, outcome_independent check_33061315807e_21 e f⟩
example : tests check_33061315807e_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第二十七条（节选）　与市场主体生产经营密切相关的审批服务事项，逐步提高网上办理比例，实行一网通办；
制度和政策行动的记录与成效分核
-/
def check_b0874dab98fa_27 : Rule :=
  ⟨"与市场主体生产经营密切相关的审批服务事项，逐步提高网上办理比例，", ["实行"], "一网通办"⟩
theorem rule_b0874dab98fa_27 (e : Evidence) (f : String → Fact) :
    ((review check_b0874dab98fa_27 e).1 = .recorded ↔
      check_b0874dab98fa_27.verbs ≠ [] ∧ e.scope check_b0874dab98fa_27.context = .yes ∧
      e.sameSubject check_b0874dab98fa_27.subject = .yes ∧
      ∀ v ∈ check_b0874dab98fa_27.verbs, e.measure v check_b0874dab98fa_27.subject = .yes) ∧
    review check_b0874dab98fa_27 {e with outcome := f} = ((review check_b0874dab98fa_27 e).1, f check_b0874dab98fa_27.subject) :=
  ⟨recorded_iff check_b0874dab98fa_27 e, outcome_independent check_b0874dab98fa_27 e f⟩
example : tests check_b0874dab98fa_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第三十八条（节选）　实施政务服务“好差评”制度，健全评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用。
制度和政策行动的记录与成效分核
-/
def check_b0874dab98fa_38 : Rule :=
  ⟨"实施政务服务“好差评”制度，", ["健全"], "评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用"⟩
theorem rule_b0874dab98fa_38 (e : Evidence) (f : String → Fact) :
    ((review check_b0874dab98fa_38 e).1 = .recorded ↔
      check_b0874dab98fa_38.verbs ≠ [] ∧ e.scope check_b0874dab98fa_38.context = .yes ∧
      e.sameSubject check_b0874dab98fa_38.subject = .yes ∧
      ∀ v ∈ check_b0874dab98fa_38.verbs, e.measure v check_b0874dab98fa_38.subject = .yes) ∧
    review check_b0874dab98fa_38 {e with outcome := f} = ((review check_b0874dab98fa_38 e).1, f check_b0874dab98fa_38.subject) :=
  ⟨recorded_iff check_b0874dab98fa_38 e, outcome_independent check_b0874dab98fa_38 e f⟩
example : tests check_b0874dab98fa_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十七条（节选）　城镇实行按日、按周或者按月接种；
制度和政策行动的记录与成效分核
-/
def check_b889432c816e_17 : Rule :=
  ⟨"城镇", ["实行"], "按日、按周或者按月接种"⟩
theorem rule_b889432c816e_17 (e : Evidence) (f : String → Fact) :
    ((review check_b889432c816e_17 e).1 = .recorded ↔
      check_b889432c816e_17.verbs ≠ [] ∧ e.scope check_b889432c816e_17.context = .yes ∧
      e.sameSubject check_b889432c816e_17.subject = .yes ∧
      ∀ v ∈ check_b889432c816e_17.verbs, e.measure v check_b889432c816e_17.subject = .yes) ∧
    review check_b889432c816e_17 {e with outcome := f} = ((review check_b889432c816e_17 e).1, f check_b889432c816e_17.subject) :=
  ⟨recorded_iff check_b889432c816e_17 e, outcome_independent check_b889432c816e_17 e f⟩
example : tests check_b889432c816e_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四条（节选）　宗教工作坚持中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教的中国化方向，积极引导宗教与社会主义社会相适应。
制度和政策行动的记录与成效分核
-/
def check_f3c20823b84a_4 : Rule :=
  ⟨"宗教工作", ["坚持"], "中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教的中国化方向，积极引导宗教与社会主义社会相适应"⟩
theorem rule_f3c20823b84a_4 (e : Evidence) (f : String → Fact) :
    ((review check_f3c20823b84a_4 e).1 = .recorded ↔
      check_f3c20823b84a_4.verbs ≠ [] ∧ e.scope check_f3c20823b84a_4.context = .yes ∧
      e.sameSubject check_f3c20823b84a_4.subject = .yes ∧
      ∀ v ∈ check_f3c20823b84a_4.verbs, e.measure v check_f3c20823b84a_4.subject = .yes) ∧
    review check_f3c20823b84a_4 {e with outcome := f} = ((review check_f3c20823b84a_4 e).1, f check_f3c20823b84a_4.subject) :=
  ⟨recorded_iff check_f3c20823b84a_4 e, outcome_independent check_f3c20823b84a_4 e f⟩
example : tests check_f3c20823b84a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十五条（节选）　乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，开展调研等活动；
制度和政策行动的记录与成效分核
-/
def check_934efe060df5_35 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，", ["开展"], "调研等活动"⟩
theorem rule_934efe060df5_35 (e : Evidence) (f : String → Fact) :
    ((review check_934efe060df5_35 e).1 = .recorded ↔
      check_934efe060df5_35.verbs ≠ [] ∧ e.scope check_934efe060df5_35.context = .yes ∧
      e.sameSubject check_934efe060df5_35.subject = .yes ∧
      ∀ v ∈ check_934efe060df5_35.verbs, e.measure v check_934efe060df5_35.subject = .yes) ∧
    review check_934efe060df5_35 {e with outcome := f} = ((review check_934efe060df5_35 e).1, f check_934efe060df5_35.subject) :=
  ⟨recorded_iff check_934efe060df5_35 e, outcome_independent check_934efe060df5_35 e f⟩
example : tests check_934efe060df5_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十二条（节选）　根据谁开发、谁受益的原则，各级人民政府应在政策、奖金、技术、物资等方面，鼓励支持全民、集体所有制单位和个人充分利用宜渔水域和非农荒地、河滩、沼泽、盐碱地、洼地、地热水、工厂余热水资源发展养殖渔业。
制度和政策行动的记录与成效分核
-/
def check_a0f29f0a6fec_12 : Rule :=
  ⟨"根据谁开发、谁受益的原则，各级人民政府应在政策、奖金、技术、物资等方面，", ["鼓励"], "支持全民、集体所有制单位和个人充分利用宜渔水域和非农荒地、河滩、沼泽、盐碱地、洼地、地热水、工厂余热水资源发展养殖渔业"⟩
theorem rule_a0f29f0a6fec_12 (e : Evidence) (f : String → Fact) :
    ((review check_a0f29f0a6fec_12 e).1 = .recorded ↔
      check_a0f29f0a6fec_12.verbs ≠ [] ∧ e.scope check_a0f29f0a6fec_12.context = .yes ∧
      e.sameSubject check_a0f29f0a6fec_12.subject = .yes ∧
      ∀ v ∈ check_a0f29f0a6fec_12.verbs, e.measure v check_a0f29f0a6fec_12.subject = .yes) ∧
    review check_a0f29f0a6fec_12 {e with outcome := f} = ((review check_a0f29f0a6fec_12 e).1, f check_a0f29f0a6fec_12.subject) :=
  ⟨recorded_iff check_a0f29f0a6fec_12 e, outcome_independent check_a0f29f0a6fec_12 e f⟩
example : tests check_a0f29f0a6fec_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第三条（节选）　节约能源（以下简称节能）坚持政府引导、企业为主、技术进步、政策激励、依法管理和全社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_c7cf16e358ea_3 : Rule :=
  ⟨"节约能源（以下简称节能）", ["坚持"], "政府引导、企业为主、技术进步、政策激励、依法管理和全社会参与的原则"⟩
theorem rule_c7cf16e358ea_3 (e : Evidence) (f : String → Fact) :
    ((review check_c7cf16e358ea_3 e).1 = .recorded ↔
      check_c7cf16e358ea_3.verbs ≠ [] ∧ e.scope check_c7cf16e358ea_3.context = .yes ∧
      e.sameSubject check_c7cf16e358ea_3.subject = .yes ∧
      ∀ v ∈ check_c7cf16e358ea_3.verbs, e.measure v check_c7cf16e358ea_3.subject = .yes) ∧
    review check_c7cf16e358ea_3 {e with outcome := f} = ((review check_c7cf16e358ea_3 e).1, f check_c7cf16e358ea_3.subject) :=
  ⟨recorded_iff check_c7cf16e358ea_3 e, outcome_independent check_c7cf16e358ea_3 e f⟩
example : tests check_c7cf16e358ea_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十条（节选）　在野生动物的主要生存、繁衍地区，建立自然保护区，采取生物和工程技术等措施，维护和改善野生动物生存环境，保护和发展野生动物资源。
制度和政策行动的记录与成效分核
-/
def check_af9bf155eacf_10 : Rule :=
  ⟨"在野生动物的主要生存、繁衍地区，", ["建立"], "自然保护区，采取生物和工程技术等措施，维护和改善野生动物生存环境，保护和发展野生动物资源"⟩
theorem rule_af9bf155eacf_10 (e : Evidence) (f : String → Fact) :
    ((review check_af9bf155eacf_10 e).1 = .recorded ↔
      check_af9bf155eacf_10.verbs ≠ [] ∧ e.scope check_af9bf155eacf_10.context = .yes ∧
      e.sameSubject check_af9bf155eacf_10.subject = .yes ∧
      ∀ v ∈ check_af9bf155eacf_10.verbs, e.measure v check_af9bf155eacf_10.subject = .yes) ∧
    review check_af9bf155eacf_10 {e with outcome := f} = ((review check_af9bf155eacf_10 e).1, f check_af9bf155eacf_10.subject) :=
  ⟨recorded_iff check_af9bf155eacf_10 e, outcome_independent check_af9bf155eacf_10 e f⟩
example : tests check_af9bf155eacf_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第五条（节选）　家庭教育工作实行党委领导、政府主导、部门协作、家庭尽责、学校指导、社会参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_640598eb8fb8_5 : Rule :=
  ⟨"家庭教育工作", ["实行"], "党委领导、政府主导、部门协作、家庭尽责、学校指导、社会参与的工作机制"⟩
theorem rule_640598eb8fb8_5 (e : Evidence) (f : String → Fact) :
    ((review check_640598eb8fb8_5 e).1 = .recorded ↔
      check_640598eb8fb8_5.verbs ≠ [] ∧ e.scope check_640598eb8fb8_5.context = .yes ∧
      e.sameSubject check_640598eb8fb8_5.subject = .yes ∧
      ∀ v ∈ check_640598eb8fb8_5.verbs, e.measure v check_640598eb8fb8_5.subject = .yes) ∧
    review check_640598eb8fb8_5 {e with outcome := f} = ((review check_640598eb8fb8_5 e).1, f check_640598eb8fb8_5.subject) :=
  ⟨recorded_iff check_640598eb8fb8_5 e, outcome_independent check_640598eb8fb8_5 e f⟩
example : tests check_640598eb8fb8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第二十三条（节选）　在商场、超市、集贸市场、药店、书店等场所，推广使用环保布袋、纸袋等非塑料制品和可降解购物袋。
制度和政策行动的记录与成效分核
-/
def check_a8790f13aa39_23 : Rule :=
  ⟨"在商场、超市、集贸市场、药店、书店等场所，", ["推广"], "使用环保布袋、纸袋等非塑料制品和可降解购物袋"⟩
theorem rule_a8790f13aa39_23 (e : Evidence) (f : String → Fact) :
    ((review check_a8790f13aa39_23 e).1 = .recorded ↔
      check_a8790f13aa39_23.verbs ≠ [] ∧ e.scope check_a8790f13aa39_23.context = .yes ∧
      e.sameSubject check_a8790f13aa39_23.subject = .yes ∧
      ∀ v ∈ check_a8790f13aa39_23.verbs, e.measure v check_a8790f13aa39_23.subject = .yes) ∧
    review check_a8790f13aa39_23 {e with outcome := f} = ((review check_a8790f13aa39_23 e).1, f check_a8790f13aa39_23.subject) :=
  ⟨recorded_iff check_a8790f13aa39_23 e, outcome_independent check_a8790f13aa39_23 e f⟩
example : tests check_a8790f13aa39_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十八条（节选）　文化和旅游、应急管理、公安、交通运输、卫生健康、市场监管等部门，在各自职责范围内依法履行旅游安全监管职责，开展旅游安全监督检查、突发事件处置和救援保障等工作。
制度和政策行动的记录与成效分核
-/
def check_6b7d01b36648_38 : Rule :=
  ⟨"文化和旅游、应急管理、公安、交通运输、卫生健康、市场监管等部门，在各自职责范围内依法履行旅游安全监管职责，", ["开展"], "旅游安全监督检查、突发事件处置和救援保障等工作"⟩
theorem rule_6b7d01b36648_38 (e : Evidence) (f : String → Fact) :
    ((review check_6b7d01b36648_38 e).1 = .recorded ↔
      check_6b7d01b36648_38.verbs ≠ [] ∧ e.scope check_6b7d01b36648_38.context = .yes ∧
      e.sameSubject check_6b7d01b36648_38.subject = .yes ∧
      ∀ v ∈ check_6b7d01b36648_38.verbs, e.measure v check_6b7d01b36648_38.subject = .yes) ∧
    review check_6b7d01b36648_38 {e with outcome := f} = ((review check_6b7d01b36648_38 e).1, f check_6b7d01b36648_38.subject) :=
  ⟨recorded_iff check_6b7d01b36648_38 e, outcome_independent check_6b7d01b36648_38 e f⟩
example : tests check_6b7d01b36648_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第三条（节选）　法制宣传教育的基本任务是，普及宪法和法律法规基本知识，增强国家机关依法决策、依法行政、公正司法的能力，促进社会团体、企事业单位和其他组织依法办事、诚信守法，引导公民学法、守法、用法，依法维护合法权益。
制度和政策行动的记录与成效分核
-/
def check_f407cb3cd8e6_3 : Rule :=
  ⟨"法制宣传教育的基本任务是，", ["普及"], "宪法和法律法规基本知识，增强国家机关依法决策、依法行政、公正司法的能力，促进社会团体、企事业单位和其他组织依法办事、诚信守法，引导公民学法、守法、用法，依法维护合法权益"⟩
theorem rule_f407cb3cd8e6_3 (e : Evidence) (f : String → Fact) :
    ((review check_f407cb3cd8e6_3 e).1 = .recorded ↔
      check_f407cb3cd8e6_3.verbs ≠ [] ∧ e.scope check_f407cb3cd8e6_3.context = .yes ∧
      e.sameSubject check_f407cb3cd8e6_3.subject = .yes ∧
      ∀ v ∈ check_f407cb3cd8e6_3.verbs, e.measure v check_f407cb3cd8e6_3.subject = .yes) ∧
    review check_f407cb3cd8e6_3 {e with outcome := f} = ((review check_f407cb3cd8e6_3 e).1, f check_f407cb3cd8e6_3.subject) :=
  ⟨recorded_iff check_f407cb3cd8e6_3 e, outcome_independent check_f407cb3cd8e6_3 e f⟩
example : tests check_f407cb3cd8e6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第十四条（节选）　湿地实行分级管理，按照生态区位、面积以及维护生态系统功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。
制度和政策行动的记录与成效分核
-/
def check_5b2da4494e73_14 : Rule :=
  ⟨"湿地", ["实行"], "分级管理，按照生态区位、面积以及维护生态系统功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地"⟩
theorem rule_5b2da4494e73_14 (e : Evidence) (f : String → Fact) :
    ((review check_5b2da4494e73_14 e).1 = .recorded ↔
      check_5b2da4494e73_14.verbs ≠ [] ∧ e.scope check_5b2da4494e73_14.context = .yes ∧
      e.sameSubject check_5b2da4494e73_14.subject = .yes ∧
      ∀ v ∈ check_5b2da4494e73_14.verbs, e.measure v check_5b2da4494e73_14.subject = .yes) ∧
    review check_5b2da4494e73_14 {e with outcome := f} = ((review check_5b2da4494e73_14 e).1, f check_5b2da4494e73_14.subject) :=
  ⟨recorded_iff check_5b2da4494e73_14 e, outcome_independent check_5b2da4494e73_14 e f⟩
example : tests check_5b2da4494e73_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第三条（节选）　鼓励个人自宰自食的畜禽在定点屠宰场所屠宰。
制度和政策行动的记录与成效分核
-/
def check_0c10d2f0eeb1_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "个人自宰自食的畜禽在定点屠宰场所屠宰"⟩
theorem rule_0c10d2f0eeb1_3 (e : Evidence) (f : String → Fact) :
    ((review check_0c10d2f0eeb1_3 e).1 = .recorded ↔
      check_0c10d2f0eeb1_3.verbs ≠ [] ∧ e.scope check_0c10d2f0eeb1_3.context = .yes ∧
      e.sameSubject check_0c10d2f0eeb1_3.subject = .yes ∧
      ∀ v ∈ check_0c10d2f0eeb1_3.verbs, e.measure v check_0c10d2f0eeb1_3.subject = .yes) ∧
    review check_0c10d2f0eeb1_3 {e with outcome := f} = ((review check_0c10d2f0eeb1_3 e).1, f check_0c10d2f0eeb1_3.subject) :=
  ⟨recorded_iff check_0c10d2f0eeb1_3 e, outcome_independent check_0c10d2f0eeb1_3 e f⟩
example : tests check_0c10d2f0eeb1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第三条（节选）　科协动员和组织科学技术工作者实施科教兴青和可持续发展战略，开展科学技术普及与推广，提高全民科学技术素质，加强科学技术人才的培养，促进科学技术的发展与繁荣，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务。
制度和政策行动的记录与成效分核
-/
def check_9bed4676d564_3 : Rule :=
  ⟨"科协动员和组织科学技术工作者实施科教兴青和可持续发展战略，", ["开展"], "科学技术普及与推广，提高全民科学技术素质，加强科学技术人才的培养，促进科学技术的发展与繁荣，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务"⟩
theorem rule_9bed4676d564_3 (e : Evidence) (f : String → Fact) :
    ((review check_9bed4676d564_3 e).1 = .recorded ↔
      check_9bed4676d564_3.verbs ≠ [] ∧ e.scope check_9bed4676d564_3.context = .yes ∧
      e.sameSubject check_9bed4676d564_3.subject = .yes ∧
      ∀ v ∈ check_9bed4676d564_3.verbs, e.measure v check_9bed4676d564_3.subject = .yes) ∧
    review check_9bed4676d564_3 {e with outcome := f} = ((review check_9bed4676d564_3 e).1, f check_9bed4676d564_3.subject) :=
  ⟨recorded_iff check_9bed4676d564_3 e, outcome_independent check_9bed4676d564_3 e f⟩
example : tests check_9bed4676d564_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第六条（节选）　省、州（地、市）、县（市、区）科协实行代表大会制。
制度和政策行动的记录与成效分核
-/
def check_9bed4676d564_6 : Rule :=
  ⟨"省、州（地、市）、县（市、区）科协", ["实行"], "代表大会制"⟩
theorem rule_9bed4676d564_6 (e : Evidence) (f : String → Fact) :
    ((review check_9bed4676d564_6 e).1 = .recorded ↔
      check_9bed4676d564_6.verbs ≠ [] ∧ e.scope check_9bed4676d564_6.context = .yes ∧
      e.sameSubject check_9bed4676d564_6.subject = .yes ∧
      ∀ v ∈ check_9bed4676d564_6.verbs, e.measure v check_9bed4676d564_6.subject = .yes) ∧
    review check_9bed4676d564_6 {e with outcome := f} = ((review check_9bed4676d564_6 e).1, f check_9bed4676d564_6.subject) :=
  ⟨recorded_iff check_9bed4676d564_6 e, outcome_independent check_9bed4676d564_6 e f⟩
example : tests check_9bed4676d564_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第七条（节选）　上级科协对下级科协实行业务指导。
制度和政策行动的记录与成效分核
-/
def check_9bed4676d564_7 : Rule :=
  ⟨"上级科协对下级科协", ["实行"], "业务指导"⟩
theorem rule_9bed4676d564_7 (e : Evidence) (f : String → Fact) :
    ((review check_9bed4676d564_7 e).1 = .recorded ↔
      check_9bed4676d564_7.verbs ≠ [] ∧ e.scope check_9bed4676d564_7.context = .yes ∧
      e.sameSubject check_9bed4676d564_7.subject = .yes ∧
      ∀ v ∈ check_9bed4676d564_7.verbs, e.measure v check_9bed4676d564_7.subject = .yes) ∧
    review check_9bed4676d564_7 {e with outcome := f} = ((review check_9bed4676d564_7 e).1, f check_9bed4676d564_7.subject) :=
  ⟨recorded_iff check_9bed4676d564_7 e, outcome_independent check_9bed4676d564_7 e f⟩
example : tests check_9bed4676d564_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第八条（节选）　每年农历九月初九老年节所在公历月为敬老月，鼓励社会各界开展敬老、助老活动。
制度和政策行动的记录与成效分核
-/
def check_c62b7ada4f1a_8 : Rule :=
  ⟨"每年农历九月初九老年节所在公历月为敬老月，", ["鼓励"], "社会各界开展敬老、助老活动"⟩
theorem rule_c62b7ada4f1a_8 (e : Evidence) (f : String → Fact) :
    ((review check_c62b7ada4f1a_8 e).1 = .recorded ↔
      check_c62b7ada4f1a_8.verbs ≠ [] ∧ e.scope check_c62b7ada4f1a_8.context = .yes ∧
      e.sameSubject check_c62b7ada4f1a_8.subject = .yes ∧
      ∀ v ∈ check_c62b7ada4f1a_8.verbs, e.measure v check_c62b7ada4f1a_8.subject = .yes) ∧
    review check_c62b7ada4f1a_8 {e with outcome := f} = ((review check_c62b7ada4f1a_8 e).1, f check_c62b7ada4f1a_8.subject) :=
  ⟨recorded_iff check_c62b7ada4f1a_8 e, outcome_independent check_c62b7ada4f1a_8 e f⟩
example : tests check_c62b7ada4f1a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第九条（节选）　非税收入实行执收单位开票、银行代收、财政统管、政府调控的征收管理办法。
制度和政策行动的记录与成效分核
-/
def check_a90a90ede142_9 : Rule :=
  ⟨"非税收入", ["实行"], "执收单位开票、银行代收、财政统管、政府调控的征收管理办法"⟩
theorem rule_a90a90ede142_9 (e : Evidence) (f : String → Fact) :
    ((review check_a90a90ede142_9 e).1 = .recorded ↔
      check_a90a90ede142_9.verbs ≠ [] ∧ e.scope check_a90a90ede142_9.context = .yes ∧
      e.sameSubject check_a90a90ede142_9.subject = .yes ∧
      ∀ v ∈ check_a90a90ede142_9.verbs, e.measure v check_a90a90ede142_9.subject = .yes) ∧
    review check_a90a90ede142_9 {e with outcome := f} = ((review check_a90a90ede142_9 e).1, f check_a90a90ede142_9.subject) :=
  ⟨recorded_iff check_a90a90ede142_9 e, outcome_independent check_a90a90ede142_9 e f⟩
example : tests check_a90a90ede142_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第十八条（节选）　加强对支出预算和政策的全口径审查和全过程监管，着重对支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务等开展审查监督。
制度和政策行动的记录与成效分核
-/
def check_0da8de37db15_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对支出预算和政策的全口径审查和全过程监管，着重对支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务等开展审查监督"⟩
theorem rule_0da8de37db15_18 (e : Evidence) (f : String → Fact) :
    ((review check_0da8de37db15_18 e).1 = .recorded ↔
      check_0da8de37db15_18.verbs ≠ [] ∧ e.scope check_0da8de37db15_18.context = .yes ∧
      e.sameSubject check_0da8de37db15_18.subject = .yes ∧
      ∀ v ∈ check_0da8de37db15_18.verbs, e.measure v check_0da8de37db15_18.subject = .yes) ∧
    review check_0da8de37db15_18 {e with outcome := f} = ((review check_0da8de37db15_18 e).1, f check_0da8de37db15_18.subject) :=
  ⟨recorded_iff check_0da8de37db15_18 e, outcome_independent check_0da8de37db15_18 e f⟩
example : tests check_0da8de37db15_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
