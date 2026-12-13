import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合省人民代表大会的实践经验，制定本规则。
地方治理明确措施的记录
-/
def check_0b5ffb63b6d9_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合省人民代表大会的实践经验，", ["制定"], "本规则"⟩
theorem rule_0b5ffb63b6d9_1 (e : Evidence) (f : String → Fact) :
    ((review check_0b5ffb63b6d9_1 e).1 = .recorded ↔
      check_0b5ffb63b6d9_1.verbs ≠ [] ∧ e.scope check_0b5ffb63b6d9_1.context = .yes ∧
      e.sameSubject check_0b5ffb63b6d9_1.subject = .yes ∧
      ∀ v ∈ check_0b5ffb63b6d9_1.verbs, e.measure v check_0b5ffb63b6d9_1.subject = .yes) ∧
    review check_0b5ffb63b6d9_1 {e with outcome := f} = ((review check_0b5ffb63b6d9_1 e).1, f check_0b5ffb63b6d9_1.subject) :=
  ⟨recorded_iff check_0b5ffb63b6d9_1 e, outcome_independent check_0b5ffb63b6d9_1 e f⟩
example : tests check_0b5ffb63b6d9_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》（以下简称《规定》），结合我省情况，制定本实施细则。
地方治理明确措施的记录
-/
def check_0c99e12c1a6d_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》（以下简称《规定》），结合我省情况，", ["制定"], "本实施细则"⟩
theorem rule_0c99e12c1a6d_1 (e : Evidence) (f : String → Fact) :
    ((review check_0c99e12c1a6d_1 e).1 = .recorded ↔
      check_0c99e12c1a6d_1.verbs ≠ [] ∧ e.scope check_0c99e12c1a6d_1.context = .yes ∧
      e.sameSubject check_0c99e12c1a6d_1.subject = .yes ∧
      ∀ v ∈ check_0c99e12c1a6d_1.verbs, e.measure v check_0c99e12c1a6d_1.subject = .yes) ∧
    review check_0c99e12c1a6d_1 {e with outcome := f} = ((review check_0c99e12c1a6d_1 e).1, f check_0c99e12c1a6d_1.subject) :=
  ⟨recorded_iff check_0c99e12c1a6d_1 e, outcome_independent check_0c99e12c1a6d_1 e f⟩
example : tests check_0c99e12c1a6d_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二条（节选）　县乡两级人民代表大会代表的选举工作坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_0c99e12c1a6d_2 : Rule :=
  ⟨"县乡两级人民代表大会代表的选举工作坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_0c99e12c1a6d_2 (e : Evidence) (f : String → Fact) :
    ((review check_0c99e12c1a6d_2 e).1 = .recorded ↔
      check_0c99e12c1a6d_2.verbs ≠ [] ∧ e.scope check_0c99e12c1a6d_2.context = .yes ∧
      e.sameSubject check_0c99e12c1a6d_2.subject = .yes ∧
      ∀ v ∈ check_0c99e12c1a6d_2.verbs, e.measure v check_0c99e12c1a6d_2.subject = .yes) ∧
    review check_0c99e12c1a6d_2 {e with outcome := f} = ((review check_0c99e12c1a6d_2 e).1, f check_0c99e12c1a6d_2.subject) :=
  ⟨recorded_iff check_0c99e12c1a6d_2 e, outcome_independent check_0c99e12c1a6d_2 e f⟩
example : tests check_0c99e12c1a6d_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十六条（节选）　所在地医疗保障经办机构按照中西医并举，社区、专科和综合医疗机构兼顾，方便参保人就医的原则，依据定点医药机构管理办法等相关规定，与符合条件的医药机构签订医疗保障服务协议，明确各自的责任、权利和义务，实行动态管理，并向社会公布。
地方治理明确措施的记录
-/
def check_42f4603e0bfc_36 : Rule :=
  ⟨"所在地医疗保障经办机构按照中西医并举，社区、专科和综合医疗机构兼顾，方便参保人就医的原则，依据定点医药机构管理办法等相关规定，与符合条件的医药机构签订医疗保障服务协议，明确各自的责任、权利和义务，", ["实行"], "动态管理"⟩
