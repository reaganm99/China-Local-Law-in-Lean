import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第三条（节选）　度假区的开发建设和管理，实行国家旅游度假区的特殊政策和新型管理体制，使度假区成为旅游度假和观光相结合，符合国际旅游度假要求，以接待境外旅游者为主的综合性的国家旅游度假区。
制度和政策行动的记录与成效分核
-/
def check_c878bac02b72_3 : Rule :=
  ⟨"度假区的开发建设和管理，", ["实行"], "国家旅游度假区的特殊政策和新型管理体制，使度假区成为旅游度假和观光相结合，符合国际旅游度假要求，以接待境外旅游者为主的综合性的国家旅游度假区"⟩
theorem rule_c878bac02b72_3 (e : Evidence) (f : String → Fact) :
    ((review check_c878bac02b72_3 e).1 = .recorded ↔
      check_c878bac02b72_3.verbs ≠ [] ∧ e.scope check_c878bac02b72_3.context = .yes ∧
      e.sameSubject check_c878bac02b72_3.subject = .yes ∧
      ∀ v ∈ check_c878bac02b72_3.verbs, e.measure v check_c878bac02b72_3.subject = .yes) ∧
    review check_c878bac02b72_3 {e with outcome := f} = ((review check_c878bac02b72_3 e).1, f check_c878bac02b72_3.subject) :=
  ⟨recorded_iff check_c878bac02b72_3 e, outcome_independent check_c878bac02b72_3 e f⟩
example : tests check_c878bac02b72_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第九条（节选）　度假区设立杭州之江国家旅游度假区管理委员会（以下简称度假区管委会），代表杭州市人民政府实行统一领导和管理。
制度和政策行动的记录与成效分核
-/
def check_c878bac02b72_9 : Rule :=
  ⟨"度假区", ["设立"], "杭州之江国家旅游度假区管理委员会（以下简称度假区管委会），代表杭州市人民政府实行统一领导和管理"⟩
theorem rule_c878bac02b72_9 (e : Evidence) (f : String → Fact) :
    ((review check_c878bac02b72_9 e).1 = .recorded ↔
      check_c878bac02b72_9.verbs ≠ [] ∧ e.scope check_c878bac02b72_9.context = .yes ∧
      e.sameSubject check_c878bac02b72_9.subject = .yes ∧
      ∀ v ∈ check_c878bac02b72_9.verbs, e.measure v check_c878bac02b72_9.subject = .yes) ∧
    review check_c878bac02b72_9 {e with outcome := f} = ((review check_c878bac02b72_9 e).1, f check_c878bac02b72_9.subject) :=
  ⟨recorded_iff check_c878bac02b72_9 e, outcome_independent check_c878bac02b72_9 e f⟩
example : tests check_c878bac02b72_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第八条（节选）　本市根据公共汽车客运的社会公益性质，建立职工工资增长机制，保障职工收入与本市经济社会发展水平相适应。
制度和政策行动的记录与成效分核
-/
def check_817154cf3755_8 : Rule :=
  ⟨"本市根据公共汽车客运的社会公益性质，", ["建立"], "职工工资增长机制，保障职工收入与本市经济社会发展水平相适应"⟩
theorem rule_817154cf3755_8 (e : Evidence) (f : String → Fact) :
    ((review check_817154cf3755_8 e).1 = .recorded ↔
      check_817154cf3755_8.verbs ≠ [] ∧ e.scope check_817154cf3755_8.context = .yes ∧
      e.sameSubject check_817154cf3755_8.subject = .yes ∧
      ∀ v ∈ check_817154cf3755_8.verbs, e.measure v check_817154cf3755_8.subject = .yes) ∧
    review check_817154cf3755_8 {e with outcome := f} = ((review check_817154cf3755_8 e).1, f check_817154cf3755_8.subject) :=
  ⟨recorded_iff check_817154cf3755_8 e, outcome_independent check_817154cf3755_8 e f⟩
example : tests check_817154cf3755_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第六条（节选）　城市供水工作实行开发水源与计划用水、节约用水相结合，保障供水与确保水质相结合，优水优用与优水优价相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_0d59ff57251f_6 : Rule :=
  ⟨"城市供水工作", ["实行"], "开发水源与计划用水、节约用水相结合，保障供水与确保水质相结合，优水优用与优水优价相结合的原则"⟩
