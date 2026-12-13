import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第七条（节选）　加强与北京市、天津市在信息化发展领域的合作，推动形成网络互通、资源共享、管理互动、服务协同的京津冀信息化协同发展格局。
地方治理明确措施的记录
-/
def check_c9b994ca9f88_7 : Rule :=
  ⟨"加强与北京市、天津市在信息化发展领域的合作，", ["推动"], "形成网络互通、资源共享、管理互动、服务协同的京津冀信息化协同发展格局"⟩
theorem rule_c9b994ca9f88_7 (e : Evidence) (f : String → Fact) :
    ((review check_c9b994ca9f88_7 e).1 = .recorded ↔
      check_c9b994ca9f88_7.verbs ≠ [] ∧ e.scope check_c9b994ca9f88_7.context = .yes ∧
      e.sameSubject check_c9b994ca9f88_7.subject = .yes ∧
      ∀ v ∈ check_c9b994ca9f88_7.verbs, e.measure v check_c9b994ca9f88_7.subject = .yes) ∧
    review check_c9b994ca9f88_7 {e with outcome := f} = ((review check_c9b994ca9f88_7 e).1, f check_c9b994ca9f88_7.subject) :=
  ⟨recorded_iff check_c9b994ca9f88_7 e, outcome_independent check_c9b994ca9f88_7 e f⟩
example : tests check_c9b994ca9f88_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第五条（节选）　本省加强与北京市、天津市先进制造业领域规划衔接与机制对接，优化区域产业布局，加快要素流动和高效集聚，开展协同创新和产业协作，推动创新资源开放共享，促进创新成果转化，构筑互利共赢的产业合作体系。
地方治理明确措施的记录
-/
def check_094226f769fc_5 : Rule :=
  ⟨"本省加强与北京市、天津市先进制造业领域规划衔接与机制对接，优化区域产业布局，加快要素流动和高效集聚，", ["开展"], "协同创新和产业协作"⟩
theorem rule_094226f769fc_5 (e : Evidence) (f : String → Fact) :
    ((review check_094226f769fc_5 e).1 = .recorded ↔
      check_094226f769fc_5.verbs ≠ [] ∧ e.scope check_094226f769fc_5.context = .yes ∧
      e.sameSubject check_094226f769fc_5.subject = .yes ∧
      ∀ v ∈ check_094226f769fc_5.verbs, e.measure v check_094226f769fc_5.subject = .yes) ∧
    review check_094226f769fc_5 {e with outcome := f} = ((review check_094226f769fc_5 e).1, f check_094226f769fc_5.subject) :=
  ⟨recorded_iff check_094226f769fc_5 e, outcome_independent check_094226f769fc_5 e f⟩
example : tests check_094226f769fc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二条（节选）　河北省县乡两级人民代表大会选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_8cc259167bfe_2 : Rule :=
  ⟨"河北省县乡两级人民代表大会选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_8cc259167bfe_2 (e : Evidence) (f : String → Fact) :
    ((review check_8cc259167bfe_2 e).1 = .recorded ↔
      check_8cc259167bfe_2.verbs ≠ [] ∧ e.scope check_8cc259167bfe_2.context = .yes ∧
      e.sameSubject check_8cc259167bfe_2.subject = .yes ∧
      ∀ v ∈ check_8cc259167bfe_2.verbs, e.measure v check_8cc259167bfe_2.subject = .yes) ∧
    review check_8cc259167bfe_2 {e with outcome := f} = ((review check_8cc259167bfe_2 e).1, f check_8cc259167bfe_2.subject) :=
  ⟨recorded_iff check_8cc259167bfe_2 e, outcome_independent check_8cc259167bfe_2 e f⟩
example : tests check_8cc259167bfe_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第三十一条（节选）　本省加强与北京市、天津市以及其他省份哲学社会科学工作的交流与合作，推动资源共建共享、学科建设、人才交流、课题合作、成果转化等方面的协作，促进哲学社会科学工作协同发展。
地方治理明确措施的记录
-/
def check_c6ceb3512dff_31 : Rule :=
  ⟨"本省加强与北京市、天津市以及其他省份哲学社会科学工作的交流与合作，", ["推动"], "资源共建共享、学科建设、人才交流、课题合作、成果转化等方面的协作"⟩
