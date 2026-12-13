import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第六条（节选）　市人民政府设立宁波东钱湖旅游度假区管理委员会（以下简称度假区管委会）作为其派出机构，管理度假区内的行政事务，行使规定的市级经济管理权限和相当于县级的社会行政管理权限。
制度和政策行动的记录与成效分核
-/
def check_12f93dcd5b03_6 : Rule :=
  ⟨"市人民政府", ["设立"], "宁波东钱湖旅游度假区管理委员会（以下简称度假区管委会）作为其派出机构，管理度假区内的行政事务，行使规定的市级经济管理权限和相当于县级的社会行政管理权限"⟩
theorem rule_12f93dcd5b03_6 (e : Evidence) (f : String → Fact) :
    ((review check_12f93dcd5b03_6 e).1 = .recorded ↔
      check_12f93dcd5b03_6.verbs ≠ [] ∧ e.scope check_12f93dcd5b03_6.context = .yes ∧
      e.sameSubject check_12f93dcd5b03_6.subject = .yes ∧
      ∀ v ∈ check_12f93dcd5b03_6.verbs, e.measure v check_12f93dcd5b03_6.subject = .yes) ∧
    review check_12f93dcd5b03_6 {e with outcome := f} = ((review check_12f93dcd5b03_6 e).1, f check_12f93dcd5b03_6.subject) :=
  ⟨recorded_iff check_12f93dcd5b03_6 e, outcome_independent check_12f93dcd5b03_6 e f⟩
example : tests check_12f93dcd5b03_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第三条（节选）　开发区遵循对外经济技术合作和加强与内地的经济技术合作相结合的原则，引进外资，引进先进技术、设备和科学管理方式，建成一个以港口为依托，以工业为基础，以出口加工、内外贸易、仓储运输为支柱，第三产业发达、功能齐全、环境优良的港口经济贸易区。
制度和政策行动的记录与成效分核
-/
def check_aaf19dfc6b17_3 : Rule :=
  ⟨"开发区", ["遵循"], "对外经济技术合作和加强与内地的经济技术合作相结合的原则，引进外资，引进先进技术、设备和科学管理方式，建成一个以港口为依托，以工业为基础，以出口加工、内外贸易、仓储运输为支柱，第三产业发达、功能齐全、环境优良的港口经济贸易区"⟩
theorem rule_aaf19dfc6b17_3 (e : Evidence) (f : String → Fact) :
    ((review check_aaf19dfc6b17_3 e).1 = .recorded ↔
      check_aaf19dfc6b17_3.verbs ≠ [] ∧ e.scope check_aaf19dfc6b17_3.context = .yes ∧
      e.sameSubject check_aaf19dfc6b17_3.subject = .yes ∧
      ∀ v ∈ check_aaf19dfc6b17_3.verbs, e.measure v check_aaf19dfc6b17_3.subject = .yes) ∧
    review check_aaf19dfc6b17_3 {e with outcome := f} = ((review check_aaf19dfc6b17_3 e).1, f check_aaf19dfc6b17_3.subject) :=
  ⟨recorded_iff check_aaf19dfc6b17_3 e, outcome_independent check_aaf19dfc6b17_3 e f⟩
example : tests check_aaf19dfc6b17_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三条（节选）　全民健身坚持以健康为中心，以公民为主体，以基层为重点，遵循政府主导、部门协同、社会参与、共建共享的原则。
制度和政策行动的记录与成效分核
-/
def check_9278970dc434_3 : Rule :=
  ⟨"全民健身", ["坚持"], "以健康为中心，以公民为主体，以基层为重点，遵循政府主导、部门协同、社会参与、共建共享的原则"⟩
