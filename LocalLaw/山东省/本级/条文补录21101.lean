import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_0328901fc30f_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_0328901fc30f_3 (e : Evidence) (f : String → Fact) :
    ((review check_0328901fc30f_3 e).1 = .recorded ↔
      check_0328901fc30f_3.verbs ≠ [] ∧ e.scope check_0328901fc30f_3.context = .yes ∧
      e.sameSubject check_0328901fc30f_3.subject = .yes ∧
      ∀ v ∈ check_0328901fc30f_3.verbs, e.measure v check_0328901fc30f_3.subject = .yes) ∧
    review check_0328901fc30f_3 {e with outcome := f} = ((review check_0328901fc30f_3 e).1, f check_0328901fc30f_3.subject) :=
  ⟨recorded_iff check_0328901fc30f_3 e, outcome_independent check_0328901fc30f_3 e f⟩
example : tests check_0328901fc30f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十三条（节选）　县级以上人民代表大会常务委员会通过听取和审议专项工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式，开展营商环境监督。
地方治理明确措施的记录
-/
def check_6c39065599ce_53 : Rule :=
  ⟨"县级以上人民代表大会常务委员会通过听取和审议专项工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式，", ["开展"], "营商环境监督"⟩
theorem rule_6c39065599ce_53 (e : Evidence) (f : String → Fact) :
    ((review check_6c39065599ce_53 e).1 = .recorded ↔
      check_6c39065599ce_53.verbs ≠ [] ∧ e.scope check_6c39065599ce_53.context = .yes ∧
      e.sameSubject check_6c39065599ce_53.subject = .yes ∧
      ∀ v ∈ check_6c39065599ce_53.verbs, e.measure v check_6c39065599ce_53.subject = .yes) ∧
    review check_6c39065599ce_53 {e with outcome := f} = ((review check_6c39065599ce_53 e).1, f check_6c39065599ce_53.subject) :=
  ⟨recorded_iff check_6c39065599ce_53 e, outcome_independent check_6c39065599ce_53 e f⟩
example : tests check_6c39065599ce_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第二条（节选）　沂蒙精神诞生于沂蒙革命老区，发展于齐鲁大地，是中国共产党领导人民在争取民族独立、人民解放斗争中孕育形成，在实现国家富强、人民幸福的过程中不断丰富发展的伟大革命精神，是以伟大建党精神为源头的中国共产党人精神谱系的重要组成部分，是党和国家的宝贵精神财富。
地方治理明确措施的记录
-/
def check_6418edba96e6_2 : Rule :=
  ⟨"沂蒙精神诞生于沂蒙革命老区，", ["发展"], "于齐鲁大地"⟩
theorem rule_6418edba96e6_2 (e : Evidence) (f : String → Fact) :
    ((review check_6418edba96e6_2 e).1 = .recorded ↔
      check_6418edba96e6_2.verbs ≠ [] ∧ e.scope check_6418edba96e6_2.context = .yes ∧
      e.sameSubject check_6418edba96e6_2.subject = .yes ∧
      ∀ v ∈ check_6418edba96e6_2.verbs, e.measure v check_6418edba96e6_2.subject = .yes) ∧
    review check_6418edba96e6_2 {e with outcome := f} = ((review check_6418edba96e6_2 e).1, f check_6418edba96e6_2.subject) :=
  ⟨recorded_iff check_6418edba96e6_2 e, outcome_independent check_6418edba96e6_2 e f⟩
example : tests check_6418edba96e6_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十八条（节选）　农民专业合作社从事农业种植、养殖等生产经营活动的用水用电，执行农业生产用水用电价格标准。
地方治理明确措施的记录
-/
def check_902dd3cdc014_48 : Rule :=
  ⟨"农民专业合作社从事农业种植、养殖等生产经营活动的用水用电，", ["执行"], "农业生产用水用电价格标准"⟩
