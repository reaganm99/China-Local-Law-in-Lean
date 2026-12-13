import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第七条（节选）　县级总路长是辖区内农村公路管理的第一责任人，加强县域内农村公路的建设、管理、养护、运营及路域环境整治等工作，组织研究确定农村公路发展目标、发展政策，建立保障机制，落实主要责任，解决重大问题等。
制度和政策行动的记录与成效分核
-/
def check_76077ec60450_7 : Rule :=
  ⟨"县级总路长是辖区内农村公路管理的第一责任人，", ["加强"], "县域内农村公路的建设、管理、养护、运营及路域环境整治等工作，组织研究确定农村公路发展目标、发展政策，建立保障机制，落实主要责任，解决重大问题等"⟩
theorem rule_76077ec60450_7 (e : Evidence) (f : String → Fact) :
    ((review check_76077ec60450_7 e).1 = .recorded ↔
      check_76077ec60450_7.verbs ≠ [] ∧ e.scope check_76077ec60450_7.context = .yes ∧
      e.sameSubject check_76077ec60450_7.subject = .yes ∧
      ∀ v ∈ check_76077ec60450_7.verbs, e.measure v check_76077ec60450_7.subject = .yes) ∧
    review check_76077ec60450_7 {e with outcome := f} = ((review check_76077ec60450_7 e).1, f check_76077ec60450_7.subject) :=
  ⟨recorded_iff check_76077ec60450_7 e, outcome_independent check_76077ec60450_7 e f⟩
example : tests check_76077ec60450_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第四条（节选）　公园和广场管理遵循政府主导、科学规划、规范管理、服务公众、全民参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_eabaa9c45c24_4 : Rule :=
  ⟨"公园和广场管理", ["遵循"], "政府主导、科学规划、规范管理、服务公众、全民参与、社会监督的原则"⟩
theorem rule_eabaa9c45c24_4 (e : Evidence) (f : String → Fact) :
    ((review check_eabaa9c45c24_4 e).1 = .recorded ↔
      check_eabaa9c45c24_4.verbs ≠ [] ∧ e.scope check_eabaa9c45c24_4.context = .yes ∧
      e.sameSubject check_eabaa9c45c24_4.subject = .yes ∧
      ∀ v ∈ check_eabaa9c45c24_4.verbs, e.measure v check_eabaa9c45c24_4.subject = .yes) ∧
    review check_eabaa9c45c24_4 {e with outcome := f} = ((review check_eabaa9c45c24_4 e).1, f check_eabaa9c45c24_4.subject) :=
  ⟨recorded_iff check_eabaa9c45c24_4 e, outcome_independent check_eabaa9c45c24_4 e f⟩
example : tests check_eabaa9c45c24_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第二十五条（节选）　道路、广场、停车场和其他公共场所的清扫保洁推行采用低尘作业道路机械化清扫、洒水、喷雾等措施，并根据道路扬尘控制实际情况，合理安排作业时间，适时增加作业频次，提高作业质量，降低道路扬尘污染。
制度和政策行动的记录与成效分核
-/
def check_ccb20c851112_25 : Rule :=
  ⟨"道路、广场、停车场和其他公共场所的清扫保洁", ["推行"], "采用低尘作业道路机械化清扫、洒水、喷雾等措施，并根据道路扬尘控制实际情况，合理安排作业时间，适时增加作业频次，提高作业质量，降低道路扬尘污染"⟩
theorem rule_ccb20c851112_25 (e : Evidence) (f : String → Fact) :
    ((review check_ccb20c851112_25 e).1 = .recorded ↔
      check_ccb20c851112_25.verbs ≠ [] ∧ e.scope check_ccb20c851112_25.context = .yes ∧
      e.sameSubject check_ccb20c851112_25.subject = .yes ∧
      ∀ v ∈ check_ccb20c851112_25.verbs, e.measure v check_ccb20c851112_25.subject = .yes) ∧
    review check_ccb20c851112_25 {e with outcome := f} = ((review check_ccb20c851112_25 e).1, f check_ccb20c851112_25.subject) :=
  ⟨recorded_iff check_ccb20c851112_25 e, outcome_independent check_ccb20c851112_25 e f⟩
example : tests check_ccb20c851112_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第四条（节选）　海绵城市建设管理遵循政府引导、社会参与、生态为本、自然循环、规划引领、统筹推进的原则。
制度和政策行动的记录与成效分核
-/
def check_cf90b48eede3_4 : Rule :=
  ⟨"海绵城市建设管理", ["遵循"], "政府引导、社会参与、生态为本、自然循环、规划引领、统筹推进的原则"⟩
theorem rule_cf90b48eede3_4 (e : Evidence) (f : String → Fact) :
    ((review check_cf90b48eede3_4 e).1 = .recorded ↔
      check_cf90b48eede3_4.verbs ≠ [] ∧ e.scope check_cf90b48eede3_4.context = .yes ∧
      e.sameSubject check_cf90b48eede3_4.subject = .yes ∧
      ∀ v ∈ check_cf90b48eede3_4.verbs, e.measure v check_cf90b48eede3_4.subject = .yes) ∧
    review check_cf90b48eede3_4 {e with outcome := f} = ((review check_cf90b48eede3_4 e).1, f check_cf90b48eede3_4.subject) :=
  ⟨recorded_iff check_cf90b48eede3_4 e, outcome_independent check_cf90b48eede3_4 e f⟩
example : tests check_cf90b48eede3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