theorem rule_c6ceb3512dff_31 (e : Evidence) (f : String → Fact) :
    ((review check_c6ceb3512dff_31 e).1 = .recorded ↔
      check_c6ceb3512dff_31.verbs ≠ [] ∧ e.scope check_c6ceb3512dff_31.context = .yes ∧
      e.sameSubject check_c6ceb3512dff_31.subject = .yes ∧
      ∀ v ∈ check_c6ceb3512dff_31.verbs, e.measure v check_c6ceb3512dff_31.subject = .yes) ∧
    review check_c6ceb3512dff_31 {e with outcome := f} = ((review check_c6ceb3512dff_31 e).1, f check_c6ceb3512dff_31.subject) :=
  ⟨recorded_iff check_c6ceb3512dff_31 e, outcome_independent check_c6ceb3512dff_31 e f⟩
example : tests check_c6ceb3512dff_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六条（节选）　严格落实土地督察制度。
地方治理明确措施的记录
-/
def check_ee9f3207d4c1_6 : Rule :=
  ⟨"严格", ["落实"], "土地督察制度"⟩
theorem rule_ee9f3207d4c1_6 (e : Evidence) (f : String → Fact) :
    ((review check_ee9f3207d4c1_6 e).1 = .recorded ↔
      check_ee9f3207d4c1_6.verbs ≠ [] ∧ e.scope check_ee9f3207d4c1_6.context = .yes ∧
      e.sameSubject check_ee9f3207d4c1_6.subject = .yes ∧
      ∀ v ∈ check_ee9f3207d4c1_6.verbs, e.measure v check_ee9f3207d4c1_6.subject = .yes) ∧
    review check_ee9f3207d4c1_6 {e with outcome := f} = ((review check_ee9f3207d4c1_6 e).1, f check_ee9f3207d4c1_6.subject) :=
  ⟨recorded_iff check_ee9f3207d4c1_6 e, outcome_independent check_ee9f3207d4c1_6 e f⟩
example : tests check_ee9f3207d4c1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十五条（节选）　负责多元化解纠纷指导工作的机构依法开展多元化解纠纷工作的组织协调、督促检查和考核评估，组织建立联动处理机制，建立完善多元化解纠纷综合协调工作平台，促进多种化解纠纷途径的有机衔接。
地方治理明确措施的记录
-/
def check_e8c1c5396bf2_15 : Rule :=
  ⟨"负责多元化解纠纷指导工作的机构依法开展多元化解纠纷工作的组织协调、督促检查和考核评估，组织建立联动处理机制，", ["建立"], "完善多元化解纠纷综合协调工作平台"⟩
theorem rule_e8c1c5396bf2_15 (e : Evidence) (f : String → Fact) :
    ((review check_e8c1c5396bf2_15 e).1 = .recorded ↔
      check_e8c1c5396bf2_15.verbs ≠ [] ∧ e.scope check_e8c1c5396bf2_15.context = .yes ∧
      e.sameSubject check_e8c1c5396bf2_15.subject = .yes ∧
      ∀ v ∈ check_e8c1c5396bf2_15.verbs, e.measure v check_e8c1c5396bf2_15.subject = .yes) ∧
    review check_e8c1c5396bf2_15 {e with outcome := f} = ((review check_e8c1c5396bf2_15 e).1, f check_e8c1c5396bf2_15.subject) :=
  ⟨recorded_iff check_e8c1c5396bf2_15 e, outcome_independent check_e8c1c5396bf2_15 e f⟩
example : tests check_e8c1c5396bf2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十三条（节选）　信访工作机构收到涉法涉诉信访事项，应当告知信访人可以向行政机关、司法机关或者仲裁机构申请处理，引导信访人通过法定途径解决纠纷。
鼓励和支持措施的记录
-/
def check_e8c1c5396bf2_43 : Rule :=
  ⟨"信访工作机构收到涉法涉诉信访事项，应当告知信访人可以向行政机关、司法机关或者仲裁机构申请处理，", ["引导"], "信访人通过法定途径解决纠纷"⟩
