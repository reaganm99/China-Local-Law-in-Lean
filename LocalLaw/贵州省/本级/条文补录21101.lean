import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第六条（节选）　设立贵州省专利奖，对在专利创造、运用和保护中作出突出贡献、取得显著效益的单位或者个人给予表彰、奖励。
地方治理明确措施的记录
-/
def check_51601a62dbff_6 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "贵州省专利奖"⟩
theorem rule_51601a62dbff_6 (e : Evidence) (f : String → Fact) :
    ((review check_51601a62dbff_6 e).1 = .recorded ↔
      check_51601a62dbff_6.verbs ≠ [] ∧ e.scope check_51601a62dbff_6.context = .yes ∧
      e.sameSubject check_51601a62dbff_6.subject = .yes ∧
      ∀ v ∈ check_51601a62dbff_6.verbs, e.measure v check_51601a62dbff_6.subject = .yes) ∧
    review check_51601a62dbff_6 {e with outcome := f} = ((review check_51601a62dbff_6 e).1, f check_51601a62dbff_6.subject) :=
  ⟨recorded_iff check_51601a62dbff_6 e, outcome_independent check_51601a62dbff_6 e f⟩
example : tests check_51601a62dbff_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第六条（节选）　乌江流域依法实行河湖长制，各级河湖长分级分段负责组织领导相应河湖的管理和保护工作，包括水域岸线管理、水资源保护、水污染防治、水环境治理、水生态修复、执法监管等，落实上下游、左右岸联防联控责任；
地方治理明确措施的记录
-/
def check_560d0390d2af_6 : Rule :=
  ⟨"乌江流域依法", ["实行"], "河湖长制"⟩
theorem rule_560d0390d2af_6 (e : Evidence) (f : String → Fact) :
    ((review check_560d0390d2af_6 e).1 = .recorded ↔
      check_560d0390d2af_6.verbs ≠ [] ∧ e.scope check_560d0390d2af_6.context = .yes ∧
      e.sameSubject check_560d0390d2af_6.subject = .yes ∧
      ∀ v ∈ check_560d0390d2af_6.verbs, e.measure v check_560d0390d2af_6.subject = .yes) ∧
    review check_560d0390d2af_6 {e with outcome := f} = ((review check_560d0390d2af_6 e).1, f check_560d0390d2af_6.subject) :=
  ⟨recorded_iff check_560d0390d2af_6 e, outcome_independent check_560d0390d2af_6 e f⟩
example : tests check_560d0390d2af_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第三条（节选）　省人大常委会讨论、决定重大事项，坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制原则，坚持发展全过程人民民主，坚持围绕中心服务大局，坚持从实际出发，促进重大决策科学化、民主化、法治化。
方针原则的适用记录
-/
def check_a4ac14d3c07d_3 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", ["坚持"], "民主集中制原则"⟩
theorem rule_a4ac14d3c07d_3 (e : Evidence) (f : String → Fact) :
    ((review check_a4ac14d3c07d_3 e).1 = .recorded ↔
      check_a4ac14d3c07d_3.verbs ≠ [] ∧ e.scope check_a4ac14d3c07d_3.context = .yes ∧
      e.sameSubject check_a4ac14d3c07d_3.subject = .yes ∧
      ∀ v ∈ check_a4ac14d3c07d_3.verbs, e.measure v check_a4ac14d3c07d_3.subject = .yes) ∧
    review check_a4ac14d3c07d_3 {e with outcome := f} = ((review check_a4ac14d3c07d_3 e).1, f check_a4ac14d3c07d_3.subject) :=
  ⟨recorded_iff check_a4ac14d3c07d_3 e, outcome_independent check_a4ac14d3c07d_3 e f⟩
