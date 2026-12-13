import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第七条（节选）　人大街道工委主任主持人大街道工委的日常工作，组织制定年度工作计划，组织实施人大街道工委会议议定的事项。
地方治理明确措施的记录
-/
def check_0a8363e350aa_7 : Rule :=
  ⟨"人大街道工委主任主持人大街道工委的日常工作，组织制定年度工作计划，", ["组织实施"], "人大街道工委会议议定的事项"⟩
theorem rule_0a8363e350aa_7 (e : Evidence) (f : String → Fact) :
    ((review check_0a8363e350aa_7 e).1 = .recorded ↔
      check_0a8363e350aa_7.verbs ≠ [] ∧ e.scope check_0a8363e350aa_7.context = .yes ∧
      e.sameSubject check_0a8363e350aa_7.subject = .yes ∧
      ∀ v ∈ check_0a8363e350aa_7.verbs, e.measure v check_0a8363e350aa_7.subject = .yes) ∧
    review check_0a8363e350aa_7 {e with outcome := f} = ((review check_0a8363e350aa_7 e).1, f check_0a8363e350aa_7.subject) :=
  ⟨recorded_iff check_0a8363e350aa_7 e, outcome_independent check_0a8363e350aa_7 e f⟩
example : tests check_0a8363e350aa_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第三十八条（节选）　在常住人口较少、居住分散的行政村，采取设立中心卫生室、与相邻行政村联合设置村卫生室或者开展巡回医疗的方式，为村民提供便捷的医疗卫生服务。
地方治理明确措施的记录
-/
def check_49e682f66b74_38 : Rule :=
  ⟨"在常住人口较少、居住分散的行政村，", ["采取"], "设立中心卫生室、与相邻行政村联合设置村卫生室或者开展巡回医疗的方式"⟩
theorem rule_49e682f66b74_38 (e : Evidence) (f : String → Fact) :
    ((review check_49e682f66b74_38 e).1 = .recorded ↔
      check_49e682f66b74_38.verbs ≠ [] ∧ e.scope check_49e682f66b74_38.context = .yes ∧
      e.sameSubject check_49e682f66b74_38.subject = .yes ∧
      ∀ v ∈ check_49e682f66b74_38.verbs, e.measure v check_49e682f66b74_38.subject = .yes) ∧
    review check_49e682f66b74_38 {e with outcome := f} = ((review check_49e682f66b74_38 e).1, f check_49e682f66b74_38.subject) :=
  ⟨recorded_iff check_49e682f66b74_38 e, outcome_independent check_49e682f66b74_38 e f⟩
example : tests check_49e682f66b74_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_b7c33371cae0_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_b7c33371cae0_3 (e : Evidence) (f : String → Fact) :
    ((review check_b7c33371cae0_3 e).1 = .recorded ↔
      check_b7c33371cae0_3.verbs ≠ [] ∧ e.scope check_b7c33371cae0_3.context = .yes ∧
      e.sameSubject check_b7c33371cae0_3.subject = .yes ∧
      ∀ v ∈ check_b7c33371cae0_3.verbs, e.measure v check_b7c33371cae0_3.subject = .yes) ∧
    review check_b7c33371cae0_3 {e with outcome := f} = ((review check_b7c33371cae0_3 e).1, f check_b7c33371cae0_3.subject) :=
  ⟨recorded_iff check_b7c33371cae0_3 e, outcome_independent check_b7c33371cae0_3 e f⟩
example : tests check_b7c33371cae0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十六条（节选）　培育、发展信息技术转让和知识产权交易市场，促进信息技术成果转化。
地方治理明确措施的记录
-/
def check_5116096802ad_26 : Rule :=
  ⟨"培育、发展信息技术转让和知识产权交易市场，", ["促进"], "信息技术成果转化"⟩
theorem rule_5116096802ad_26 (e : Evidence) (f : String → Fact) :
    ((review check_5116096802ad_26 e).1 = .recorded ↔
      check_5116096802ad_26.verbs ≠ [] ∧ e.scope check_5116096802ad_26.context = .yes ∧
      e.sameSubject check_5116096802ad_26.subject = .yes ∧
      ∀ v ∈ check_5116096802ad_26.verbs, e.measure v check_5116096802ad_26.subject = .yes) ∧
    review check_5116096802ad_26 {e with outcome := f} = ((review check_5116096802ad_26 e).1, f check_5116096802ad_26.subject) :=
  ⟨recorded_iff check_5116096802ad_26 e, outcome_independent check_5116096802ad_26 e f⟩
example : tests check_5116096802ad_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第三条（节选）　哲学社会科学普及，坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持政府主导、社会支持、全民参与、服务大众的原则。
方针原则的适用记录
-/
def check_2ea40d7bdc68_3 : Rule :=
  ⟨"哲学社会科学普及，坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，", ["坚持"], "政府主导、社会支持、全民参与、服务大众的原则"⟩
