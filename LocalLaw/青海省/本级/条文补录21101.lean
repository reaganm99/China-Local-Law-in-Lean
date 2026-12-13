import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十四条（节选）　通过省人大常委会代表资格审查委员会、特定问题调查委员会组成人员，采取合并表决的方式进行。
地方治理明确措施的记录
-/
def check_68dd06430c95_34 : Rule :=
  ⟨"通过省人大常委会代表资格审查委员会、特定问题调查委员会组成人员，", ["采取"], "合并表决的方式进行"⟩
theorem rule_68dd06430c95_34 (e : Evidence) (f : String → Fact) :
    ((review check_68dd06430c95_34 e).1 = .recorded ↔
      check_68dd06430c95_34.verbs ≠ [] ∧ e.scope check_68dd06430c95_34.context = .yes ∧
      e.sameSubject check_68dd06430c95_34.subject = .yes ∧
      ∀ v ∈ check_68dd06430c95_34.verbs, e.measure v check_68dd06430c95_34.subject = .yes) ∧
    review check_68dd06430c95_34 {e with outcome := f} = ((review check_68dd06430c95_34 e).1, f check_68dd06430c95_34.subject) :=
  ⟨recorded_iff check_68dd06430c95_34 e, outcome_independent check_68dd06430c95_34 e f⟩
example : tests check_68dd06430c95_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_e2000a668a9f_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_e2000a668a9f_3 (e : Evidence) (f : String → Fact) :
    ((review check_e2000a668a9f_3 e).1 = .recorded ↔
      check_e2000a668a9f_3.verbs ≠ [] ∧ e.scope check_e2000a668a9f_3.context = .yes ∧
      e.sameSubject check_e2000a668a9f_3.subject = .yes ∧
      ∀ v ∈ check_e2000a668a9f_3.verbs, e.measure v check_e2000a668a9f_3.subject = .yes) ∧
    review check_e2000a668a9f_3 {e with outcome := f} = ((review check_e2000a668a9f_3 e).1, f check_e2000a668a9f_3.subject) :=
  ⟨recorded_iff check_e2000a668a9f_3 e, outcome_independent check_e2000a668a9f_3 e f⟩
example : tests check_e2000a668a9f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十一条（节选）　省人大常委会加强国有资产监督，听取和审议省人民政府关于国有资产管理情况报告工作，要与预算决算审查监督紧密衔接，特别是要与对国有资本经营预算决算、部门预算决算审查监督相结合，逐步实现政府财政、国资等部门向人大预算联网监督系统推送数据，条件具备时与政府综合财务报告监督工作相结合，建立多层次多角度、既相互分工又有机衔接的人大国有资产报告和监督机制。
地方治理明确措施的记录
-/
def check_cf03917619ca_21 : Rule :=
  ⟨"省人大常委会加强国有资产监督，听取和审议省人民政府关于国有资产管理情况报告工作，要与预算决算审查监督紧密衔接，特别是要与对国有资本经营预算决算、部门预算决算审查监督相结合，逐步实现政府财政、国资等部门向人大预算联网监督系统推送数据，条件具备时与政府综合财务报告监督工作相结合，", ["建立"], "多层次多角度、既相互分工又有机衔接的人大国有资产报告和监督机制"⟩
theorem rule_cf03917619ca_21 (e : Evidence) (f : String → Fact) :
    ((review check_cf03917619ca_21 e).1 = .recorded ↔
      check_cf03917619ca_21.verbs ≠ [] ∧ e.scope check_cf03917619ca_21.context = .yes ∧
      e.sameSubject check_cf03917619ca_21.subject = .yes ∧
      ∀ v ∈ check_cf03917619ca_21.verbs, e.measure v check_cf03917619ca_21.subject = .yes) ∧
    review check_cf03917619ca_21 {e with outcome := f} = ((review check_cf03917619ca_21 e).1, f check_cf03917619ca_21.subject) :=
  ⟨recorded_iff check_cf03917619ca_21 e, outcome_independent check_cf03917619ca_21 e f⟩