theorem rule_902dd3cdc014_48 (e : Evidence) (f : String → Fact) :
    ((review check_902dd3cdc014_48 e).1 = .recorded ↔
      check_902dd3cdc014_48.verbs ≠ [] ∧ e.scope check_902dd3cdc014_48.context = .yes ∧
      e.sameSubject check_902dd3cdc014_48.subject = .yes ∧
      ∀ v ∈ check_902dd3cdc014_48.verbs, e.measure v check_902dd3cdc014_48.subject = .yes) ∧
    review check_902dd3cdc014_48 {e with outcome := f} = ((review check_902dd3cdc014_48 e).1, f check_902dd3cdc014_48.subject) :=
  ⟨recorded_iff check_902dd3cdc014_48 e, outcome_independent check_902dd3cdc014_48 e f⟩
example : tests check_902dd3cdc014_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定，结合我省情况，制定本细则。
地方治理明确措施的记录
-/
def check_1e09e07284c3_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定，结合我省情况，", ["制定"], "本细则"⟩
theorem rule_1e09e07284c3_1 (e : Evidence) (f : String → Fact) :
    ((review check_1e09e07284c3_1 e).1 = .recorded ↔
      check_1e09e07284c3_1.verbs ≠ [] ∧ e.scope check_1e09e07284c3_1.context = .yes ∧
      e.sameSubject check_1e09e07284c3_1.subject = .yes ∧
      ∀ v ∈ check_1e09e07284c3_1.verbs, e.measure v check_1e09e07284c3_1.subject = .yes) ∧
    review check_1e09e07284c3_1 {e with outcome := f} = ((review check_1e09e07284c3_1 e).1, f check_1e09e07284c3_1.subject) :=
  ⟨recorded_iff check_1e09e07284c3_1 e, outcome_independent check_1e09e07284c3_1 e f⟩
example : tests check_1e09e07284c3_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三条（节选）　县乡两级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_1e09e07284c3_3 : Rule :=
  ⟨"县乡两级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_1e09e07284c3_3 (e : Evidence) (f : String → Fact) :
    ((review check_1e09e07284c3_3 e).1 = .recorded ↔
      check_1e09e07284c3_3.verbs ≠ [] ∧ e.scope check_1e09e07284c3_3.context = .yes ∧
      e.sameSubject check_1e09e07284c3_3.subject = .yes ∧
      ∀ v ∈ check_1e09e07284c3_3.verbs, e.measure v check_1e09e07284c3_3.subject = .yes) ∧
    review check_1e09e07284c3_3 {e with outcome := f} = ((review check_1e09e07284c3_3 e).1, f check_1e09e07284c3_3.subject) :=
  ⟨recorded_iff check_1e09e07284c3_3 e, outcome_independent check_1e09e07284c3_3 e f⟩
example : tests check_1e09e07284c3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四条（节选）　规范性文件备案审查工作坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，实行有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
方针原则的适用记录
-/
def check_3e603cd6703c_4 : Rule :=
  ⟨"规范性文件备案审查工作坚持以习近平新时代中国特色社会主义思想为指导，", ["贯彻"], "习近平法治思想"⟩
theorem rule_3e603cd6703c_4 (e : Evidence) (f : String → Fact) :
    ((review check_3e603cd6703c_4 e).1 = .recorded ↔
      check_3e603cd6703c_4.verbs ≠ [] ∧ e.scope check_3e603cd6703c_4.context = .yes ∧
      e.sameSubject check_3e603cd6703c_4.subject = .yes ∧
      ∀ v ∈ check_3e603cd6703c_4.verbs, e.measure v check_3e603cd6703c_4.subject = .yes) ∧
    review check_3e603cd6703c_4 {e with outcome := f} = ((review check_3e603cd6703c_4 e).1, f check_3e603cd6703c_4.subject) :=
  ⟨recorded_iff check_3e603cd6703c_4 e, outcome_independent check_3e603cd6703c_4 e f⟩
example : tests check_3e603cd6703c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十八条（节选）　土地监督检查实行预防为主、预防与查处相结合的方针，遵循依法、及时、准确的原则，实行土地行政执法责任制度、土地巡回检查制度、土地重大违法案件备案制度。
方针原则的适用记录
-/
def check_feb9c044a4c4_48 : Rule :=
  ⟨"土地监督检查实行预防为主、预防与查处相结合的方针，", ["遵循"], "依法、及时、准确的原则"⟩