example : tests check_a4ac14d3c07d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_8e9648ee3ad4_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_8e9648ee3ad4_3 (e : Evidence) (f : String → Fact) :
    ((review check_8e9648ee3ad4_3 e).1 = .recorded ↔
      check_8e9648ee3ad4_3.verbs ≠ [] ∧ e.scope check_8e9648ee3ad4_3.context = .yes ∧
      e.sameSubject check_8e9648ee3ad4_3.subject = .yes ∧
      ∀ v ∈ check_8e9648ee3ad4_3.verbs, e.measure v check_8e9648ee3ad4_3.subject = .yes) ∧
    review check_8e9648ee3ad4_3 {e with outcome := f} = ((review check_8e9648ee3ad4_3 e).1, f check_8e9648ee3ad4_3.subject) :=
  ⟨recorded_iff check_8e9648ee3ad4_3 e, outcome_independent check_8e9648ee3ad4_3 e f⟩
example : tests check_8e9648ee3ad4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第五条（节选）　优秀民族文化传承发展坚持倡导优秀、摒弃落后，活态传承、突出特色，科学利用、融入生活，政府主导、社会参与的原则，推动优秀民族文化创造性转化、创新性发展。
地方治理明确措施的记录
-/
def check_e4d9db9a20ae_5 : Rule :=
  ⟨"优秀民族文化传承发展坚持倡导优秀、摒弃落后，活态传承、突出特色，科学利用、融入生活，政府主导、社会参与的原则，", ["推动"], "优秀民族文化创造性转化、创新性发展"⟩
theorem rule_e4d9db9a20ae_5 (e : Evidence) (f : String → Fact) :
    ((review check_e4d9db9a20ae_5 e).1 = .recorded ↔
      check_e4d9db9a20ae_5.verbs ≠ [] ∧ e.scope check_e4d9db9a20ae_5.context = .yes ∧
      e.sameSubject check_e4d9db9a20ae_5.subject = .yes ∧
      ∀ v ∈ check_e4d9db9a20ae_5.verbs, e.measure v check_e4d9db9a20ae_5.subject = .yes) ∧
    review check_e4d9db9a20ae_5 {e with outcome := f} = ((review check_e4d9db9a20ae_5 e).1, f check_e4d9db9a20ae_5.subject) :=
  ⟨recorded_iff check_e4d9db9a20ae_5 e, outcome_independent check_e4d9db9a20ae_5 e f⟩
example : tests check_e4d9db9a20ae_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三条（节选）　全民阅读促进工作实行统一领导、分工负责，坚持政府主导、部门协调、社会支持、公众参与的原则。
方针原则的适用记录
-/
def check_7fc973665ef2_3 : Rule :=
  ⟨"全民阅读促进工作实行统一领导、分工负责，", ["坚持"], "政府主导、部门协调、社会支持、公众参与的原则"⟩
theorem rule_7fc973665ef2_3 (e : Evidence) (f : String → Fact) :
    ((review check_7fc973665ef2_3 e).1 = .recorded ↔
      check_7fc973665ef2_3.verbs ≠ [] ∧ e.scope check_7fc973665ef2_3.context = .yes ∧
      e.sameSubject check_7fc973665ef2_3.subject = .yes ∧
      ∀ v ∈ check_7fc973665ef2_3.verbs, e.measure v check_7fc973665ef2_3.subject = .yes) ∧
    review check_7fc973665ef2_3 {e with outcome := f} = ((review check_7fc973665ef2_3 e).1, f check_7fc973665ef2_3.subject) :=
  ⟨recorded_iff check_7fc973665ef2_3 e, outcome_independent check_7fc973665ef2_3 e f⟩
example : tests check_7fc973665ef2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十一条（节选）　乡、镇、村、组群众性的农业技术服务组织，在乡、镇农业技术推广机构和有关单位的指导下，开展农业技术推广工作。
地方治理明确措施的记录
-/
def check_84fb2e1917f4_11 : Rule :=
  ⟨"乡、镇、村、组群众性的农业技术服务组织，在乡、镇农业技术推广机构和有关单位的指导下，", ["开展"], "农业技术推广工作"⟩