theorem rule_0d59ff57251f_6 (e : Evidence) (f : String → Fact) :
    ((review check_0d59ff57251f_6 e).1 = .recorded ↔
      check_0d59ff57251f_6.verbs ≠ [] ∧ e.scope check_0d59ff57251f_6.context = .yes ∧
      e.sameSubject check_0d59ff57251f_6.subject = .yes ∧
      ∀ v ∈ check_0d59ff57251f_6.verbs, e.measure v check_0d59ff57251f_6.subject = .yes) ∧
    review check_0d59ff57251f_6 {e with outcome := f} = ((review check_0d59ff57251f_6 e).1, f check_0d59ff57251f_6.subject) :=
  ⟨recorded_iff check_0d59ff57251f_6 e, outcome_independent check_0d59ff57251f_6 e f⟩
example : tests check_0d59ff57251f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第七条（节选）　城市供水实行有利于供水事业科技进步的政策，鼓励供水和节约用水科学技术研究，推广先进技术、改善水质，提高水的利用率。
制度和政策行动的记录与成效分核
-/
def check_0d59ff57251f_7 : Rule :=
  ⟨"城市供水", ["实行"], "有利于供水事业科技进步的政策，鼓励供水和节约用水科学技术研究，推广先进技术、改善水质，提高水的利用率"⟩
theorem rule_0d59ff57251f_7 (e : Evidence) (f : String → Fact) :
    ((review check_0d59ff57251f_7 e).1 = .recorded ↔
      check_0d59ff57251f_7.verbs ≠ [] ∧ e.scope check_0d59ff57251f_7.context = .yes ∧
      e.sameSubject check_0d59ff57251f_7.subject = .yes ∧
      ∀ v ∈ check_0d59ff57251f_7.verbs, e.measure v check_0d59ff57251f_7.subject = .yes) ∧
    review check_0d59ff57251f_7 {e with outcome := f} = ((review check_0d59ff57251f_7 e).1, f check_0d59ff57251f_7.subject) :=
  ⟨recorded_iff check_0d59ff57251f_7 e, outcome_independent check_0d59ff57251f_7 e f⟩
example : tests check_0d59ff57251f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十五条（节选）　建设中国（杭州）跨境电子商务综合试验区，推进世界电子贸易平台建设，建设国际网络贸易中心和“网上丝绸之路”重要枢纽城市；
制度和政策行动的记录与成效分核
-/
def check_b7fbb9fe4361_15 : Rule :=
  ⟨"建设中国（杭州）跨境电子商务综合试验区，", ["推进"], "世界电子贸易平台建设，建设国际网络贸易中心和“网上丝绸之路”重要枢纽城市"⟩
theorem rule_b7fbb9fe4361_15 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_15 e).1 = .recorded ↔
      check_b7fbb9fe4361_15.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_15.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_15.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_15.verbs, e.measure v check_b7fbb9fe4361_15.subject = .yes) ∧
    review check_b7fbb9fe4361_15 {e with outcome := f} = ((review check_b7fbb9fe4361_15 e).1, f check_b7fbb9fe4361_15.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_15 e, outcome_independent check_b7fbb9fe4361_15 e f⟩
example : tests check_b7fbb9fe4361_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十六条（节选）　建设国际化、现代化、智慧化的综合保税区，推动开放型经济发展，提升对外开放水平。
制度和政策行动的记录与成效分核
-/
def check_b7fbb9fe4361_16 : Rule :=
  ⟨"建设国际化、现代化、智慧化的综合保税区，", ["推动"], "开放型经济发展，提升对外开放水平"⟩
theorem rule_b7fbb9fe4361_16 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_16 e).1 = .recorded ↔
      check_b7fbb9fe4361_16.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_16.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_16.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_16.verbs, e.measure v check_b7fbb9fe4361_16.subject = .yes) ∧
    review check_b7fbb9fe4361_16 {e with outcome := f} = ((review check_b7fbb9fe4361_16 e).1, f check_b7fbb9fe4361_16.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_16 e, outcome_independent check_b7fbb9fe4361_16 e f⟩
example : tests check_b7fbb9fe4361_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十六条（节选）　私有住宅用房实行迁建安置或者调产安置。
制度和政策行动的记录与成效分核
-/
def check_ba0a3112b7a6_16 : Rule :=
  ⟨"私有住宅用房", ["实行"], "迁建安置或者调产安置"⟩
theorem rule_ba0a3112b7a6_16 (e : Evidence) (f : String → Fact) :
    ((review check_ba0a3112b7a6_16 e).1 = .recorded ↔
      check_ba0a3112b7a6_16.verbs ≠ [] ∧ e.scope check_ba0a3112b7a6_16.context = .yes ∧
      e.sameSubject check_ba0a3112b7a6_16.subject = .yes ∧
      ∀ v ∈ check_ba0a3112b7a6_16.verbs, e.measure v check_ba0a3112b7a6_16.subject = .yes) ∧
    review check_ba0a3112b7a6_16 {e with outcome := f} = ((review check_ba0a3112b7a6_16 e).1, f check_ba0a3112b7a6_16.subject) :=
  ⟨recorded_iff check_ba0a3112b7a6_16 e, outcome_independent check_ba0a3112b7a6_16 e f⟩
example : tests check_ba0a3112b7a6_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十条（节选）　依法探索建设面向东南亚、南亚、中亚等地区的离岸数据中心和离岸数据服务外包试验区。
制度和政策行动的记录与成效分核
-/
def check_eb661f87f076_30 : Rule :=
  ⟨"依法", ["探索"], "建设面向东南亚、南亚、中亚等地区的离岸数据中心和离岸数据服务外包试验区"⟩
theorem rule_eb661f87f076_30 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_30 e).1 = .recorded ↔
      check_eb661f87f076_30.verbs ≠ [] ∧ e.scope check_eb661f87f076_30.context = .yes ∧
      e.sameSubject check_eb661f87f076_30.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_30.verbs, e.measure v check_eb661f87f076_30.subject = .yes) ∧
    review check_eb661f87f076_30 {e with outcome := f} = ((review check_eb661f87f076_30 e).1, f check_eb661f87f076_30.subject) :=
  ⟨recorded_iff check_eb661f87f076_30 e, outcome_independent check_eb661f87f076_30 e f⟩