theorem rule_feb9c044a4c4_48 (e : Evidence) (f : String → Fact) :
    ((review check_feb9c044a4c4_48 e).1 = .recorded ↔
      check_feb9c044a4c4_48.verbs ≠ [] ∧ e.scope check_feb9c044a4c4_48.context = .yes ∧
      e.sameSubject check_feb9c044a4c4_48.subject = .yes ∧
      ∀ v ∈ check_feb9c044a4c4_48.verbs, e.measure v check_feb9c044a4c4_48.subject = .yes) ∧
    review check_feb9c044a4c4_48 {e with outcome := f} = ((review check_feb9c044a4c4_48 e).1, f check_feb9c044a4c4_48.subject) :=
  ⟨recorded_iff check_feb9c044a4c4_48 e, outcome_independent check_feb9c044a4c4_48 e f⟩
example : tests check_feb9c044a4c4_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三条（节选）　工会是中国共产党领导的职工自愿结合的工人阶级群众组织，是中国共产党联系职工群众的桥梁和纽带，代表职工的利益，依法维护职工的合法权益。
地方治理明确措施的记录
-/
def check_b99f33e7e036_3 : Rule :=
  ⟨"工会是中国共产党领导的职工自愿结合的工人阶级群众组织，是中国共产党联系职工群众的桥梁和纽带，代表职工的利益，依法", ["维护"], "职工的合法权益"⟩
theorem rule_b99f33e7e036_3 (e : Evidence) (f : String → Fact) :
    ((review check_b99f33e7e036_3 e).1 = .recorded ↔
      check_b99f33e7e036_3.verbs ≠ [] ∧ e.scope check_b99f33e7e036_3.context = .yes ∧
      e.sameSubject check_b99f33e7e036_3.subject = .yes ∧
      ∀ v ∈ check_b99f33e7e036_3.verbs, e.measure v check_b99f33e7e036_3.subject = .yes) ∧
    review check_b99f33e7e036_3 {e with outcome := f} = ((review check_b99f33e7e036_3 e).1, f check_b99f33e7e036_3.subject) :=
  ⟨recorded_iff check_b99f33e7e036_3 e, outcome_independent check_b99f33e7e036_3 e f⟩
example : tests check_b99f33e7e036_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第六条（节选）　协助人民政府开展工作，维护工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家政权。
地方治理明确措施的记录
-/
def check_b99f33e7e036_6 : Rule :=
  ⟨"协助人民政府开展工作，", ["维护"], "工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家政权"⟩
theorem rule_b99f33e7e036_6 (e : Evidence) (f : String → Fact) :
    ((review check_b99f33e7e036_6 e).1 = .recorded ↔
      check_b99f33e7e036_6.verbs ≠ [] ∧ e.scope check_b99f33e7e036_6.context = .yes ∧
      e.sameSubject check_b99f33e7e036_6.subject = .yes ∧
      ∀ v ∈ check_b99f33e7e036_6.verbs, e.measure v check_b99f33e7e036_6.subject = .yes) ∧
    review check_b99f33e7e036_6 {e with outcome := f} = ((review check_b99f33e7e036_6 e).1, f check_b99f33e7e036_6.subject) :=
  ⟨recorded_iff check_b99f33e7e036_6 e, outcome_independent check_b99f33e7e036_6 e f⟩
example : tests check_b99f33e7e036_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第五条（节选）　未成年人的父母或者其他监护人负责实施家庭教育，履行家庭教育责任。
地方治理明确措施的记录
-/
def check_472da91e071c_5 : Rule :=
  ⟨"未成年人的父母或者其他监护人负责", ["实施"], "家庭教育"⟩