theorem rule_9278970dc434_3 (e : Evidence) (f : String → Fact) :
    ((review check_9278970dc434_3 e).1 = .recorded ↔
      check_9278970dc434_3.verbs ≠ [] ∧ e.scope check_9278970dc434_3.context = .yes ∧
      e.sameSubject check_9278970dc434_3.subject = .yes ∧
      ∀ v ∈ check_9278970dc434_3.verbs, e.measure v check_9278970dc434_3.subject = .yes) ∧
    review check_9278970dc434_3 {e with outcome := f} = ((review check_9278970dc434_3 e).1, f check_9278970dc434_3.subject) :=
  ⟨recorded_iff check_9278970dc434_3 e, outcome_independent check_9278970dc434_3 e f⟩
example : tests check_9278970dc434_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三条（节选）　本市对养犬实行严格管理、禁限结合。
制度和政策行动的记录与成效分核
-/
def check_7b35da58f37a_3 : Rule :=
  ⟨"本市对养犬", ["实行"], "严格管理、禁限结合"⟩
theorem rule_7b35da58f37a_3 (e : Evidence) (f : String → Fact) :
    ((review check_7b35da58f37a_3 e).1 = .recorded ↔
      check_7b35da58f37a_3.verbs ≠ [] ∧ e.scope check_7b35da58f37a_3.context = .yes ∧
      e.sameSubject check_7b35da58f37a_3.subject = .yes ∧
      ∀ v ∈ check_7b35da58f37a_3.verbs, e.measure v check_7b35da58f37a_3.subject = .yes) ∧
    review check_7b35da58f37a_3 {e with outcome := f} = ((review check_7b35da58f37a_3 e).1, f check_7b35da58f37a_3.subject) :=
  ⟨recorded_iff check_7b35da58f37a_3 e, outcome_independent check_7b35da58f37a_3 e f⟩
example : tests check_7b35da58f37a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三条（节选）　本市市容和环境卫生工作，坚持统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则，实行科学化、规范化、便民化的管理。
制度和政策行动的记录与成效分核
-/
def check_df9634484fae_3 : Rule :=
  ⟨"本市市容和环境卫生工作，", ["坚持"], "统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则，实行科学化、规范化、便民化的管理"⟩
theorem rule_df9634484fae_3 (e : Evidence) (f : String → Fact) :
    ((review check_df9634484fae_3 e).1 = .recorded ↔
      check_df9634484fae_3.verbs ≠ [] ∧ e.scope check_df9634484fae_3.context = .yes ∧
      e.sameSubject check_df9634484fae_3.subject = .yes ∧
      ∀ v ∈ check_df9634484fae_3.verbs, e.measure v check_df9634484fae_3.subject = .yes) ∧
    review check_df9634484fae_3 {e with outcome := f} = ((review check_df9634484fae_3 e).1, f check_df9634484fae_3.subject) :=
  ⟨recorded_iff check_df9634484fae_3 e, outcome_independent check_df9634484fae_3 e f⟩
example : tests check_df9634484fae_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三条（节选）　市政设施管理实行政府主导、公众参与、统筹规划、合理配套、协调发展、高效便民和建设、管理并重的原则。
制度和政策行动的记录与成效分核
-/
def check_d9814042bbfa_3 : Rule :=
  ⟨"市政设施管理", ["实行"], "政府主导、公众参与、统筹规划、合理配套、协调发展、高效便民和建设、管理并重的原则"⟩
theorem rule_d9814042bbfa_3 (e : Evidence) (f : String → Fact) :
    ((review check_d9814042bbfa_3 e).1 = .recorded ↔
      check_d9814042bbfa_3.verbs ≠ [] ∧ e.scope check_d9814042bbfa_3.context = .yes ∧
      e.sameSubject check_d9814042bbfa_3.subject = .yes ∧
      ∀ v ∈ check_d9814042bbfa_3.verbs, e.measure v check_d9814042bbfa_3.subject = .yes) ∧
    review check_d9814042bbfa_3 {e with outcome := f} = ((review check_d9814042bbfa_3 e).1, f check_d9814042bbfa_3.subject) :=
  ⟨recorded_iff check_d9814042bbfa_3 e, outcome_independent check_d9814042bbfa_3 e f⟩