theorem rule_e8c1c5396bf2_43 (e : Evidence) (f : String → Fact) :
    ((review check_e8c1c5396bf2_43 e).1 = .recorded ↔
      check_e8c1c5396bf2_43.verbs ≠ [] ∧ e.scope check_e8c1c5396bf2_43.context = .yes ∧
      e.sameSubject check_e8c1c5396bf2_43.subject = .yes ∧
      ∀ v ∈ check_e8c1c5396bf2_43.verbs, e.measure v check_e8c1c5396bf2_43.subject = .yes) ∧
    review check_e8c1c5396bf2_43 {e with outcome := f} = ((review check_e8c1c5396bf2_43 e).1, f check_e8c1c5396bf2_43.subject) :=
  ⟨recorded_iff check_e8c1c5396bf2_43 e, outcome_independent check_e8c1c5396bf2_43 e f⟩
example : tests check_e8c1c5396bf2_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第十五条（节选）　本省在严格控制重点大气污染物排放总量、实行排放总量削减计划的前提下，按照有利于总量减少的原则，逐步推行重点大气污染物排污权和碳排放权交易。
地方治理明确措施的记录
-/
def check_72943cdb3206_15 : Rule :=
  ⟨"本省在严格控制重点大气污染物排放总量、实行排放总量削减计划的前提下，按照有利于总量减少的原则，逐步", ["推行"], "重点大气污染物排污权和碳排放权交易"⟩
theorem rule_72943cdb3206_15 (e : Evidence) (f : String → Fact) :
    ((review check_72943cdb3206_15 e).1 = .recorded ↔
      check_72943cdb3206_15.verbs ≠ [] ∧ e.scope check_72943cdb3206_15.context = .yes ∧
      e.sameSubject check_72943cdb3206_15.subject = .yes ∧
      ∀ v ∈ check_72943cdb3206_15.verbs, e.measure v check_72943cdb3206_15.subject = .yes) ∧
    review check_72943cdb3206_15 {e with outcome := f} = ((review check_72943cdb3206_15 e).1, f check_72943cdb3206_15.subject) :=
  ⟨recorded_iff check_72943cdb3206_15 e, outcome_independent check_72943cdb3206_15 e f⟩
example : tests check_72943cdb3206_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十二条（节选）　在用机动车船和非道路移动机械污染物排放，执行国家和本省规定的阶段性机动车船和非道路移动机械污染物排放标准。
地方治理明确措施的记录
-/
def check_72943cdb3206_42 : Rule :=
  ⟨"在用机动车船和非道路移动机械污染物排放，", ["执行"], "国家和本省规定的阶段性机动车船和非道路移动机械污染物排放标准"⟩
theorem rule_72943cdb3206_42 (e : Evidence) (f : String → Fact) :
    ((review check_72943cdb3206_42 e).1 = .recorded ↔
      check_72943cdb3206_42.verbs ≠ [] ∧ e.scope check_72943cdb3206_42.context = .yes ∧
      e.sameSubject check_72943cdb3206_42.subject = .yes ∧
      ∀ v ∈ check_72943cdb3206_42.verbs, e.measure v check_72943cdb3206_42.subject = .yes) ∧
    review check_72943cdb3206_42 {e with outcome := f} = ((review check_72943cdb3206_42 e).1, f check_72943cdb3206_42.subject) :=
  ⟨recorded_iff check_72943cdb3206_42 e, outcome_independent check_72943cdb3206_42 e f⟩
example : tests check_72943cdb3206_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第二十条（节选）　自然资源主管部门指导协调和监督学校及周边地质灾害监测工作，及时排除安全隐患。
地方治理明确措施的记录
-/
def check_e731cc5329d4_20 : Rule :=
  ⟨"自然资源主管部门", ["指导"], "协调和监督学校及周边地质灾害监测工作"⟩
theorem rule_e731cc5329d4_20 (e : Evidence) (f : String → Fact) :
    ((review check_e731cc5329d4_20 e).1 = .recorded ↔
      check_e731cc5329d4_20.verbs ≠ [] ∧ e.scope check_e731cc5329d4_20.context = .yes ∧
      e.sameSubject check_e731cc5329d4_20.subject = .yes ∧
      ∀ v ∈ check_e731cc5329d4_20.verbs, e.measure v check_e731cc5329d4_20.subject = .yes) ∧
    review check_e731cc5329d4_20 {e with outcome := f} = ((review check_e731cc5329d4_20 e).1, f check_e731cc5329d4_20.subject) :=
  ⟨recorded_iff check_e731cc5329d4_20 e, outcome_independent check_e731cc5329d4_20 e f⟩