theorem rule_42f4603e0bfc_36 (e : Evidence) (f : String → Fact) :
    ((review check_42f4603e0bfc_36 e).1 = .recorded ↔
      check_42f4603e0bfc_36.verbs ≠ [] ∧ e.scope check_42f4603e0bfc_36.context = .yes ∧
      e.sameSubject check_42f4603e0bfc_36.subject = .yes ∧
      ∀ v ∈ check_42f4603e0bfc_36.verbs, e.measure v check_42f4603e0bfc_36.subject = .yes) ∧
    review check_42f4603e0bfc_36 {e with outcome := f} = ((review check_42f4603e0bfc_36 e).1, f check_42f4603e0bfc_36.subject) :=
  ⟨recorded_iff check_42f4603e0bfc_36 e, outcome_independent check_42f4603e0bfc_36 e f⟩
example : tests check_42f4603e0bfc_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十一条（节选）　依法保护职业教育机构的合法财产，逐步扩大其在办学形式、专业（工种）设置、教学计划制定、教材选编、教师聘用、教学活动组织实施、经费使用以及招生、基本建设等方面的自主权。
地方治理明确措施的记录
-/
def check_467d15cffff0_21 : Rule :=
  ⟨"依法", ["保护"], "职业教育机构的合法财产"⟩
theorem rule_467d15cffff0_21 (e : Evidence) (f : String → Fact) :
    ((review check_467d15cffff0_21 e).1 = .recorded ↔
      check_467d15cffff0_21.verbs ≠ [] ∧ e.scope check_467d15cffff0_21.context = .yes ∧
      e.sameSubject check_467d15cffff0_21.subject = .yes ∧
      ∀ v ∈ check_467d15cffff0_21.verbs, e.measure v check_467d15cffff0_21.subject = .yes) ∧
    review check_467d15cffff0_21 {e with outcome := f} = ((review check_467d15cffff0_21 e).1, f check_467d15cffff0_21.subject) :=
  ⟨recorded_iff check_467d15cffff0_21 e, outcome_independent check_467d15cffff0_21 e f⟩
example : tests check_467d15cffff0_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第十二条（节选）　预防森林火灾，保护森林资源，是每个公民应尽的义务。
地方治理明确措施的记录
-/
def check_e9152350f818_12 : Rule :=
  ⟨"预防森林火灾，", ["保护"], "森林资源"⟩
theorem rule_e9152350f818_12 (e : Evidence) (f : String → Fact) :
    ((review check_e9152350f818_12 e).1 = .recorded ↔
      check_e9152350f818_12.verbs ≠ [] ∧ e.scope check_e9152350f818_12.context = .yes ∧
      e.sameSubject check_e9152350f818_12.subject = .yes ∧
      ∀ v ∈ check_e9152350f818_12.verbs, e.measure v check_e9152350f818_12.subject = .yes) ∧
    review check_e9152350f818_12 {e with outcome := f} = ((review check_e9152350f818_12 e).1, f check_e9152350f818_12.subject) :=
  ⟨recorded_iff check_e9152350f818_12 e, outcome_independent check_e9152350f818_12 e f⟩
example : tests check_e9152350f818_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第五条（节选）　省级总河湖长是本省河湖管理的第一责任人，全面负责河湖管理保护的组织领导工作，协调解决河湖管理的重大问题。
地方治理明确措施的记录
-/
def check_74a952cfd2f9_5 : Rule :=
  ⟨"省级总河湖长是本省河湖管理的第一责任人，全面负责河湖管理保护的组织领导工作，", ["协调"], "解决河湖管理的重大问题"⟩
theorem rule_74a952cfd2f9_5 (e : Evidence) (f : String → Fact) :
    ((review check_74a952cfd2f9_5 e).1 = .recorded ↔
      check_74a952cfd2f9_5.verbs ≠ [] ∧ e.scope check_74a952cfd2f9_5.context = .yes ∧
      e.sameSubject check_74a952cfd2f9_5.subject = .yes ∧
      ∀ v ∈ check_74a952cfd2f9_5.verbs, e.measure v check_74a952cfd2f9_5.subject = .yes) ∧
    review check_74a952cfd2f9_5 {e with outcome := f} = ((review check_74a952cfd2f9_5 e).1, f check_74a952cfd2f9_5.subject) :=
  ⟨recorded_iff check_74a952cfd2f9_5 e, outcome_independent check_74a952cfd2f9_5 e f⟩