example : tests check_d9814042bbfa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十四条（节选）　本市依法设立志愿服务基金会，其基金主要用于志愿服务项目开发扶持、志愿服务活动开展等，为志愿服务事业发展提供支持。
制度和政策行动的记录与成效分核
-/
def check_47fe2886eb36_34 : Rule :=
  ⟨"本市依法", ["设立"], "志愿服务基金会，其基金主要用于志愿服务项目开发扶持、志愿服务活动开展等，为志愿服务事业发展提供支持"⟩
theorem rule_47fe2886eb36_34 (e : Evidence) (f : String → Fact) :
    ((review check_47fe2886eb36_34 e).1 = .recorded ↔
      check_47fe2886eb36_34.verbs ≠ [] ∧ e.scope check_47fe2886eb36_34.context = .yes ∧
      e.sameSubject check_47fe2886eb36_34.subject = .yes ∧
      ∀ v ∈ check_47fe2886eb36_34.verbs, e.measure v check_47fe2886eb36_34.subject = .yes) ∧
    review check_47fe2886eb36_34 {e with outcome := f} = ((review check_47fe2886eb36_34 e).1, f check_47fe2886eb36_34.subject) :=
  ⟨recorded_iff check_47fe2886eb36_34 e, outcome_independent check_47fe2886eb36_34 e f⟩
example : tests check_47fe2886eb36_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第三条（节选）　殡葬管理工作坚持实行火葬，废除土葬，节约殡葬用地，革除丧葬陋习，倡导文明、节俭办丧事的原则。
制度和政策行动的记录与成效分核
-/
def check_75aea8d96bfc_3 : Rule :=
  ⟨"殡葬管理工作", ["坚持"], "实行火葬，废除土葬，节约殡葬用地，革除丧葬陋习，倡导文明、节俭办丧事的原则"⟩
theorem rule_75aea8d96bfc_3 (e : Evidence) (f : String → Fact) :
    ((review check_75aea8d96bfc_3 e).1 = .recorded ↔
      check_75aea8d96bfc_3.verbs ≠ [] ∧ e.scope check_75aea8d96bfc_3.context = .yes ∧
      e.sameSubject check_75aea8d96bfc_3.subject = .yes ∧
      ∀ v ∈ check_75aea8d96bfc_3.verbs, e.measure v check_75aea8d96bfc_3.subject = .yes) ∧
    review check_75aea8d96bfc_3 {e with outcome := f} = ((review check_75aea8d96bfc_3 e).1, f check_75aea8d96bfc_3.subject) :=
  ⟨recorded_iff check_75aea8d96bfc_3 e, outcome_independent check_75aea8d96bfc_3 e f⟩
example : tests check_75aea8d96bfc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第四条（节选）　爱国卫生工作实行政府组织、属地管理、部门协作、全民参与、科学治理、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_6189c2d16e07_4 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "政府组织、属地管理、部门协作、全民参与、科学治理、社会监督的原则"⟩
theorem rule_6189c2d16e07_4 (e : Evidence) (f : String → Fact) :
    ((review check_6189c2d16e07_4 e).1 = .recorded ↔
      check_6189c2d16e07_4.verbs ≠ [] ∧ e.scope check_6189c2d16e07_4.context = .yes ∧
      e.sameSubject check_6189c2d16e07_4.subject = .yes ∧
      ∀ v ∈ check_6189c2d16e07_4.verbs, e.measure v check_6189c2d16e07_4.subject = .yes) ∧
    review check_6189c2d16e07_4 {e with outcome := f} = ((review check_6189c2d16e07_4 e).1, f check_6189c2d16e07_4.subject) :=
  ⟨recorded_iff check_6189c2d16e07_4 e, outcome_independent check_6189c2d16e07_4 e f⟩