example : tests check_e731cc5329d4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第七条（节选）　县级以上人民政府制定经济社会政策和产业发展规划时，应当将推进产业结构升级与扶持就业创业相协调，在发展资本、技术密集型产业的同时，发展劳动密集型产业。
地方治理明确措施的记录
-/
def check_72cbf271705b_7 : Rule :=
  ⟨"县级以上人民政府制定经济社会政策和产业发展规划时，应当将推进产业结构升级与扶持就业创业相协调，在发展资本、技术密集型产业的同时，", ["发展"], "劳动密集型产业"⟩
theorem rule_72cbf271705b_7 (e : Evidence) (f : String → Fact) :
    ((review check_72cbf271705b_7 e).1 = .recorded ↔
      check_72cbf271705b_7.verbs ≠ [] ∧ e.scope check_72cbf271705b_7.context = .yes ∧
      e.sameSubject check_72cbf271705b_7.subject = .yes ∧
      ∀ v ∈ check_72cbf271705b_7.verbs, e.measure v check_72cbf271705b_7.subject = .yes) ∧
    review check_72cbf271705b_7 {e with outcome := f} = ((review check_72cbf271705b_7 e).1, f check_72cbf271705b_7.subject) :=
  ⟨recorded_iff check_72cbf271705b_7 e, outcome_independent check_72cbf271705b_7 e f⟩
example : tests check_72cbf271705b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十二条（节选）　本办法第三十一条规定以外的其他企业、事业单位的工会委员会，依法支持和组织职工通过职工大会或者职工代表大会以及与本单位相适应的其他形式实行民主管理，保障职工的民主权利。
地方治理明确措施的记录
-/
def check_a3679e52960b_32 : Rule :=
  ⟨"本办法第三十一条规定以外的其他企业、事业单位的工会委员会，依法支持和组织职工通过职工大会或者职工代表大会以及与本单位相适应的其他形式实行民主管理，", ["保障"], "职工的民主权利"⟩
theorem rule_a3679e52960b_32 (e : Evidence) (f : String → Fact) :
    ((review check_a3679e52960b_32 e).1 = .recorded ↔
      check_a3679e52960b_32.verbs ≠ [] ∧ e.scope check_a3679e52960b_32.context = .yes ∧
      e.sameSubject check_a3679e52960b_32.subject = .yes ∧
      ∀ v ∈ check_a3679e52960b_32.verbs, e.measure v check_a3679e52960b_32.subject = .yes) ∧
    review check_a3679e52960b_32 {e with outcome := f} = ((review check_a3679e52960b_32 e).1, f check_a3679e52960b_32.subject) :=
  ⟨recorded_iff check_a3679e52960b_32 e, outcome_independent check_a3679e52960b_32 e f⟩
example : tests check_a3679e52960b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第二十八条（节选）　对接受非义务教育的残疾学生和贫困残疾人的子女，通过发放助学金、减免学费、提供助学贷款和特殊困难补助、组织勤工助学等形式，保障其入学和完成学业。
地方治理明确措施的记录
-/
def check_cfdf99c13294_28 : Rule :=
  ⟨"对接受非义务教育的残疾学生和贫困残疾人的子女，通过发放助学金、减免学费、提供助学贷款和特殊困难补助、组织勤工助学等形式，", ["保障"], "其入学和完成学业"⟩
theorem rule_cfdf99c13294_28 (e : Evidence) (f : String → Fact) :
    ((review check_cfdf99c13294_28 e).1 = .recorded ↔
      check_cfdf99c13294_28.verbs ≠ [] ∧ e.scope check_cfdf99c13294_28.context = .yes ∧
      e.sameSubject check_cfdf99c13294_28.subject = .yes ∧
      ∀ v ∈ check_cfdf99c13294_28.verbs, e.measure v check_cfdf99c13294_28.subject = .yes) ∧
    review check_cfdf99c13294_28 {e with outcome := f} = ((review check_cfdf99c13294_28 e).1, f check_cfdf99c13294_28.subject) :=
  ⟨recorded_iff check_cfdf99c13294_28 e, outcome_independent check_cfdf99c13294_28 e f⟩