theorem rule_472da91e071c_5 (e : Evidence) (f : String → Fact) :
    ((review check_472da91e071c_5 e).1 = .recorded ↔
      check_472da91e071c_5.verbs ≠ [] ∧ e.scope check_472da91e071c_5.context = .yes ∧
      e.sameSubject check_472da91e071c_5.subject = .yes ∧
      ∀ v ∈ check_472da91e071c_5.verbs, e.measure v check_472da91e071c_5.subject = .yes) ∧
    review check_472da91e071c_5 {e with outcome := f} = ((review check_472da91e071c_5 e).1, f check_472da91e071c_5.subject) :=
  ⟨recorded_iff check_472da91e071c_5 e, outcome_independent check_472da91e071c_5 e f⟩
example : tests check_472da91e071c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十一条（节选）　对国家和省规定的重点行业、重要河流和南水北调重点保护区、集中式饮用水水源涵养区等敏感区域的新建、改建、扩建项目，实行主要水污染物排放等量或者减量置换。
地方治理明确措施的记录
-/
def check_8979e7549857_21 : Rule :=
  ⟨"对国家和省规定的重点行业、重要河流和南水北调重点保护区、集中式饮用水水源涵养区等敏感区域的新建、改建、扩建项目，", ["实行"], "主要水污染物排放等量或者减量置换"⟩
theorem rule_8979e7549857_21 (e : Evidence) (f : String → Fact) :
    ((review check_8979e7549857_21 e).1 = .recorded ↔
      check_8979e7549857_21.verbs ≠ [] ∧ e.scope check_8979e7549857_21.context = .yes ∧
      e.sameSubject check_8979e7549857_21.subject = .yes ∧
      ∀ v ∈ check_8979e7549857_21.verbs, e.measure v check_8979e7549857_21.subject = .yes) ∧
    review check_8979e7549857_21 {e with outcome := f} = ((review check_8979e7549857_21 e).1, f check_8979e7549857_21.subject) :=
  ⟨recorded_iff check_8979e7549857_21 e, outcome_independent check_8979e7549857_21 e f⟩
example : tests check_8979e7549857_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二条（节选）　爱国卫生工作是强化社会卫生意识，消除危害健康因素，改善环境和生活质量，提高全民卫生素质和健康水平的群众性卫生活动，实行政府组织，分级负责，部门协调，群众动手，科学治理，社会监督的方针。
地方治理明确措施的记录
-/
def check_ed99be269c28_2 : Rule :=
  ⟨"爱国卫生工作是强化社会卫生意识，消除危害健康因素，改善环境和生活质量，提高全民卫生素质和健康水平的群众性卫生活动，", ["实行"], "政府组织"⟩
theorem rule_ed99be269c28_2 (e : Evidence) (f : String → Fact) :
    ((review check_ed99be269c28_2 e).1 = .recorded ↔
      check_ed99be269c28_2.verbs ≠ [] ∧ e.scope check_ed99be269c28_2.context = .yes ∧
      e.sameSubject check_ed99be269c28_2.subject = .yes ∧
      ∀ v ∈ check_ed99be269c28_2.verbs, e.measure v check_ed99be269c28_2.subject = .yes) ∧
    review check_ed99be269c28_2 {e with outcome := f} = ((review check_ed99be269c28_2 e).1, f check_ed99be269c28_2.subject) :=
  ⟨recorded_iff check_ed99be269c28_2 e, outcome_independent check_ed99be269c28_2 e f⟩
example : tests check_ed99be269c28_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第十三条（节选）　本省每年五月举办社会科学普及周，集中开展社会科学普及活动。
地方治理明确措施的记录
-/
def check_43925676c8d7_13 : Rule :=
  ⟨"本省每年五月举办社会科学普及周，集中", ["开展"], "社会科学普及活动"⟩
theorem rule_43925676c8d7_13 (e : Evidence) (f : String → Fact) :
    ((review check_43925676c8d7_13 e).1 = .recorded ↔
      check_43925676c8d7_13.verbs ≠ [] ∧ e.scope check_43925676c8d7_13.context = .yes ∧
      e.sameSubject check_43925676c8d7_13.subject = .yes ∧
      ∀ v ∈ check_43925676c8d7_13.verbs, e.measure v check_43925676c8d7_13.subject = .yes) ∧
    review check_43925676c8d7_13 {e with outcome := f} = ((review check_43925676c8d7_13 e).1, f check_43925676c8d7_13.subject) :=
  ⟨recorded_iff check_43925676c8d7_13 e, outcome_independent check_43925676c8d7_13 e f⟩