example : tests check_6189c2d16e07_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三条（节选）　科技创新工作坚持中国共产党的领导，完善政府引导、市场导向、企业为主体、产学研联动、全社会参与的科技创新体系，构建以基础和应用研究、成果转化、人才支撑、科技环境保障为重点的教育科技人才一体推进的全过程创新生态链，推动科技创新和产业创新深度融合，培育和发展新质生产力，引领和促进高质量发展。
制度和政策行动的记录与成效分核
-/
def check_934c12544aa9_3 : Rule :=
  ⟨"科技创新工作", ["坚持"], "中国共产党的领导，完善政府引导、市场导向、企业为主体、产学研联动、全社会参与的科技创新体系，构建以基础和应用研究、成果转化、人才支撑、科技环境保障为重点的教育科技人才一体推进的全过程创新生态链，推动科技创新和产业创新深度融合，培育和发展新质生产力，引领和促进高质量发展"⟩
theorem rule_934c12544aa9_3 (e : Evidence) (f : String → Fact) :
    ((review check_934c12544aa9_3 e).1 = .recorded ↔
      check_934c12544aa9_3.verbs ≠ [] ∧ e.scope check_934c12544aa9_3.context = .yes ∧
      e.sameSubject check_934c12544aa9_3.subject = .yes ∧
      ∀ v ∈ check_934c12544aa9_3.verbs, e.measure v check_934c12544aa9_3.subject = .yes) ∧
    review check_934c12544aa9_3 {e with outcome := f} = ((review check_934c12544aa9_3 e).1, f check_934c12544aa9_3.subject) :=
  ⟨recorded_iff check_934c12544aa9_3 e, outcome_independent check_934c12544aa9_3 e f⟩
example : tests check_934c12544aa9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第三条（节选）　终身教育工作坚持政府主导、社会参与、资源共享、协调发展的原则。
制度和政策行动的记录与成效分核
-/
def check_c6d7483ef278_3 : Rule :=
  ⟨"终身教育工作", ["坚持"], "政府主导、社会参与、资源共享、协调发展的原则"⟩
theorem rule_c6d7483ef278_3 (e : Evidence) (f : String → Fact) :
    ((review check_c6d7483ef278_3 e).1 = .recorded ↔
      check_c6d7483ef278_3.verbs ≠ [] ∧ e.scope check_c6d7483ef278_3.context = .yes ∧
      e.sameSubject check_c6d7483ef278_3.subject = .yes ∧
      ∀ v ∈ check_c6d7483ef278_3.verbs, e.measure v check_c6d7483ef278_3.subject = .yes) ∧
    review check_c6d7483ef278_3 {e with outcome := f} = ((review check_c6d7483ef278_3 e).1, f check_c6d7483ef278_3.subject) :=
  ⟨recorded_iff check_c6d7483ef278_3 e, outcome_independent check_c6d7483ef278_3 e f⟩
example : tests check_c6d7483ef278_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三条（节选）　节能工作遵循政府引导、市场运作、技术推进和全社会参与的原则，坚持节能与发展相互促进、节能与开发并举。
制度和政策行动的记录与成效分核
-/
def check_1787aa1f89ec_3 : Rule :=
  ⟨"节能工作", ["遵循"], "政府引导、市场运作、技术推进和全社会参与的原则，坚持节能与发展相互促进、节能与开发并举"⟩
theorem rule_1787aa1f89ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_1787aa1f89ec_3 e).1 = .recorded ↔
      check_1787aa1f89ec_3.verbs ≠ [] ∧ e.scope check_1787aa1f89ec_3.context = .yes ∧
      e.sameSubject check_1787aa1f89ec_3.subject = .yes ∧
      ∀ v ∈ check_1787aa1f89ec_3.verbs, e.measure v check_1787aa1f89ec_3.subject = .yes) ∧
    review check_1787aa1f89ec_3 {e with outcome := f} = ((review check_1787aa1f89ec_3 e).1, f check_1787aa1f89ec_3.subject) :=
  ⟨recorded_iff check_1787aa1f89ec_3 e, outcome_independent check_1787aa1f89ec_3 e f⟩
example : tests check_1787aa1f89ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