example : tests check_cfdf99c13294_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第八条（节选）　加强与其他周边省份和在本省流动人口较多地区的合作交流，完善风险联防、治理联动、问题联治的区域安全发展机制，共同推进平安建设。
地方治理明确措施的记录
-/
def check_64f30e7d3c81_8 : Rule :=
  ⟨"加强与其他周边省份和在本省流动人口较多地区的合作交流，", ["完善"], "风险联防、治理联动、问题联治的区域安全发展机制"⟩
theorem rule_64f30e7d3c81_8 (e : Evidence) (f : String → Fact) :
    ((review check_64f30e7d3c81_8 e).1 = .recorded ↔
      check_64f30e7d3c81_8.verbs ≠ [] ∧ e.scope check_64f30e7d3c81_8.context = .yes ∧
      e.sameSubject check_64f30e7d3c81_8.subject = .yes ∧
      ∀ v ∈ check_64f30e7d3c81_8.verbs, e.measure v check_64f30e7d3c81_8.subject = .yes) ∧
    review check_64f30e7d3c81_8 {e with outcome := f} = ((review check_64f30e7d3c81_8 e).1, f check_64f30e7d3c81_8.subject) :=
  ⟨recorded_iff check_64f30e7d3c81_8 e, outcome_independent check_64f30e7d3c81_8 e f⟩
example : tests check_64f30e7d3c81_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三条（节选）　各级国家机关要坚持各民族一律平等的原则，保障散居少数民族的合法权益，负责组织、监督、检查本条例的贯彻实施。
地方治理明确措施的记录
-/
def check_3a2385d78f22_3 : Rule :=
  ⟨"各级国家机关要坚持各民族一律平等的原则，", ["保障"], "散居少数民族的合法权益"⟩
theorem rule_3a2385d78f22_3 (e : Evidence) (f : String → Fact) :
    ((review check_3a2385d78f22_3 e).1 = .recorded ↔
      check_3a2385d78f22_3.verbs ≠ [] ∧ e.scope check_3a2385d78f22_3.context = .yes ∧
      e.sameSubject check_3a2385d78f22_3.subject = .yes ∧
      ∀ v ∈ check_3a2385d78f22_3.verbs, e.measure v check_3a2385d78f22_3.subject = .yes) ∧
    review check_3a2385d78f22_3 {e with outcome := f} = ((review check_3a2385d78f22_3 e).1, f check_3a2385d78f22_3.subject) :=
  ⟨recorded_iff check_3a2385d78f22_3 e, outcome_independent check_3a2385d78f22_3 e f⟩
example : tests check_3a2385d78f22_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第八条（节选）　本省加强与北京市、天津市及其他地区新能源发展领域的沟通协作，推动能源基础设施互联互通，优化电力运行协同调度机制，加大跨省跨区新能源外送消纳规模，增强省际间能源资源互济能力，加强新能源资源开发、装备制造、产业协同、技术研发、绿色电力交易等合作，促进科技成果转化，协同推动新能源开发利用和推广。
地方治理明确措施的记录
-/
def check_d5f07b27a876_8 : Rule :=
  ⟨"本省加强与北京市、天津市及其他地区新能源发展领域的沟通协作，", ["推动"], "能源基础设施互联互通"⟩
theorem rule_d5f07b27a876_8 (e : Evidence) (f : String → Fact) :
    ((review check_d5f07b27a876_8 e).1 = .recorded ↔
      check_d5f07b27a876_8.verbs ≠ [] ∧ e.scope check_d5f07b27a876_8.context = .yes ∧
      e.sameSubject check_d5f07b27a876_8.subject = .yes ∧
      ∀ v ∈ check_d5f07b27a876_8.verbs, e.measure v check_d5f07b27a876_8.subject = .yes) ∧
    review check_d5f07b27a876_8 {e with outcome := f} = ((review check_d5f07b27a876_8 e).1, f check_d5f07b27a876_8.subject) :=
  ⟨recorded_iff check_d5f07b27a876_8 e, outcome_independent check_d5f07b27a876_8 e f⟩