example : tests check_cf03917619ca_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十四条（节选）　政府相关部门要建立与省人大财政经济委员会的沟通机制，定期举行工作会议，通报进展情况，及时提供有关文件、资料，推进国有资产管理信息互联共享。
地方治理明确措施的记录
-/
def check_cf03917619ca_24 : Rule :=
  ⟨"政府相关部门要建立与省人大财政经济委员会的沟通机制，定期举行工作会议，通报进展情况，及时提供有关文件、资料，", ["推进"], "国有资产管理信息互联共享"⟩
theorem rule_cf03917619ca_24 (e : Evidence) (f : String → Fact) :
    ((review check_cf03917619ca_24 e).1 = .recorded ↔
      check_cf03917619ca_24.verbs ≠ [] ∧ e.scope check_cf03917619ca_24.context = .yes ∧
      e.sameSubject check_cf03917619ca_24.subject = .yes ∧
      ∀ v ∈ check_cf03917619ca_24.verbs, e.measure v check_cf03917619ca_24.subject = .yes) ∧
    review check_cf03917619ca_24 {e with outcome := f} = ((review check_cf03917619ca_24 e).1, f check_cf03917619ca_24.subject) :=
  ⟨recorded_iff check_cf03917619ca_24 e, outcome_independent check_cf03917619ca_24 e f⟩
example : tests check_cf03917619ca_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第六条（节选）　工会对用人单位执行劳动保障法律、法规和规章的情况进行监督，依法维护劳动者的合法权益。
地方治理明确措施的记录
-/
def check_8f6298c8bfef_6 : Rule :=
  ⟨"工会对用人单位执行劳动保障法律、法规和规章的情况进行监督，依法", ["维护"], "劳动者的合法权益"⟩
theorem rule_8f6298c8bfef_6 (e : Evidence) (f : String → Fact) :
    ((review check_8f6298c8bfef_6 e).1 = .recorded ↔
      check_8f6298c8bfef_6.verbs ≠ [] ∧ e.scope check_8f6298c8bfef_6.context = .yes ∧
      e.sameSubject check_8f6298c8bfef_6.subject = .yes ∧
      ∀ v ∈ check_8f6298c8bfef_6.verbs, e.measure v check_8f6298c8bfef_6.subject = .yes) ∧
    review check_8f6298c8bfef_6 {e with outcome := f} = ((review check_8f6298c8bfef_6 e).1, f check_8f6298c8bfef_6.subject) :=
  ⟨recorded_iff check_8f6298c8bfef_6 e, outcome_independent check_8f6298c8bfef_6 e f⟩
example : tests check_8f6298c8bfef_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二条（节选）　青海省各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_3f133be2ef77_2 : Rule :=
  ⟨"青海省各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_3f133be2ef77_2 (e : Evidence) (f : String → Fact) :
    ((review check_3f133be2ef77_2 e).1 = .recorded ↔
      check_3f133be2ef77_2.verbs ≠ [] ∧ e.scope check_3f133be2ef77_2.context = .yes ∧
      e.sameSubject check_3f133be2ef77_2.subject = .yes ∧
      ∀ v ∈ check_3f133be2ef77_2.verbs, e.measure v check_3f133be2ef77_2.subject = .yes) ∧
    review check_3f133be2ef77_2 {e with outcome := f} = ((review check_3f133be2ef77_2 e).1, f check_3f133be2ef77_2.subject) :=
  ⟨recorded_iff check_3f133be2ef77_2 e, outcome_independent check_3f133be2ef77_2 e f⟩
example : tests check_3f133be2ef77_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十三条（节选）　在选区内可以本着便于选民活动的原则，划分若干选民小组，由选民推选组长、副组长，开展选举工作。
地方治理明确措施的记录
-/
def check_3f133be2ef77_13 : Rule :=
  ⟨"在选区内可以本着便于选民活动的原则，划分若干选民小组，由选民推选组长、副组长，", ["开展"], "选举工作"⟩