theorem rule_84fb2e1917f4_11 (e : Evidence) (f : String → Fact) :
    ((review check_84fb2e1917f4_11 e).1 = .recorded ↔
      check_84fb2e1917f4_11.verbs ≠ [] ∧ e.scope check_84fb2e1917f4_11.context = .yes ∧
      e.sameSubject check_84fb2e1917f4_11.subject = .yes ∧
      ∀ v ∈ check_84fb2e1917f4_11.verbs, e.measure v check_84fb2e1917f4_11.subject = .yes) ∧
    review check_84fb2e1917f4_11 {e with outcome := f} = ((review check_84fb2e1917f4_11 e).1, f check_84fb2e1917f4_11.subject) :=
  ⟨recorded_iff check_84fb2e1917f4_11 e, outcome_independent check_84fb2e1917f4_11 e f⟩
example : tests check_84fb2e1917f4_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二条（节选）　选举各级人民代表大会代表，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_e5d95655f0a8_2 : Rule :=
  ⟨"选举各级人民代表大会代表，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_e5d95655f0a8_2 (e : Evidence) (f : String → Fact) :
    ((review check_e5d95655f0a8_2 e).1 = .recorded ↔
      check_e5d95655f0a8_2.verbs ≠ [] ∧ e.scope check_e5d95655f0a8_2.context = .yes ∧
      e.sameSubject check_e5d95655f0a8_2.subject = .yes ∧
      ∀ v ∈ check_e5d95655f0a8_2.verbs, e.measure v check_e5d95655f0a8_2.subject = .yes) ∧
    review check_e5d95655f0a8_2 {e with outcome := f} = ((review check_e5d95655f0a8_2 e).1, f check_e5d95655f0a8_2.subject) :=
  ⟨recorded_iff check_e5d95655f0a8_2 e, outcome_independent check_e5d95655f0a8_2 e f⟩
example : tests check_e5d95655f0a8_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十九条（节选）　常务委员会运用现代信息技术开展联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_dd21c7ed0347_29 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_dd21c7ed0347_29 (e : Evidence) (f : String → Fact) :
    ((review check_dd21c7ed0347_29 e).1 = .recorded ↔
      check_dd21c7ed0347_29.verbs ≠ [] ∧ e.scope check_dd21c7ed0347_29.context = .yes ∧
      e.sameSubject check_dd21c7ed0347_29.subject = .yes ∧
      ∀ v ∈ check_dd21c7ed0347_29.verbs, e.measure v check_dd21c7ed0347_29.subject = .yes) ∧
    review check_dd21c7ed0347_29 {e with outcome := f} = ((review check_dd21c7ed0347_29 e).1, f check_dd21c7ed0347_29.subject) :=
  ⟨recorded_iff check_dd21c7ed0347_29 e, outcome_independent check_dd21c7ed0347_29 e f⟩
example : tests check_dd21c7ed0347_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十八条（节选）　上级国家机关从政策和资金上支持和帮助民族自治地方少数民族文化事业发展，加强博物馆、图书馆、文化馆、文化站等文化基础设施建设，支持和帮助民族自治地方发展文学艺术、新闻出版、广播影视等事业，重点扶持具有民族形式和民族特点的公益性文化事业，加强民族自治地方的公共文化服务体系建设，培育和发展民族文化产业。
地方治理明确措施的记录
-/
def check_3c5c2a096c79_28 : Rule :=
  ⟨"上级国家机关从政策和资金上支持和帮助民族自治地方少数民族文化事业发展，", ["加强"], "博物馆、图书馆、文化馆、文化站等文化基础设施建设"⟩
theorem rule_3c5c2a096c79_28 (e : Evidence) (f : String → Fact) :
    ((review check_3c5c2a096c79_28 e).1 = .recorded ↔
      check_3c5c2a096c79_28.verbs ≠ [] ∧ e.scope check_3c5c2a096c79_28.context = .yes ∧
      e.sameSubject check_3c5c2a096c79_28.subject = .yes ∧
      ∀ v ∈ check_3c5c2a096c79_28.verbs, e.measure v check_3c5c2a096c79_28.subject = .yes) ∧
    review check_3c5c2a096c79_28 {e with outcome := f} = ((review check_3c5c2a096c79_28 e).1, f check_3c5c2a096c79_28.subject) :=
  ⟨recorded_iff check_3c5c2a096c79_28 e, outcome_independent check_3c5c2a096c79_28 e f⟩