example : tests check_43925676c8d7_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第三条（节选）　县级以上地方各级人民政府设置统计机构，乡（镇）人民政府、城市街道办事处配备统计人员，负责组织领导和协调本行政区内的统计工作，建立健全统计信息网络，执行综合统计职能。
地方治理明确措施的记录
-/
def check_4a8782d81a4a_3 : Rule :=
  ⟨"县级以上地方各级人民政府设置统计机构，乡（镇）人民政府、城市街道办事处配备统计人员，负责组织领导和协调本行政区内的统计工作，", ["建立"], "健全统计信息网络"⟩
theorem rule_4a8782d81a4a_3 (e : Evidence) (f : String → Fact) :
    ((review check_4a8782d81a4a_3 e).1 = .recorded ↔
      check_4a8782d81a4a_3.verbs ≠ [] ∧ e.scope check_4a8782d81a4a_3.context = .yes ∧
      e.sameSubject check_4a8782d81a4a_3.subject = .yes ∧
      ∀ v ∈ check_4a8782d81a4a_3.verbs, e.measure v check_4a8782d81a4a_3.subject = .yes) ∧
    review check_4a8782d81a4a_3 {e with outcome := f} = ((review check_4a8782d81a4a_3 e).1, f check_4a8782d81a4a_3.subject) :=
  ⟨recorded_iff check_4a8782d81a4a_3 e, outcome_independent check_4a8782d81a4a_3 e f⟩
example : tests check_4a8782d81a4a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第八条（节选）　统计人员应遵守职业道德，依法行使统计调查、统计报告和统计监督的职权，如实提供统计资料，及时准确地完成统计工作任务。
地方治理明确措施的记录
-/
def check_4a8782d81a4a_8 : Rule :=
  ⟨"统计人员应", ["遵守"], "职业道德"⟩
theorem rule_4a8782d81a4a_8 (e : Evidence) (f : String → Fact) :
    ((review check_4a8782d81a4a_8 e).1 = .recorded ↔
      check_4a8782d81a4a_8.verbs ≠ [] ∧ e.scope check_4a8782d81a4a_8.context = .yes ∧
      e.sameSubject check_4a8782d81a4a_8.subject = .yes ∧
      ∀ v ∈ check_4a8782d81a4a_8.verbs, e.measure v check_4a8782d81a4a_8.subject = .yes) ∧
    review check_4a8782d81a4a_8 {e with outcome := f} = ((review check_4a8782d81a4a_8 e).1, f check_4a8782d81a4a_8.subject) :=
  ⟨recorded_iff check_4a8782d81a4a_8 e, outcome_independent check_4a8782d81a4a_8 e f⟩
example : tests check_4a8782d81a4a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十六条（节选）　对邮政网络和邮政设施安全进行保护，维护国家利益和用户的合法权益。
地方治理明确措施的记录
-/
def check_e6384622f691_26 : Rule :=
  ⟨"对邮政网络和邮政设施安全进行保护，", ["维护"], "国家利益和用户的合法权益"⟩
theorem rule_e6384622f691_26 (e : Evidence) (f : String → Fact) :
    ((review check_e6384622f691_26 e).1 = .recorded ↔
      check_e6384622f691_26.verbs ≠ [] ∧ e.scope check_e6384622f691_26.context = .yes ∧
      e.sameSubject check_e6384622f691_26.subject = .yes ∧
      ∀ v ∈ check_e6384622f691_26.verbs, e.measure v check_e6384622f691_26.subject = .yes) ∧
    review check_e6384622f691_26 {e with outcome := f} = ((review check_e6384622f691_26 e).1, f check_e6384622f691_26.subject) :=
  ⟨recorded_iff check_e6384622f691_26 e, outcome_independent check_e6384622f691_26 e f⟩