theorem rule_3f133be2ef77_13 (e : Evidence) (f : String → Fact) :
    ((review check_3f133be2ef77_13 e).1 = .recorded ↔
      check_3f133be2ef77_13.verbs ≠ [] ∧ e.scope check_3f133be2ef77_13.context = .yes ∧
      e.sameSubject check_3f133be2ef77_13.subject = .yes ∧
      ∀ v ∈ check_3f133be2ef77_13.verbs, e.measure v check_3f133be2ef77_13.subject = .yes) ∧
    review check_3f133be2ef77_13 {e with outcome := f} = ((review check_3f133be2ef77_13 e).1, f check_3f133be2ef77_13.subject) :=
  ⟨recorded_iff check_3f133be2ef77_13 e, outcome_independent check_3f133be2ef77_13 e f⟩
example : tests check_3f133be2ef77_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十条（节选）　各级人民政府及其有关部门组织单位和个人在饮用水水源保护区，因地制宜，采取预防保护、自然修复和综合治理措施，配套建设湿地和植物过滤带，积极推广风能、太阳能、沼气等新能源，开展清洁型小流域建设，严格控制使用化肥和农药，减少因水土流失造成的面源污染，保护饮用水水源。
地方治理明确措施的记录
-/
def check_c2d07e3a94ca_20 : Rule :=
  ⟨"各级人民政府及其有关部门组织单位和个人在饮用水水源保护区，因地制宜，", ["采取"], "预防保护、自然修复和综合治理措施"⟩
theorem rule_c2d07e3a94ca_20 (e : Evidence) (f : String → Fact) :
    ((review check_c2d07e3a94ca_20 e).1 = .recorded ↔
      check_c2d07e3a94ca_20.verbs ≠ [] ∧ e.scope check_c2d07e3a94ca_20.context = .yes ∧
      e.sameSubject check_c2d07e3a94ca_20.subject = .yes ∧
      ∀ v ∈ check_c2d07e3a94ca_20.verbs, e.measure v check_c2d07e3a94ca_20.subject = .yes) ∧
    review check_c2d07e3a94ca_20 {e with outcome := f} = ((review check_c2d07e3a94ca_20 e).1, f check_c2d07e3a94ca_20.subject) :=
  ⟨recorded_iff check_c2d07e3a94ca_20 e, outcome_independent check_c2d07e3a94ca_20 e f⟩
example : tests check_c2d07e3a94ca_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十六条（节选）　总河长湖长、责任河长湖长定期或者不定期开展河湖巡查调研活动，动态掌握河湖健康状况，及时发现解决河湖管理和保护中的问题。
地方治理明确措施的记录
-/
def check_64ca5f05315d_16 : Rule :=
  ⟨"总河长湖长、责任河长湖长定期或者不定期", ["开展"], "河湖巡查调研活动"⟩
theorem rule_64ca5f05315d_16 (e : Evidence) (f : String → Fact) :
    ((review check_64ca5f05315d_16 e).1 = .recorded ↔
      check_64ca5f05315d_16.verbs ≠ [] ∧ e.scope check_64ca5f05315d_16.context = .yes ∧
      e.sameSubject check_64ca5f05315d_16.subject = .yes ∧
      ∀ v ∈ check_64ca5f05315d_16.verbs, e.measure v check_64ca5f05315d_16.subject = .yes) ∧
    review check_64ca5f05315d_16 {e with outcome := f} = ((review check_64ca5f05315d_16 e).1, f check_64ca5f05315d_16.subject) :=
  ⟨recorded_iff check_64ca5f05315d_16 e, outcome_independent check_64ca5f05315d_16 e f⟩
example : tests check_64ca5f05315d_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第四条（节选）　各级残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，团结教育残疾人，为残疾人服务，并依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
地方治理明确措施的记录
-/
def check_73df013f4bfe_4 : Rule :=
  ⟨"各级残疾人联合会代表残疾人的共同利益，", ["维护"], "残疾人的合法权益"⟩