example : tests check_d5f07b27a876_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四条（节选）　永定河流域县级以上人民政府及其有关部门在国家有关部门和海河流域管理机构的统筹指导下，加强与北京市、天津市和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，落实全流域统一规划、统一治理、统一调度、统一管理要求。
地方治理明确措施的记录
-/
def check_6f3c9167d9fc_4 : Rule :=
  ⟨"永定河流域县级以上人民政府及其有关部门在国家有关部门和海河流域管理机构的统筹指导下，加强与北京市、天津市和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，", ["落实"], "全流域统一规划、统一治理、统一调度、统一管理要求"⟩
theorem rule_6f3c9167d9fc_4 (e : Evidence) (f : String → Fact) :
    ((review check_6f3c9167d9fc_4 e).1 = .recorded ↔
      check_6f3c9167d9fc_4.verbs ≠ [] ∧ e.scope check_6f3c9167d9fc_4.context = .yes ∧
      e.sameSubject check_6f3c9167d9fc_4.subject = .yes ∧
      ∀ v ∈ check_6f3c9167d9fc_4.verbs, e.measure v check_6f3c9167d9fc_4.subject = .yes) ∧
    review check_6f3c9167d9fc_4 {e with outcome := f} = ((review check_6f3c9167d9fc_4 e).1, f check_6f3c9167d9fc_4.subject) :=
  ⟨recorded_iff check_6f3c9167d9fc_4 e, outcome_independent check_6f3c9167d9fc_4 e f⟩
example : tests check_6f3c9167d9fc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第四十九条（节选）　乡镇以上河（湖）长对责任河湖管理保护工作负直接责任，负责检查督导下级河（湖）长和相关责任部门履行职责，协调处置涉河湖突发问题。
地方治理明确措施的记录
-/
def check_35e914854612_49 : Rule :=
  ⟨"乡镇以上河（湖）长对责任河湖管理保护工作负直接责任，负责检查督导下级河（湖）长和相关责任部门履行职责，", ["协调"], "处置涉河湖突发问题"⟩
theorem rule_35e914854612_49 (e : Evidence) (f : String → Fact) :
    ((review check_35e914854612_49 e).1 = .recorded ↔
      check_35e914854612_49.verbs ≠ [] ∧ e.scope check_35e914854612_49.context = .yes ∧
      e.sameSubject check_35e914854612_49.subject = .yes ∧
      ∀ v ∈ check_35e914854612_49.verbs, e.measure v check_35e914854612_49.subject = .yes) ∧
    review check_35e914854612_49 {e with outcome := f} = ((review check_35e914854612_49 e).1, f check_35e914854612_49.subject) :=
  ⟨recorded_iff check_35e914854612_49 e, outcome_independent check_35e914854612_49 e f⟩
example : tests check_35e914854612_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第八条（节选）　本省加强与北京市、天津市以及其他省份的法治宣传教育合作，协同开展法治宣传和法治实践活动，共同加强法治宣传理论研究、人才培养、资源共享、文化交流，促进区域治理法治化水平提升。
地方治理明确措施的记录
-/
def check_413d8c4abd9b_8 : Rule :=
  ⟨"本省加强与北京市、天津市以及其他省份的法治宣传教育合作，协同开展法治宣传和法治实践活动，共同", ["加强"], "法治宣传理论研究、人才培养、资源共享、文化交流"⟩
theorem rule_413d8c4abd9b_8 (e : Evidence) (f : String → Fact) :
    ((review check_413d8c4abd9b_8 e).1 = .recorded ↔
      check_413d8c4abd9b_8.verbs ≠ [] ∧ e.scope check_413d8c4abd9b_8.context = .yes ∧
      e.sameSubject check_413d8c4abd9b_8.subject = .yes ∧
      ∀ v ∈ check_413d8c4abd9b_8.verbs, e.measure v check_413d8c4abd9b_8.subject = .yes) ∧
    review check_413d8c4abd9b_8 {e with outcome := f} = ((review check_413d8c4abd9b_8 e).1, f check_413d8c4abd9b_8.subject) :=
  ⟨recorded_iff check_413d8c4abd9b_8 e, outcome_independent check_413d8c4abd9b_8 e f⟩