example : tests check_eb661f87f076_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十五条（节选）　探索建立数据产业统计监测机制，加强对数据产业的统计调查和监测分析。
制度和政策行动的记录与成效分核
-/
def check_920313a43a78_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立数据产业统计监测机制，加强对数据产业的统计调查和监测分析"⟩
theorem rule_920313a43a78_25 (e : Evidence) (f : String → Fact) :
    ((review check_920313a43a78_25 e).1 = .recorded ↔
      check_920313a43a78_25.verbs ≠ [] ∧ e.scope check_920313a43a78_25.context = .yes ∧
      e.sameSubject check_920313a43a78_25.subject = .yes ∧
      ∀ v ∈ check_920313a43a78_25.verbs, e.measure v check_920313a43a78_25.subject = .yes) ∧
    review check_920313a43a78_25 {e with outcome := f} = ((review check_920313a43a78_25 e).1, f check_920313a43a78_25.subject) :=
  ⟨recorded_iff check_920313a43a78_25 e, outcome_independent check_920313a43a78_25 e f⟩
example : tests check_920313a43a78_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第三条（节选）　湿地保护坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等生态功能。
制度和政策行动的记录与成效分核
-/
def check_c2bb5514f5c1_3 : Rule :=
  ⟨"湿地保护", ["坚持"], "保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等生态功能"⟩
theorem rule_c2bb5514f5c1_3 (e : Evidence) (f : String → Fact) :
    ((review check_c2bb5514f5c1_3 e).1 = .recorded ↔
      check_c2bb5514f5c1_3.verbs ≠ [] ∧ e.scope check_c2bb5514f5c1_3.context = .yes ∧
      e.sameSubject check_c2bb5514f5c1_3.subject = .yes ∧
      ∀ v ∈ check_c2bb5514f5c1_3.verbs, e.measure v check_c2bb5514f5c1_3.subject = .yes) ∧
    review check_c2bb5514f5c1_3 {e with outcome := f} = ((review check_c2bb5514f5c1_3 e).1, f check_c2bb5514f5c1_3.subject) :=
  ⟨recorded_iff check_c2bb5514f5c1_3 e, outcome_independent check_c2bb5514f5c1_3 e f⟩
example : tests check_c2bb5514f5c1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第四条（节选）　爱国卫生工作实行政府组织、属地管理、部门协作、全民参与、科学治理、社会监督的方针。
制度和政策行动的记录与成效分核
-/
def check_e7f66d2f8b24_4 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "政府组织、属地管理、部门协作、全民参与、科学治理、社会监督的方针"⟩
theorem rule_e7f66d2f8b24_4 (e : Evidence) (f : String → Fact) :
    ((review check_e7f66d2f8b24_4 e).1 = .recorded ↔
      check_e7f66d2f8b24_4.verbs ≠ [] ∧ e.scope check_e7f66d2f8b24_4.context = .yes ∧
      e.sameSubject check_e7f66d2f8b24_4.subject = .yes ∧
      ∀ v ∈ check_e7f66d2f8b24_4.verbs, e.measure v check_e7f66d2f8b24_4.subject = .yes) ∧
    review check_e7f66d2f8b24_4 {e with outcome := f} = ((review check_e7f66d2f8b24_4 e).1, f check_e7f66d2f8b24_4.subject) :=
  ⟨recorded_iff check_e7f66d2f8b24_4 e, outcome_independent check_e7f66d2f8b24_4 e f⟩