theorem rule_2ea40d7bdc68_3 (e : Evidence) (f : String → Fact) :
    ((review check_2ea40d7bdc68_3 e).1 = .recorded ↔
      check_2ea40d7bdc68_3.verbs ≠ [] ∧ e.scope check_2ea40d7bdc68_3.context = .yes ∧
      e.sameSubject check_2ea40d7bdc68_3.subject = .yes ∧
      ∀ v ∈ check_2ea40d7bdc68_3.verbs, e.measure v check_2ea40d7bdc68_3.subject = .yes) ∧
    review check_2ea40d7bdc68_3 {e with outcome := f} = ((review check_2ea40d7bdc68_3 e).1, f check_2ea40d7bdc68_3.subject) :=
  ⟨recorded_iff check_2ea40d7bdc68_3 e, outcome_independent check_2ea40d7bdc68_3 e f⟩
example : tests check_2ea40d7bdc68_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十条（节选）　学校及其他教育机构的教师，广播电视播出机构的播音员、节目主持人和影视话剧演员，实行持普通话等级证书上岗制度。
地方治理明确措施的记录
-/
def check_9d43749ef6bb_20 : Rule :=
  ⟨"学校及其他教育机构的教师，广播电视播出机构的播音员、节目主持人和影视话剧演员，", ["实行"], "持普通话等级证书上岗制度"⟩
theorem rule_9d43749ef6bb_20 (e : Evidence) (f : String → Fact) :
    ((review check_9d43749ef6bb_20 e).1 = .recorded ↔
      check_9d43749ef6bb_20.verbs ≠ [] ∧ e.scope check_9d43749ef6bb_20.context = .yes ∧
      e.sameSubject check_9d43749ef6bb_20.subject = .yes ∧
      ∀ v ∈ check_9d43749ef6bb_20.verbs, e.measure v check_9d43749ef6bb_20.subject = .yes) ∧
    review check_9d43749ef6bb_20 {e with outcome := f} = ((review check_9d43749ef6bb_20 e).1, f check_9d43749ef6bb_20.subject) :=
  ⟨recorded_iff check_9d43749ef6bb_20 e, outcome_independent check_9d43749ef6bb_20 e f⟩
example : tests check_9d43749ef6bb_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二条（节选）　工会代表职工的利益，依法维护职工的合法权益。
地方治理明确措施的记录
-/
def check_d71271ee31c6_2 : Rule :=
  ⟨"工会代表职工的利益，依法", ["维护"], "职工的合法权益"⟩
theorem rule_d71271ee31c6_2 (e : Evidence) (f : String → Fact) :
    ((review check_d71271ee31c6_2 e).1 = .recorded ↔
      check_d71271ee31c6_2.verbs ≠ [] ∧ e.scope check_d71271ee31c6_2.context = .yes ∧
      e.sameSubject check_d71271ee31c6_2.subject = .yes ∧
      ∀ v ∈ check_d71271ee31c6_2.verbs, e.measure v check_d71271ee31c6_2.subject = .yes) ∧
    review check_d71271ee31c6_2 {e with outcome := f} = ((review check_d71271ee31c6_2 e).1, f check_d71271ee31c6_2.subject) :=
  ⟨recorded_iff check_d71271ee31c6_2 e, outcome_independent check_d71271ee31c6_2 e f⟩
example : tests check_d71271ee31c6_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织按照有关规定可以通过报纸、刊物、图书、音像制品、电子出版物、电台、电视台、互联网、新媒体平台等渠道，采取刊印、陈列、展览、宣读、播放、网络传播等方式向社会公布档案。
地方治理明确措施的记录
-/
def check_41982529919a_24 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织按照有关规定可以通过报纸、刊物、图书、音像制品、电子出版物、电台、电视台、互联网、新媒体平台等渠道，", ["采取"], "刊印、陈列、展览、宣读、播放、网络传播等方式向社会公布档案"⟩
theorem rule_41982529919a_24 (e : Evidence) (f : String → Fact) :
    ((review check_41982529919a_24 e).1 = .recorded ↔
      check_41982529919a_24.verbs ≠ [] ∧ e.scope check_41982529919a_24.context = .yes ∧
      e.sameSubject check_41982529919a_24.subject = .yes ∧
      ∀ v ∈ check_41982529919a_24.verbs, e.measure v check_41982529919a_24.subject = .yes) ∧
    review check_41982529919a_24 {e with outcome := f} = ((review check_41982529919a_24 e).1, f check_41982529919a_24.subject) :=
  ⟨recorded_iff check_41982529919a_24 e, outcome_independent check_41982529919a_24 e f⟩