example : tests check_413d8c4abd9b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第八条（节选）　本省加强与北京市、天津市的协同配合，推进与周边省份港口合作和产业协作，拓展港口服务范围，推动构建互利共赢、畅通高效的环渤海世界级港口群。
地方治理明确措施的记录
-/
def check_eec7fa385f1c_8 : Rule :=
  ⟨"本省加强与北京市、天津市的协同配合，推进与周边省份港口合作和产业协作，拓展港口服务范围，", ["推动"], "构建互利共赢、畅通高效的环渤海世界级港口群"⟩
theorem rule_eec7fa385f1c_8 (e : Evidence) (f : String → Fact) :
    ((review check_eec7fa385f1c_8 e).1 = .recorded ↔
      check_eec7fa385f1c_8.verbs ≠ [] ∧ e.scope check_eec7fa385f1c_8.context = .yes ∧
      e.sameSubject check_eec7fa385f1c_8.subject = .yes ∧
      ∀ v ∈ check_eec7fa385f1c_8.verbs, e.measure v check_eec7fa385f1c_8.subject = .yes) ∧
    review check_eec7fa385f1c_8 {e with outcome := f} = ((review check_eec7fa385f1c_8 e).1, f check_eec7fa385f1c_8.subject) :=
  ⟨recorded_iff check_eec7fa385f1c_8 e, outcome_independent check_eec7fa385f1c_8 e f⟩
example : tests check_eec7fa385f1c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十六条（节选）　本省建立健全与北京市、天津市等周边地区横向生态保护补偿机制，共同推进区域生态环境协同保护。
地方治理明确措施的记录
-/
def check_11bc839b1335_66 : Rule :=
  ⟨"本省", ["建立"], "健全与北京市、天津市等周边地区横向生态保护补偿机制"⟩
theorem rule_11bc839b1335_66 (e : Evidence) (f : String → Fact) :
    ((review check_11bc839b1335_66 e).1 = .recorded ↔
      check_11bc839b1335_66.verbs ≠ [] ∧ e.scope check_11bc839b1335_66.context = .yes ∧
      e.sameSubject check_11bc839b1335_66.subject = .yes ∧
      ∀ v ∈ check_11bc839b1335_66.verbs, e.measure v check_11bc839b1335_66.subject = .yes) ∧
    review check_11bc839b1335_66 {e with outcome := f} = ((review check_11bc839b1335_66 e).1, f check_11bc839b1335_66.subject) :=
  ⟨recorded_iff check_11bc839b1335_66 e, outcome_independent check_11bc839b1335_66 e f⟩
example : tests check_11bc839b1335_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十七条（节选）　本省加强与北京市、天津市及周边地区的污染防治科研合作，组织开展环境污染成因、溯源和污染防治政策、标准、措施等重大问题的联合科研，开展区域性、流域性生态环境问题研究，提高区域生态环境保护科技水平。
地方治理明确措施的记录
-/
def check_11bc839b1335_67 : Rule :=
  ⟨"本省加强与北京市、天津市及周边地区的污染防治科研合作，", ["组织开展"], "环境污染成因、溯源和污染防治政策、标准、措施等重大问题的联合科研"⟩
theorem rule_11bc839b1335_67 (e : Evidence) (f : String → Fact) :
    ((review check_11bc839b1335_67 e).1 = .recorded ↔
      check_11bc839b1335_67.verbs ≠ [] ∧ e.scope check_11bc839b1335_67.context = .yes ∧
      e.sameSubject check_11bc839b1335_67.subject = .yes ∧
      ∀ v ∈ check_11bc839b1335_67.verbs, e.measure v check_11bc839b1335_67.subject = .yes) ∧
    review check_11bc839b1335_67 {e with outcome := f} = ((review check_11bc839b1335_67 e).1, f check_11bc839b1335_67.subject) :=
  ⟨recorded_iff check_11bc839b1335_67 e, outcome_independent check_11bc839b1335_67 e f⟩
example : tests check_11bc839b1335_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第二十九条（节选）　在地下水严重超采地区，实施轮作休耕、旱作雨养，适度退减灌溉面积。
地方治理明确措施的记录
-/
def check_353a25516855_29 : Rule :=
  ⟨"在地下水严重超采地区，", ["实施"], "轮作休耕、旱作雨养"⟩