example : tests check_3c5c2a096c79_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三条（节选）　开发区是产业发展的集中区、吸引外来投资的聚集区、体制创新和科技引领的先导区，有明确的产业发展规划，采取特殊政策措施，集中人力、物力、财力进行开发建设的经济发展区域。
地方治理明确措施的记录
-/
def check_0a3fa4418af9_3 : Rule :=
  ⟨"开发区是产业发展的集中区、吸引外来投资的聚集区、体制创新和科技引领的先导区，有明确的产业发展规划，", ["采取"], "特殊政策措施"⟩
theorem rule_0a3fa4418af9_3 (e : Evidence) (f : String → Fact) :
    ((review check_0a3fa4418af9_3 e).1 = .recorded ↔
      check_0a3fa4418af9_3.verbs ≠ [] ∧ e.scope check_0a3fa4418af9_3.context = .yes ∧
      e.sameSubject check_0a3fa4418af9_3.subject = .yes ∧
      ∀ v ∈ check_0a3fa4418af9_3.verbs, e.measure v check_0a3fa4418af9_3.subject = .yes) ∧
    review check_0a3fa4418af9_3 {e with outcome := f} = ((review check_0a3fa4418af9_3 e).1, f check_0a3fa4418af9_3.subject) :=
  ⟨recorded_iff check_0a3fa4418af9_3 e, outcome_independent check_0a3fa4418af9_3 e f⟩
example : tests check_0a3fa4418af9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十一条（节选）　依法保护数据处理者对依法依规持有的数据进行自主管控的权益。
地方治理明确措施的记录
-/
def check_10153274ecca_21 : Rule :=
  ⟨"依法", ["保护"], "数据处理者对依法依规持有的数据进行自主管控的权益"⟩
theorem rule_10153274ecca_21 (e : Evidence) (f : String → Fact) :
    ((review check_10153274ecca_21 e).1 = .recorded ↔
      check_10153274ecca_21.verbs ≠ [] ∧ e.scope check_10153274ecca_21.context = .yes ∧
      e.sameSubject check_10153274ecca_21.subject = .yes ∧
      ∀ v ∈ check_10153274ecca_21.verbs, e.measure v check_10153274ecca_21.subject = .yes) ∧
    review check_10153274ecca_21 {e with outcome := f} = ((review check_10153274ecca_21 e).1, f check_10153274ecca_21.subject) :=
  ⟨recorded_iff check_10153274ecca_21 e, outcome_independent check_10153274ecca_21 e f⟩
example : tests check_10153274ecca_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十三条（节选）　依法保护数据处理者经加工、分析等形成数据、数据产品和服务的经营权，依法规范数据处理者许可他人使用数据、数据产品和服务的权利，促进数据要素流通复用。
地方治理明确措施的记录
-/
def check_10153274ecca_23 : Rule :=
  ⟨"依法", ["保护"], "数据处理者经加工、分析等形成数据、数据产品和服务的经营权"⟩
theorem rule_10153274ecca_23 (e : Evidence) (f : String → Fact) :
    ((review check_10153274ecca_23 e).1 = .recorded ↔
      check_10153274ecca_23.verbs ≠ [] ∧ e.scope check_10153274ecca_23.context = .yes ∧
      e.sameSubject check_10153274ecca_23.subject = .yes ∧
      ∀ v ∈ check_10153274ecca_23.verbs, e.measure v check_10153274ecca_23.subject = .yes) ∧
    review check_10153274ecca_23 {e with outcome := f} = ((review check_10153274ecca_23 e).1, f check_10153274ecca_23.subject) :=
  ⟨recorded_iff check_10153274ecca_23 e, outcome_independent check_10153274ecca_23 e f⟩