example : tests check_74a952cfd2f9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第七条（节选）　市县级总河湖长是本市县河湖管理的第一责任人，全面负责河湖管理保护的组织领导工作，协调解决河湖管理的重大问题。
地方治理明确措施的记录
-/
def check_74a952cfd2f9_7 : Rule :=
  ⟨"市县级总河湖长是本市县河湖管理的第一责任人，全面负责河湖管理保护的组织领导工作，", ["协调"], "解决河湖管理的重大问题"⟩
theorem rule_74a952cfd2f9_7 (e : Evidence) (f : String → Fact) :
    ((review check_74a952cfd2f9_7 e).1 = .recorded ↔
      check_74a952cfd2f9_7.verbs ≠ [] ∧ e.scope check_74a952cfd2f9_7.context = .yes ∧
      e.sameSubject check_74a952cfd2f9_7.subject = .yes ∧
      ∀ v ∈ check_74a952cfd2f9_7.verbs, e.measure v check_74a952cfd2f9_7.subject = .yes) ∧
    review check_74a952cfd2f9_7 {e with outcome := f} = ((review check_74a952cfd2f9_7 e).1, f check_74a952cfd2f9_7.subject) :=
  ⟨recorded_iff check_74a952cfd2f9_7 e, outcome_independent check_74a952cfd2f9_7 e f⟩
example : tests check_74a952cfd2f9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十二条（节选）　科协积极组织所属科技团体和科技工作者开展科学技术普及工作和科技咨询活动，传播科学思想和科学方法，普及科学技术知识。
地方治理明确措施的记录
-/
def check_6ad3129aa173_12 : Rule :=
  ⟨"科协积极组织所属科技团体和科技工作者开展科学技术普及工作和科技咨询活动，传播科学思想和科学方法，", ["普及"], "科学技术知识"⟩
theorem rule_6ad3129aa173_12 (e : Evidence) (f : String → Fact) :
    ((review check_6ad3129aa173_12 e).1 = .recorded ↔
      check_6ad3129aa173_12.verbs ≠ [] ∧ e.scope check_6ad3129aa173_12.context = .yes ∧
      e.sameSubject check_6ad3129aa173_12.subject = .yes ∧
      ∀ v ∈ check_6ad3129aa173_12.verbs, e.measure v check_6ad3129aa173_12.subject = .yes) ∧
    review check_6ad3129aa173_12 {e with outcome := f} = ((review check_6ad3129aa173_12 e).1, f check_6ad3129aa173_12.subject) :=
  ⟨recorded_iff check_6ad3129aa173_12 e, outcome_independent check_6ad3129aa173_12 e f⟩
example : tests check_6ad3129aa173_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十五条（节选）　科协及其所属科技团体加强对企业科协的指导，提供科技信息，开展科技交流活动。
地方治理明确措施的记录
-/
def check_6ad3129aa173_15 : Rule :=
  ⟨"科协及其所属科技团体加强对企业科协的指导，提供科技信息，", ["开展"], "科技交流活动"⟩
theorem rule_6ad3129aa173_15 (e : Evidence) (f : String → Fact) :
    ((review check_6ad3129aa173_15 e).1 = .recorded ↔
      check_6ad3129aa173_15.verbs ≠ [] ∧ e.scope check_6ad3129aa173_15.context = .yes ∧
      e.sameSubject check_6ad3129aa173_15.subject = .yes ∧
      ∀ v ∈ check_6ad3129aa173_15.verbs, e.measure v check_6ad3129aa173_15.subject = .yes) ∧
    review check_6ad3129aa173_15 {e with outcome := f} = ((review check_6ad3129aa173_15 e).1, f check_6ad3129aa173_15.subject) :=
  ⟨recorded_iff check_6ad3129aa173_15 e, outcome_independent check_6ad3129aa173_15 e f⟩
example : tests check_6ad3129aa173_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