example : tests check_e6384622f691_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四条（节选）　预防未成年人犯罪工作坚持中国共产党的领导，纳入平安山东建设重要内容，在各级人民政府组织下，加强统筹协调，明确职责分工，实行综合治理。
地方治理明确措施的记录
-/
def check_0384efc776c0_4 : Rule :=
  ⟨"预防未成年人犯罪工作坚持中国共产党的领导，纳入平安山东建设重要内容，在各级人民政府组织下，加强统筹协调，明确职责分工，", ["实行"], "综合治理"⟩
theorem rule_0384efc776c0_4 (e : Evidence) (f : String → Fact) :
    ((review check_0384efc776c0_4 e).1 = .recorded ↔
      check_0384efc776c0_4.verbs ≠ [] ∧ e.scope check_0384efc776c0_4.context = .yes ∧
      e.sameSubject check_0384efc776c0_4.subject = .yes ∧
      ∀ v ∈ check_0384efc776c0_4.verbs, e.measure v check_0384efc776c0_4.subject = .yes) ∧
    review check_0384efc776c0_4 {e with outcome := f} = ((review check_0384efc776c0_4 e).1, f check_0384efc776c0_4.subject) :=
  ⟨recorded_iff check_0384efc776c0_4 e, outcome_independent check_0384efc776c0_4 e f⟩
example : tests check_0384efc776c0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十六条（节选）　共产主义青年团、社会工作、教育、民政、人力资源社会保障等部门和单位，统筹做好不在学未就业的闲散未成年人的联系服务工作，有针对性地提供思想引导、学业倡导、职业指导、心理疏导、行为劝导、生活帮导等服务，发现其有不良行为的，及时介入和干预，帮助纠正其思想和行为偏差，有效预防未成年人违法犯罪。
地方治理明确措施的记录
-/
def check_0384efc776c0_36 : Rule :=
  ⟨"共产主义青年团、社会工作、教育、民政、人力资源社会保障等部门和单位，", ["统筹"], "做好不在学未就业的闲散未成年人的联系服务工作"⟩
theorem rule_0384efc776c0_36 (e : Evidence) (f : String → Fact) :
    ((review check_0384efc776c0_36 e).1 = .recorded ↔
      check_0384efc776c0_36.verbs ≠ [] ∧ e.scope check_0384efc776c0_36.context = .yes ∧
      e.sameSubject check_0384efc776c0_36.subject = .yes ∧
      ∀ v ∈ check_0384efc776c0_36.verbs, e.measure v check_0384efc776c0_36.subject = .yes) ∧
    review check_0384efc776c0_36 {e with outcome := f} = ((review check_0384efc776c0_36 e).1, f check_0384efc776c0_36.subject) :=
  ⟨recorded_iff check_0384efc776c0_36 e, outcome_independent check_0384efc776c0_36 e f⟩
example : tests check_0384efc776c0_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第三条（节选）　黄河三角洲生态保护坚持中国共产党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
地方治理明确措施的记录
-/
def check_f5922f2417db_3 : Rule :=
  ⟨"黄河三角洲生态保护坚持中国共产党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，", ["统筹"], "谋划、协同推进的原则"⟩
theorem rule_f5922f2417db_3 (e : Evidence) (f : String → Fact) :
    ((review check_f5922f2417db_3 e).1 = .recorded ↔
      check_f5922f2417db_3.verbs ≠ [] ∧ e.scope check_f5922f2417db_3.context = .yes ∧
      e.sameSubject check_f5922f2417db_3.subject = .yes ∧
      ∀ v ∈ check_f5922f2417db_3.verbs, e.measure v check_f5922f2417db_3.subject = .yes) ∧
    review check_f5922f2417db_3 {e with outcome := f} = ((review check_f5922f2417db_3 e).1, f check_f5922f2417db_3.subject) :=
  ⟨recorded_iff check_f5922f2417db_3 e, outcome_independent check_f5922f2417db_3 e f⟩
example : tests check_f5922f2417db_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