example : tests check_10153274ecca_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十二条（节选）　充分利用中国国际大数据产业博览会等平台，促进对外交流合作，营造全社会积极参与数据要素市场建设的良好氛围，培育壮大数据产业生态。
地方治理明确措施的记录
-/
def check_10153274ecca_32 : Rule :=
  ⟨"充分利用中国国际大数据产业博览会等平台，促进对外交流合作，营造全社会积极参与数据要素市场建设的良好氛围，", ["培育"], "壮大数据产业生态"⟩
theorem rule_10153274ecca_32 (e : Evidence) (f : String → Fact) :
    ((review check_10153274ecca_32 e).1 = .recorded ↔
      check_10153274ecca_32.verbs ≠ [] ∧ e.scope check_10153274ecca_32.context = .yes ∧
      e.sameSubject check_10153274ecca_32.subject = .yes ∧
      ∀ v ∈ check_10153274ecca_32.verbs, e.measure v check_10153274ecca_32.subject = .yes) ∧
    review check_10153274ecca_32 {e with outcome := f} = ((review check_10153274ecca_32 e).1, f check_10153274ecca_32.subject) :=
  ⟨recorded_iff check_10153274ecca_32 e, outcome_independent check_10153274ecca_32 e f⟩
example : tests check_10153274ecca_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七十一条（节选）　本省对留守未成年人和孤儿、流浪乞讨未成年人、事实无人抚养未成年人、残疾未成年人、重病未成年人等困境未成年人实行特殊保护。
地方治理明确措施的记录
-/
def check_89d8fa268aac_71 : Rule :=
  ⟨"本省对留守未成年人和孤儿、流浪乞讨未成年人、事实无人抚养未成年人、残疾未成年人、重病未成年人等困境未成年人", ["实行"], "特殊保护"⟩
theorem rule_89d8fa268aac_71 (e : Evidence) (f : String → Fact) :
    ((review check_89d8fa268aac_71 e).1 = .recorded ↔
      check_89d8fa268aac_71.verbs ≠ [] ∧ e.scope check_89d8fa268aac_71.context = .yes ∧
      e.sameSubject check_89d8fa268aac_71.subject = .yes ∧
      ∀ v ∈ check_89d8fa268aac_71.verbs, e.measure v check_89d8fa268aac_71.subject = .yes) ∧
    review check_89d8fa268aac_71 {e with outcome := f} = ((review check_89d8fa268aac_71 e).1, f check_89d8fa268aac_71.subject) :=
  ⟨recorded_iff check_89d8fa268aac_71 e, outcome_independent check_89d8fa268aac_71 e f⟩
example : tests check_89d8fa268aac_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第六条（节选）　各级残疾人联合会代表残疾人共同利益，维护残疾人合法权益，团结、引导、帮助残疾人，为残疾人服务；
地方治理明确措施的记录
-/
def check_0cb752a9e8f6_6 : Rule :=
  ⟨"各级残疾人联合会代表残疾人共同利益，", ["维护"], "残疾人合法权益"⟩
theorem rule_0cb752a9e8f6_6 (e : Evidence) (f : String → Fact) :
    ((review check_0cb752a9e8f6_6 e).1 = .recorded ↔
      check_0cb752a9e8f6_6.verbs ≠ [] ∧ e.scope check_0cb752a9e8f6_6.context = .yes ∧
      e.sameSubject check_0cb752a9e8f6_6.subject = .yes ∧
      ∀ v ∈ check_0cb752a9e8f6_6.verbs, e.measure v check_0cb752a9e8f6_6.subject = .yes) ∧
    review check_0cb752a9e8f6_6 {e with outcome := f} = ((review check_0cb752a9e8f6_6 e).1, f check_0cb752a9e8f6_6.subject) :=
  ⟨recorded_iff check_0cb752a9e8f6_6 e, outcome_independent check_0cb752a9e8f6_6 e f⟩