theorem rule_73df013f4bfe_4 (e : Evidence) (f : String → Fact) :
    ((review check_73df013f4bfe_4 e).1 = .recorded ↔
      check_73df013f4bfe_4.verbs ≠ [] ∧ e.scope check_73df013f4bfe_4.context = .yes ∧
      e.sameSubject check_73df013f4bfe_4.subject = .yes ∧
      ∀ v ∈ check_73df013f4bfe_4.verbs, e.measure v check_73df013f4bfe_4.subject = .yes) ∧
    review check_73df013f4bfe_4 {e with outcome := f} = ((review check_73df013f4bfe_4 e).1, f check_73df013f4bfe_4.subject) :=
  ⟨recorded_iff check_73df013f4bfe_4 e, outcome_independent check_73df013f4bfe_4 e f⟩
example : tests check_73df013f4bfe_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第八条（节选）　本省加强与其他省、自治区、直辖市的交流合作，推动法律援助服务资源共享、信息互通、法律援助案件异地办理等方面的协作。
地方治理明确措施的记录
-/
def check_b5aace081283_8 : Rule :=
  ⟨"本省加强与其他省、自治区、直辖市的交流合作，", ["推动"], "法律援助服务资源共享、信息互通、法律援助案件异地办理等方面的协作"⟩
theorem rule_b5aace081283_8 (e : Evidence) (f : String → Fact) :
    ((review check_b5aace081283_8 e).1 = .recorded ↔
      check_b5aace081283_8.verbs ≠ [] ∧ e.scope check_b5aace081283_8.context = .yes ∧
      e.sameSubject check_b5aace081283_8.subject = .yes ∧
      ∀ v ∈ check_b5aace081283_8.verbs, e.measure v check_b5aace081283_8.subject = .yes) ∧
    review check_b5aace081283_8 {e with outcome := f} = ((review check_b5aace081283_8 e).1, f check_b5aace081283_8.subject) :=
  ⟨recorded_iff check_b5aace081283_8 e, outcome_independent check_b5aace081283_8 e f⟩
example : tests check_b5aace081283_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十三条（节选）　省人民政府科学编制碳达峰、碳中和行动方案，制定年度实施计划，加快推动工业、交通、建筑等重点领域绿色低碳转型发展。
地方治理明确措施的记录
-/
def check_d11045ed66cf_43 : Rule :=
  ⟨"省人民政府科学编制碳达峰、碳中和行动方案，", ["制定"], "年度实施计划"⟩
theorem rule_d11045ed66cf_43 (e : Evidence) (f : String → Fact) :
    ((review check_d11045ed66cf_43 e).1 = .recorded ↔
      check_d11045ed66cf_43.verbs ≠ [] ∧ e.scope check_d11045ed66cf_43.context = .yes ∧
      e.sameSubject check_d11045ed66cf_43.subject = .yes ∧
      ∀ v ∈ check_d11045ed66cf_43.verbs, e.measure v check_d11045ed66cf_43.subject = .yes) ∧
    review check_d11045ed66cf_43 {e with outcome := f} = ((review check_d11045ed66cf_43 e).1, f check_d11045ed66cf_43.subject) :=
  ⟨recorded_iff check_d11045ed66cf_43 e, outcome_independent check_d11045ed66cf_43 e f⟩
example : tests check_d11045ed66cf_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十三条（节选）　科协开展国内外民间学术交流活动，发展同国际科学技术组织、境外学术团体及科学技术界人士的科学技术合作与友好交往。
地方治理明确措施的记录
-/
def check_9bed4676d564_13 : Rule :=
  ⟨"科协开展国内外民间学术交流活动，", ["发展"], "同国际科学技术组织、境外学术团体及科学技术界人士的科学技术合作与友好交往"⟩
theorem rule_9bed4676d564_13 (e : Evidence) (f : String → Fact) :
    ((review check_9bed4676d564_13 e).1 = .recorded ↔
      check_9bed4676d564_13.verbs ≠ [] ∧ e.scope check_9bed4676d564_13.context = .yes ∧
      e.sameSubject check_9bed4676d564_13.subject = .yes ∧
      ∀ v ∈ check_9bed4676d564_13.verbs, e.measure v check_9bed4676d564_13.subject = .yes) ∧
    review check_9bed4676d564_13 {e with outcome := f} = ((review check_9bed4676d564_13 e).1, f check_9bed4676d564_13.subject) :=
  ⟨recorded_iff check_9bed4676d564_13 e, outcome_independent check_9bed4676d564_13 e f⟩