example : tests check_e7f66d2f8b24_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第三条（节选）　本市物业管理活动纳入基层社会治理体系，坚持党建引领、政府主导、业主自治、多方参与、协商共建的工作格局。
制度和政策行动的记录与成效分核
-/
def check_2b7f3803d975_3 : Rule :=
  ⟨"本市物业管理活动纳入基层社会治理体系，", ["坚持"], "党建引领、政府主导、业主自治、多方参与、协商共建的工作格局"⟩
theorem rule_2b7f3803d975_3 (e : Evidence) (f : String → Fact) :
    ((review check_2b7f3803d975_3 e).1 = .recorded ↔
      check_2b7f3803d975_3.verbs ≠ [] ∧ e.scope check_2b7f3803d975_3.context = .yes ∧
      e.sameSubject check_2b7f3803d975_3.subject = .yes ∧
      ∀ v ∈ check_2b7f3803d975_3.verbs, e.measure v check_2b7f3803d975_3.subject = .yes) ∧
    review check_2b7f3803d975_3 {e with outcome := f} = ((review check_2b7f3803d975_3 e).1, f check_2b7f3803d975_3.subject) :=
  ⟨recorded_iff check_2b7f3803d975_3 e, outcome_independent check_2b7f3803d975_3 e f⟩
example : tests check_2b7f3803d975_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三条（节选）　生态文明之都建设坚持中国共产党的领导，坚持以人民为中心，遵循生态优先、绿色发展，创新驱动、数智赋能，系统治理、共建共享的原则。
制度和政策行动的记录与成效分核
-/
def check_f0b4232fc984_3 : Rule :=
  ⟨"生态文明之都建设", ["坚持"], "中国共产党的领导，坚持以人民为中心，遵循生态优先、绿色发展，创新驱动、数智赋能，系统治理、共建共享的原则"⟩
theorem rule_f0b4232fc984_3 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_3 e).1 = .recorded ↔
      check_f0b4232fc984_3.verbs ≠ [] ∧ e.scope check_f0b4232fc984_3.context = .yes ∧
      e.sameSubject check_f0b4232fc984_3.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_3.verbs, e.measure v check_f0b4232fc984_3.subject = .yes) ∧
    review check_f0b4232fc984_3 {e with outcome := f} = ((review check_f0b4232fc984_3 e).1, f check_f0b4232fc984_3.subject) :=
  ⟨recorded_iff check_f0b4232fc984_3 e, outcome_independent check_f0b4232fc984_3 e f⟩
example : tests check_f0b4232fc984_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十条（节选）　本市践行生态文明理念，坚持全民行动，弘扬生态文化。
制度和政策行动的记录与成效分核
-/
def check_f0b4232fc984_60 : Rule :=
  ⟨"本市践行生态文明理念，", ["坚持"], "全民行动，弘扬生态文化"⟩
theorem rule_f0b4232fc984_60 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_60 e).1 = .recorded ↔
      check_f0b4232fc984_60.verbs ≠ [] ∧ e.scope check_f0b4232fc984_60.context = .yes ∧
      e.sameSubject check_f0b4232fc984_60.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_60.verbs, e.measure v check_f0b4232fc984_60.subject = .yes) ∧
    review check_f0b4232fc984_60 {e with outcome := f} = ((review check_f0b4232fc984_60 e).1, f check_f0b4232fc984_60.subject) :=
  ⟨recorded_iff check_f0b4232fc984_60 e, outcome_independent check_f0b4232fc984_60 e f⟩
example : tests check_f0b4232fc984_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十条（节选）　本市参与长三角地区社会信用合作示范区建设，与国内其他城市开展信用合作，加强信用产品互认、信用经济发展、信用管理规范等方面的交流，推进信用信息共享、信用标准统一和信用联合奖惩。
制度和政策行动的记录与成效分核
-/
def check_0c87d3256e78_10 : Rule :=
  ⟨"本市参与长三角地区社会信用合作示范区建设，与国内其他城市", ["开展"], "信用合作，加强信用产品互认、信用经济发展、信用管理规范等方面的交流，推进信用信息共享、信用标准统一和信用联合奖惩"⟩