example : tests check_0cb752a9e8f6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第二十三条（节选）　机场管理机构统一协调管理机场的运营，依法履行管理职能，维护机场的正常秩序，采取措施保障旅客、货主、航空运输企业及其他驻场单位的合法权益。
地方治理明确措施的记录
-/
def check_c16980c9bd82_23 : Rule :=
  ⟨"机场管理机构统一", ["协调"], "管理机场的运营"⟩
theorem rule_c16980c9bd82_23 (e : Evidence) (f : String → Fact) :
    ((review check_c16980c9bd82_23 e).1 = .recorded ↔
      check_c16980c9bd82_23.verbs ≠ [] ∧ e.scope check_c16980c9bd82_23.context = .yes ∧
      e.sameSubject check_c16980c9bd82_23.subject = .yes ∧
      ∀ v ∈ check_c16980c9bd82_23.verbs, e.measure v check_c16980c9bd82_23.subject = .yes) ∧
    review check_c16980c9bd82_23 {e with outcome := f} = ((review check_c16980c9bd82_23 e).1, f check_c16980c9bd82_23.subject) :=
  ⟨recorded_iff check_c16980c9bd82_23 e, outcome_independent check_c16980c9bd82_23 e f⟩
example : tests check_c16980c9bd82_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十一条（节选）　本省江河、湖泊、水库全面实行河（湖）长制，各级河（湖）长对其所负责的江河、湖泊、水库的水环境质量负责，按照规定完成水环境保护年度目标任务。
地方治理明确措施的记录
-/
def check_065fd24002b8_61 : Rule :=
  ⟨"本省江河、湖泊、水库全面", ["实行"], "河（湖）长制"⟩
theorem rule_065fd24002b8_61 (e : Evidence) (f : String → Fact) :
    ((review check_065fd24002b8_61 e).1 = .recorded ↔
      check_065fd24002b8_61.verbs ≠ [] ∧ e.scope check_065fd24002b8_61.context = .yes ∧
      e.sameSubject check_065fd24002b8_61.subject = .yes ∧
      ∀ v ∈ check_065fd24002b8_61.verbs, e.measure v check_065fd24002b8_61.subject = .yes) ∧
    review check_065fd24002b8_61 {e with outcome := f} = ((review check_065fd24002b8_61 e).1, f check_065fd24002b8_61.subject) :=
  ⟨recorded_iff check_065fd24002b8_61 e, outcome_independent check_065fd24002b8_61 e f⟩
example : tests check_065fd24002b8_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十九条（节选）　各级河（湖）长是落实河（湖）长制的第一责任人，负责组织实施一河（湖）一策方案，协调解决河湖管理保护工作中的重大问题，推动建立区域间、部门间协调机制，组织对下级河（湖）长和有关责任部门进行督促检查、绩效考核。
地方治理明确措施的记录
-/
def check_e26f067e61cc_39 : Rule :=
  ⟨"各级河（湖）长是落实河（湖）长制的第一责任人，负责", ["组织实施"], "一河（湖）一策方案"⟩
theorem rule_e26f067e61cc_39 (e : Evidence) (f : String → Fact) :
    ((review check_e26f067e61cc_39 e).1 = .recorded ↔
      check_e26f067e61cc_39.verbs ≠ [] ∧ e.scope check_e26f067e61cc_39.context = .yes ∧
      e.sameSubject check_e26f067e61cc_39.subject = .yes ∧
      ∀ v ∈ check_e26f067e61cc_39.verbs, e.measure v check_e26f067e61cc_39.subject = .yes) ∧
    review check_e26f067e61cc_39 {e with outcome := f} = ((review check_e26f067e61cc_39 e).1, f check_e26f067e61cc_39.subject) :=
  ⟨recorded_iff check_e26f067e61cc_39 e, outcome_independent check_e26f067e61cc_39 e f⟩