example : tests check_41982529919a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第六条（节选）　各级残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，团结教育残疾人，为残疾人服务，并依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
地方治理明确措施的记录
-/
def check_1f7b732711b3_6 : Rule :=
  ⟨"各级残疾人联合会代表残疾人的共同利益，", ["维护"], "残疾人的合法权益"⟩
theorem rule_1f7b732711b3_6 (e : Evidence) (f : String → Fact) :
    ((review check_1f7b732711b3_6 e).1 = .recorded ↔
      check_1f7b732711b3_6.verbs ≠ [] ∧ e.scope check_1f7b732711b3_6.context = .yes ∧
      e.sameSubject check_1f7b732711b3_6.subject = .yes ∧
      ∀ v ∈ check_1f7b732711b3_6.verbs, e.measure v check_1f7b732711b3_6.subject = .yes) ∧
    review check_1f7b732711b3_6 {e with outcome := f} = ((review check_1f7b732711b3_6 e).1, f check_1f7b732711b3_6.subject) :=
  ⟨recorded_iff check_1f7b732711b3_6 e, outcome_independent check_1f7b732711b3_6 e f⟩
example : tests check_1f7b732711b3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第四条（节选）　各级人民政府应贯彻计划用水、节约用水的方针，保护水源，防止污染，发挥水工程的综合效益。
方针原则的适用记录
-/
def check_3de1d05ccfc0_4 : Rule :=
  ⟨"各级人民政府应", ["贯彻"], "计划用水、节约用水的方针"⟩
theorem rule_3de1d05ccfc0_4 (e : Evidence) (f : String → Fact) :
    ((review check_3de1d05ccfc0_4 e).1 = .recorded ↔
      check_3de1d05ccfc0_4.verbs ≠ [] ∧ e.scope check_3de1d05ccfc0_4.context = .yes ∧
      e.sameSubject check_3de1d05ccfc0_4.subject = .yes ∧
      ∀ v ∈ check_3de1d05ccfc0_4.verbs, e.measure v check_3de1d05ccfc0_4.subject = .yes) ∧
    review check_3de1d05ccfc0_4 {e with outcome := f} = ((review check_3de1d05ccfc0_4 e).1, f check_3de1d05ccfc0_4.subject) :=
  ⟨recorded_iff check_3de1d05ccfc0_4 e, outcome_independent check_3de1d05ccfc0_4 e f⟩
example : tests check_3de1d05ccfc0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第七条（节选）　县级以上人民政府确定的社会信用工作机构在同级人民政府发展改革部门的领导下，具体负责信用信息共享平台的运行、维护和管理等工作，开展信用信息收集共享、应用服务及相关工作。
地方治理明确措施的记录
-/
def check_6a9c7b1d79ed_7 : Rule :=
  ⟨"县级以上人民政府确定的社会信用工作机构在同级人民政府发展改革部门的领导下，具体负责信用信息共享平台的运行、维护和管理等工作，", ["开展"], "信用信息收集共享、应用服务及相关工作"⟩
theorem rule_6a9c7b1d79ed_7 (e : Evidence) (f : String → Fact) :
    ((review check_6a9c7b1d79ed_7 e).1 = .recorded ↔
      check_6a9c7b1d79ed_7.verbs ≠ [] ∧ e.scope check_6a9c7b1d79ed_7.context = .yes ∧
      e.sameSubject check_6a9c7b1d79ed_7.subject = .yes ∧
      ∀ v ∈ check_6a9c7b1d79ed_7.verbs, e.measure v check_6a9c7b1d79ed_7.subject = .yes) ∧
    review check_6a9c7b1d79ed_7 {e with outcome := f} = ((review check_6a9c7b1d79ed_7 e).1, f check_6a9c7b1d79ed_7.subject) :=
  ⟨recorded_iff check_6a9c7b1d79ed_7 e, outcome_independent check_6a9c7b1d79ed_7 e f⟩
example : tests check_6a9c7b1d79ed_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十条（节选）　科协应反映科学技术工作者的意见、建议和要求，维护科学技术工作者的合法权益，为科学技术工作者服务。
地方治理明确措施的记录
-/
def check_07071f8c04c6_10 : Rule :=
  ⟨"科协应反映科学技术工作者的意见、建议和要求，", ["维护"], "科学技术工作者的合法权益"⟩
theorem rule_07071f8c04c6_10 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_10 e).1 = .recorded ↔
      check_07071f8c04c6_10.verbs ≠ [] ∧ e.scope check_07071f8c04c6_10.context = .yes ∧
      e.sameSubject check_07071f8c04c6_10.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_10.verbs, e.measure v check_07071f8c04c6_10.subject = .yes) ∧
    review check_07071f8c04c6_10 {e with outcome := f} = ((review check_07071f8c04c6_10 e).1, f check_07071f8c04c6_10.subject) :=
  ⟨recorded_iff check_07071f8c04c6_10 e, outcome_independent check_07071f8c04c6_10 e f⟩