theorem rule_0c87d3256e78_10 (e : Evidence) (f : String → Fact) :
    ((review check_0c87d3256e78_10 e).1 = .recorded ↔
      check_0c87d3256e78_10.verbs ≠ [] ∧ e.scope check_0c87d3256e78_10.context = .yes ∧
      e.sameSubject check_0c87d3256e78_10.subject = .yes ∧
      ∀ v ∈ check_0c87d3256e78_10.verbs, e.measure v check_0c87d3256e78_10.subject = .yes) ∧
    review check_0c87d3256e78_10 {e with outcome := f} = ((review check_0c87d3256e78_10 e).1, f check_0c87d3256e78_10.subject) :=
  ⟨recorded_iff check_0c87d3256e78_10 e, outcome_independent check_0c87d3256e78_10 e f⟩
example : tests check_0c87d3256e78_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三条（节选）　千岛湖配水供水工程的建设遵循生态环境保护优先，开发水资源与计划用水、节约用水相结合，配水供水整体性规划建设的原则。
制度和政策行动的记录与成效分核
-/
def check_85b8c9d86de7_3 : Rule :=
  ⟨"千岛湖配水供水工程的建设", ["遵循"], "生态环境保护优先，开发水资源与计划用水、节约用水相结合，配水供水整体性规划建设的原则"⟩
theorem rule_85b8c9d86de7_3 (e : Evidence) (f : String → Fact) :
    ((review check_85b8c9d86de7_3 e).1 = .recorded ↔
      check_85b8c9d86de7_3.verbs ≠ [] ∧ e.scope check_85b8c9d86de7_3.context = .yes ∧
      e.sameSubject check_85b8c9d86de7_3.subject = .yes ∧
      ∀ v ∈ check_85b8c9d86de7_3.verbs, e.measure v check_85b8c9d86de7_3.subject = .yes) ∧
    review check_85b8c9d86de7_3 {e with outcome := f} = ((review check_85b8c9d86de7_3 e).1, f check_85b8c9d86de7_3.subject) :=
  ⟨recorded_iff check_85b8c9d86de7_3 e, outcome_independent check_85b8c9d86de7_3 e f⟩
example : tests check_85b8c9d86de7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第四条（节选）　西湖龙井茶基地实行长期保护。
制度和政策行动的记录与成效分核
-/
def check_175d35d3724c_4 : Rule :=
  ⟨"西湖龙井茶基地", ["实行"], "长期保护"⟩
theorem rule_175d35d3724c_4 (e : Evidence) (f : String → Fact) :
    ((review check_175d35d3724c_4 e).1 = .recorded ↔
      check_175d35d3724c_4.verbs ≠ [] ∧ e.scope check_175d35d3724c_4.context = .yes ∧
      e.sameSubject check_175d35d3724c_4.subject = .yes ∧
      ∀ v ∈ check_175d35d3724c_4.verbs, e.measure v check_175d35d3724c_4.subject = .yes) ∧
    review check_175d35d3724c_4 {e with outcome := f} = ((review check_175d35d3724c_4 e).1, f check_175d35d3724c_4.subject) :=
  ⟨recorded_iff check_175d35d3724c_4 e, outcome_independent check_175d35d3724c_4 e f⟩
example : tests check_175d35d3724c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第七条（节选）　加强湖东城市建筑形态的规划控制（含高度、色彩和体量），确保与吴山、宝石山在天际轮廓线上的协调过渡关系。
制度和政策行动的记录与成效分核
-/
def check_e0a9b96423fb_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "湖东城市建筑形态的规划控制（含高度、色彩和体量），确保与吴山、宝石山在天际轮廓线上的协调过渡关系"⟩
theorem rule_e0a9b96423fb_7 (e : Evidence) (f : String → Fact) :
    ((review check_e0a9b96423fb_7 e).1 = .recorded ↔
      check_e0a9b96423fb_7.verbs ≠ [] ∧ e.scope check_e0a9b96423fb_7.context = .yes ∧
      e.sameSubject check_e0a9b96423fb_7.subject = .yes ∧
      ∀ v ∈ check_e0a9b96423fb_7.verbs, e.measure v check_e0a9b96423fb_7.subject = .yes) ∧
    review check_e0a9b96423fb_7 {e with outcome := f} = ((review check_e0a9b96423fb_7 e).1, f check_e0a9b96423fb_7.subject) :=
  ⟨recorded_iff check_e0a9b96423fb_7 e, outcome_independent check_e0a9b96423fb_7 e f⟩
example : tests check_e0a9b96423fb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