example : tests check_e26f067e61cc_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第五条（节选）　省人民政府能源主管部门和市州、县级人民政府确定的部门（以下统称管道保护主管部门）负责本行政区域的管道保护工作，协调处理本行政区域管道保护的重大问题，指导、监督有关单位履行管道保护义务，依法查处危害管道安全的违法行为。
地方治理明确措施的记录
-/
def check_6e85c9b5517a_5 : Rule :=
  ⟨"省人民政府能源主管部门和市州、县级人民政府确定的部门（以下统称管道保护主管部门）负责本行政区域的管道保护工作，", ["协调"], "处理本行政区域管道保护的重大问题"⟩
theorem rule_6e85c9b5517a_5 (e : Evidence) (f : String → Fact) :
    ((review check_6e85c9b5517a_5 e).1 = .recorded ↔
      check_6e85c9b5517a_5.verbs ≠ [] ∧ e.scope check_6e85c9b5517a_5.context = .yes ∧
      e.sameSubject check_6e85c9b5517a_5.subject = .yes ∧
      ∀ v ∈ check_6e85c9b5517a_5.verbs, e.measure v check_6e85c9b5517a_5.subject = .yes) ∧
    review check_6e85c9b5517a_5 {e with outcome := f} = ((review check_6e85c9b5517a_5 e).1, f check_6e85c9b5517a_5.subject) :=
  ⟨recorded_iff check_6e85c9b5517a_5 e, outcome_independent check_6e85c9b5517a_5 e f⟩
example : tests check_6e85c9b5517a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第八条（节选）　科学技术协会组织、指导开展群众性、社会性、经常性的科普活动，承担政府委托的科普工作，协助政府制定科普工作规划，为政府科普工作决策提供建议。
地方治理明确措施的记录
-/
def check_6256590e2fc5_8 : Rule :=
  ⟨"科学技术协会组织、指导开展群众性、社会性、经常性的科普活动，承担政府委托的科普工作，协助政府", ["制定"], "科普工作规划"⟩
theorem rule_6256590e2fc5_8 (e : Evidence) (f : String → Fact) :
    ((review check_6256590e2fc5_8 e).1 = .recorded ↔
      check_6256590e2fc5_8.verbs ≠ [] ∧ e.scope check_6256590e2fc5_8.context = .yes ∧
      e.sameSubject check_6256590e2fc5_8.subject = .yes ∧
      ∀ v ∈ check_6256590e2fc5_8.verbs, e.measure v check_6256590e2fc5_8.subject = .yes) ∧
    review check_6256590e2fc5_8 {e with outcome := f} = ((review check_6256590e2fc5_8 e).1, f check_6256590e2fc5_8.subject) :=
  ⟨recorded_iff check_6256590e2fc5_8 e, outcome_independent check_6256590e2fc5_8 e f⟩
example : tests check_6256590e2fc5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十三条（节选）　为抵御科研、创新、科技成果转化和高新技术产业化中的风险，鼓励建立科技风险基金。
鼓励和支持措施的记录
-/
def check_4f9d5559754f_13 : Rule :=
  ⟨"为抵御科研、创新、科技成果转化和高新技术产业化中的风险，", ["鼓励"], "建立科技风险基金"⟩
theorem rule_4f9d5559754f_13 (e : Evidence) (f : String → Fact) :
    ((review check_4f9d5559754f_13 e).1 = .recorded ↔
      check_4f9d5559754f_13.verbs ≠ [] ∧ e.scope check_4f9d5559754f_13.context = .yes ∧
      e.sameSubject check_4f9d5559754f_13.subject = .yes ∧
      ∀ v ∈ check_4f9d5559754f_13.verbs, e.measure v check_4f9d5559754f_13.subject = .yes) ∧
    review check_4f9d5559754f_13 {e with outcome := f} = ((review check_4f9d5559754f_13 e).1, f check_4f9d5559754f_13.subject) :=
  ⟨recorded_iff check_4f9d5559754f_13 e, outcome_independent check_4f9d5559754f_13 e f⟩