example : tests check_9bed4676d564_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十五条（节选）　科协促进学会与企业的协作，指导和扶持企业科协组织开展科学技术活动，促进企业开发新产品、新技术、新工艺、新材料，提高产品质量和科学技术含量，推动企业科学技术进步。
地方治理明确措施的记录
-/
def check_9bed4676d564_15 : Rule :=
  ⟨"科协促进学会与企业的协作，指导和扶持企业科协组织开展科学技术活动，", ["促进"], "企业开发新产品、新技术、新工艺、新材料"⟩
theorem rule_9bed4676d564_15 (e : Evidence) (f : String → Fact) :
    ((review check_9bed4676d564_15 e).1 = .recorded ↔
      check_9bed4676d564_15.verbs ≠ [] ∧ e.scope check_9bed4676d564_15.context = .yes ∧
      e.sameSubject check_9bed4676d564_15.subject = .yes ∧
      ∀ v ∈ check_9bed4676d564_15.verbs, e.measure v check_9bed4676d564_15.subject = .yes) ∧
    review check_9bed4676d564_15 {e with outcome := f} = ((review check_9bed4676d564_15 e).1, f check_9bed4676d564_15.subject) :=
  ⟨recorded_iff check_9bed4676d564_15 e, outcome_independent check_9bed4676d564_15 e f⟩
example : tests check_9bed4676d564_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十七条（节选）　行政机构的编制实行总量控制，按照精干的原则，依据职能配置和职位分类合理确定。
地方治理明确措施的记录
-/
def check_889904a46535_17 : Rule :=
  ⟨"行政机构的编制", ["实行"], "总量控制"⟩
theorem rule_889904a46535_17 (e : Evidence) (f : String → Fact) :
    ((review check_889904a46535_17 e).1 = .recorded ↔
      check_889904a46535_17.verbs ≠ [] ∧ e.scope check_889904a46535_17.context = .yes ∧
      e.sameSubject check_889904a46535_17.subject = .yes ∧
      ∀ v ∈ check_889904a46535_17.verbs, e.measure v check_889904a46535_17.subject = .yes) ∧
    review check_889904a46535_17 {e with outcome := f} = ((review check_889904a46535_17 e).1, f check_889904a46535_17.subject) :=
  ⟨recorded_iff check_889904a46535_17 e, outcome_independent check_889904a46535_17 e f⟩
example : tests check_889904a46535_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三条（节选）　防震减灾工作以最大限度地减轻地震灾害损失为目标，实行预防为主、防御与救助相结合的方针，遵循政府主导、统筹规划、社会协同、公众参与的原则。
方针原则的适用记录
-/
def check_53400582515a_3 : Rule :=
  ⟨"防震减灾工作以最大限度地减轻地震灾害损失为目标，实行预防为主、防御与救助相结合的方针，", ["遵循"], "政府主导、统筹规划、社会协同、公众参与的原则"⟩
theorem rule_53400582515a_3 (e : Evidence) (f : String → Fact) :
    ((review check_53400582515a_3 e).1 = .recorded ↔
      check_53400582515a_3.verbs ≠ [] ∧ e.scope check_53400582515a_3.context = .yes ∧
      e.sameSubject check_53400582515a_3.subject = .yes ∧
      ∀ v ∈ check_53400582515a_3.verbs, e.measure v check_53400582515a_3.subject = .yes) ∧
    review check_53400582515a_3 {e with outcome := f} = ((review check_53400582515a_3 e).1, f check_53400582515a_3.subject) :=
  ⟨recorded_iff check_53400582515a_3 e, outcome_independent check_53400582515a_3 e f⟩
example : tests check_53400582515a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