example : tests check_07071f8c04c6_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十五条（节选）　协助有关部门，开展对科学技术工作者的继续教育和培训工作。
地方治理明确措施的记录
-/
def check_07071f8c04c6_15 : Rule :=
  ⟨"协助有关部门，", ["开展"], "对科学技术工作者的继续教育和培训工作"⟩
theorem rule_07071f8c04c6_15 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_15 e).1 = .recorded ↔
      check_07071f8c04c6_15.verbs ≠ [] ∧ e.scope check_07071f8c04c6_15.context = .yes ∧
      e.sameSubject check_07071f8c04c6_15.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_15.verbs, e.measure v check_07071f8c04c6_15.subject = .yes) ∧
    review check_07071f8c04c6_15 {e with outcome := f} = ((review check_07071f8c04c6_15 e).1, f check_07071f8c04c6_15.subject) :=
  ⟨recorded_iff check_07071f8c04c6_15 e, outcome_independent check_07071f8c04c6_15 e f⟩
example : tests check_07071f8c04c6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十六条（节选）　科协应促进所属学会与企业的协作，指导和扶持企业科协开展科学技术活动，促进企业技术创新，推动企业科学技术进步。
地方治理明确措施的记录
-/
def check_07071f8c04c6_16 : Rule :=
  ⟨"科协应促进所属学会与企业的协作，指导和扶持企业科协开展科学技术活动，", ["促进"], "企业技术创新"⟩
theorem rule_07071f8c04c6_16 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_16 e).1 = .recorded ↔
      check_07071f8c04c6_16.verbs ≠ [] ∧ e.scope check_07071f8c04c6_16.context = .yes ∧
      e.sameSubject check_07071f8c04c6_16.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_16.verbs, e.measure v check_07071f8c04c6_16.subject = .yes) ∧
    review check_07071f8c04c6_16 {e with outcome := f} = ((review check_07071f8c04c6_16 e).1, f check_07071f8c04c6_16.subject) :=
  ⟨recorded_iff check_07071f8c04c6_16 e, outcome_independent check_07071f8c04c6_16 e f⟩
example : tests check_07071f8c04c6_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四条（节选）　预防未成年人犯罪工作，坚持党委领导、政府主导、部门联动、家校尽责、社会协同、公众参与、法治保障、综合治理。
方针原则的适用记录
-/
def check_e2e5ce352c7f_4 : Rule :=
  ⟨"预防未成年人犯罪工作，", ["坚持"], "党委领导、政府主导、部门联动、家校尽责、社会协同、公众参与、法治保障、综合治理"⟩
theorem rule_e2e5ce352c7f_4 (e : Evidence) (f : String → Fact) :
    ((review check_e2e5ce352c7f_4 e).1 = .recorded ↔
      check_e2e5ce352c7f_4.verbs ≠ [] ∧ e.scope check_e2e5ce352c7f_4.context = .yes ∧
      e.sameSubject check_e2e5ce352c7f_4.subject = .yes ∧
      ∀ v ∈ check_e2e5ce352c7f_4.verbs, e.measure v check_e2e5ce352c7f_4.subject = .yes) ∧
    review check_e2e5ce352c7f_4 {e with outcome := f} = ((review check_e2e5ce352c7f_4 e).1, f check_e2e5ce352c7f_4.subject) :=
  ⟨recorded_iff check_e2e5ce352c7f_4 e, outcome_independent check_e2e5ce352c7f_4 e f⟩
example : tests check_e2e5ce352c7f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第三条（节选）　黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
地方治理明确措施的记录
-/
def check_e0ce3311300c_3 : Rule :=
  ⟨"黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，", ["统筹"], "谋划、协同推进的原则"⟩
theorem rule_e0ce3311300c_3 (e : Evidence) (f : String → Fact) :
    ((review check_e0ce3311300c_3 e).1 = .recorded ↔
      check_e0ce3311300c_3.verbs ≠ [] ∧ e.scope check_e0ce3311300c_3.context = .yes ∧
      e.sameSubject check_e0ce3311300c_3.subject = .yes ∧
      ∀ v ∈ check_e0ce3311300c_3.verbs, e.measure v check_e0ce3311300c_3.subject = .yes) ∧
    review check_e0ce3311300c_3 {e with outcome := f} = ((review check_e0ce3311300c_3 e).1, f check_e0ce3311300c_3.subject) :=
  ⟨recorded_iff check_e0ce3311300c_3 e, outcome_independent check_e0ce3311300c_3 e f⟩
example : tests check_e0ce3311300c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