example : tests check_4f9d5559754f_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第七条（节选）　省人民政府通过财政转移支付等方式，建立健全对位于两湖饮用水水源保护区区域和两湖上游地区的水环境生态保护补偿机制。
地方治理明确措施的记录
-/
def check_cc8208665eda_7 : Rule :=
  ⟨"省人民政府通过财政转移支付等方式，", ["建立"], "健全对位于两湖饮用水水源保护区区域和两湖上游地区的水环境生态保护补偿机制"⟩
theorem rule_cc8208665eda_7 (e : Evidence) (f : String → Fact) :
    ((review check_cc8208665eda_7 e).1 = .recorded ↔
      check_cc8208665eda_7.verbs ≠ [] ∧ e.scope check_cc8208665eda_7.context = .yes ∧
      e.sameSubject check_cc8208665eda_7.subject = .yes ∧
      ∀ v ∈ check_cc8208665eda_7.verbs, e.measure v check_cc8208665eda_7.subject = .yes) ∧
    review check_cc8208665eda_7 {e with outcome := f} = ((review check_cc8208665eda_7 e).1, f check_cc8208665eda_7.subject) :=
  ⟨recorded_iff check_cc8208665eda_7 e, outcome_independent check_cc8208665eda_7 e f⟩
example : tests check_cc8208665eda_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六十八条（节选）　本省与邻省建立健全赤水河流域生态环境、资源、水文、气象、航运、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测站点的统筹布局和联合监测，提高监测能力，实现信息共享。
地方治理明确措施的记录
-/
def check_346715be7abf_68 : Rule :=
  ⟨"本省与邻省建立健全赤水河流域生态环境、资源、水文、气象、航运、自然灾害等监测网络体系和信息共享系统，", ["加强"], "水质、水量等监测站点的统筹布局和联合监测"⟩
theorem rule_346715be7abf_68 (e : Evidence) (f : String → Fact) :
    ((review check_346715be7abf_68 e).1 = .recorded ↔
      check_346715be7abf_68.verbs ≠ [] ∧ e.scope check_346715be7abf_68.context = .yes ∧
      e.sameSubject check_346715be7abf_68.subject = .yes ∧
      ∀ v ∈ check_346715be7abf_68.verbs, e.measure v check_346715be7abf_68.subject = .yes) ∧
    review check_346715be7abf_68 {e with outcome := f} = ((review check_346715be7abf_68 e).1, f check_346715be7abf_68.subject) :=
  ⟨recorded_iff check_346715be7abf_68 e, outcome_independent check_346715be7abf_68 e f⟩
example : tests check_346715be7abf_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第七条（节选）　省人民政府长征国家文化公园主管部门定期对长征国家文化公园文物、建设项目等状况开展调查，建立资源基础数据库，并向社会公布。
地方治理明确措施的记录
-/
def check_19b0f537fac5_7 : Rule :=
  ⟨"省人民政府长征国家文化公园主管部门定期对长征国家文化公园文物、建设项目等状况开展调查，", ["建立"], "资源基础数据库"⟩
theorem rule_19b0f537fac5_7 (e : Evidence) (f : String → Fact) :
    ((review check_19b0f537fac5_7 e).1 = .recorded ↔
      check_19b0f537fac5_7.verbs ≠ [] ∧ e.scope check_19b0f537fac5_7.context = .yes ∧
      e.sameSubject check_19b0f537fac5_7.subject = .yes ∧
      ∀ v ∈ check_19b0f537fac5_7.verbs, e.measure v check_19b0f537fac5_7.subject = .yes) ∧
    review check_19b0f537fac5_7 {e with outcome := f} = ((review check_19b0f537fac5_7 e).1, f check_19b0f537fac5_7.subject) :=
  ⟨recorded_iff check_19b0f537fac5_7 e, outcome_independent check_19b0f537fac5_7 e f⟩
example : tests check_19b0f537fac5_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