theorem rule_353a25516855_29 (e : Evidence) (f : String → Fact) :
    ((review check_353a25516855_29 e).1 = .recorded ↔
      check_353a25516855_29.verbs ≠ [] ∧ e.scope check_353a25516855_29.context = .yes ∧
      e.sameSubject check_353a25516855_29.subject = .yes ∧
      ∀ v ∈ check_353a25516855_29.verbs, e.measure v check_353a25516855_29.subject = .yes) ∧
    review check_353a25516855_29 {e with outcome := f} = ((review check_353a25516855_29 e).1, f check_353a25516855_29.subject) :=
  ⟨recorded_iff check_353a25516855_29 e, outcome_independent check_353a25516855_29 e f⟩
example : tests check_353a25516855_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二条（节选）　雄安新区规划建设应当以习近平新时代中国特色社会主义思想为指导，坚持党的领导，立足新发展阶段，贯彻落实新发展理念，坚持世界眼光、国际标准、中国特色、高点定位，坚持生态优先、绿色发展，坚持以人民为中心、注重保障和改善民生，坚持保护弘扬中华优秀传统文化、延续历史文脉，坚持解放思想、改革创新，坚持承接疏解与规划建设并重，着力在创新发展、城市治理、生态环境、公共服务等方面先行先试、率先突破，构建雄安标准体系，创造雄安质量，建设绿色生态宜居新城区、创新驱动发展引领区、协调发展示范区、开放发展先行区，打造贯彻落实新发展理念的创新发展示范区。
方针原则的适用记录
-/
def check_c3cbbfd622d8_2 : Rule :=
  ⟨"雄安新区规划建设应当以习近平新时代中国特色社会主义思想为指导，坚持党的领导，立足新发展阶段，", ["贯彻"], "落实新发展理念"⟩
theorem rule_c3cbbfd622d8_2 (e : Evidence) (f : String → Fact) :
    ((review check_c3cbbfd622d8_2 e).1 = .recorded ↔
      check_c3cbbfd622d8_2.verbs ≠ [] ∧ e.scope check_c3cbbfd622d8_2.context = .yes ∧
      e.sameSubject check_c3cbbfd622d8_2.subject = .yes ∧
      ∀ v ∈ check_c3cbbfd622d8_2.verbs, e.measure v check_c3cbbfd622d8_2.subject = .yes) ∧
    review check_c3cbbfd622d8_2 {e with outcome := f} = ((review check_c3cbbfd622d8_2 e).1, f check_c3cbbfd622d8_2.subject) :=
  ⟨recorded_iff check_c3cbbfd622d8_2 e, outcome_independent check_c3cbbfd622d8_2 e f⟩
example : tests check_c3cbbfd622d8_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第八条（节选）　本省加强与北京市轨道快线运营安全管理协作，建立常态化、制度化运营安全沟通协调机制，统筹推进规则衔接、风险管控、联防联控、应急管理等工作，提升信息共享和协同治理能力，保障轨道快线运营安全。
地方治理明确措施的记录
-/
def check_0c61d0d66c1f_8 : Rule :=
  ⟨"本省加强与北京市轨道快线运营安全管理协作，", ["建立"], "常态化、制度化运营安全沟通协调机制"⟩
theorem rule_0c61d0d66c1f_8 (e : Evidence) (f : String → Fact) :
    ((review check_0c61d0d66c1f_8 e).1 = .recorded ↔
      check_0c61d0d66c1f_8.verbs ≠ [] ∧ e.scope check_0c61d0d66c1f_8.context = .yes ∧
      e.sameSubject check_0c61d0d66c1f_8.subject = .yes ∧
      ∀ v ∈ check_0c61d0d66c1f_8.verbs, e.measure v check_0c61d0d66c1f_8.subject = .yes) ∧
    review check_0c61d0d66c1f_8 {e with outcome := f} = ((review check_0c61d0d66c1f_8 e).1, f check_0c61d0d66c1f_8.subject) :=
  ⟨recorded_iff check_0c61d0d66c1f_8 e, outcome_independent check_0c61d0d66c1f_8 e f⟩
example : tests check_0c61d0d66c1f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
