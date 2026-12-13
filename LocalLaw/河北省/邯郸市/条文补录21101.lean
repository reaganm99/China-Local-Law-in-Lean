import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第一条（节选）　为加强水利工程管理，充分发挥工程综合效益，保障人民生命财产安全，促进经济社会全面、协调、可持续发展，根据有关法律、法规的规定，结合本市实际制定本条例。
地方治理明确措施的记录
-/
def check_5c1e708df34f_1 : Rule :=
  ⟨"为加强水利工程管理，充分发挥工程综合效益，", ["保障"], "人民生命财产安全"⟩
theorem rule_5c1e708df34f_1 (e : Evidence) (f : String → Fact) :
    ((review check_5c1e708df34f_1 e).1 = .recorded ↔
      check_5c1e708df34f_1.verbs ≠ [] ∧ e.scope check_5c1e708df34f_1.context = .yes ∧
      e.sameSubject check_5c1e708df34f_1.subject = .yes ∧
      ∀ v ∈ check_5c1e708df34f_1.verbs, e.measure v check_5c1e708df34f_1.subject = .yes) ∧
    review check_5c1e708df34f_1 {e with outcome := f} = ((review check_5c1e708df34f_1 e).1, f check_5c1e708df34f_1.subject) :=
  ⟨recorded_iff check_5c1e708df34f_1 e, outcome_independent check_5c1e708df34f_1 e f⟩
example : tests check_5c1e708df34f_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十四条（节选）　市、县级水网管理单位要加强对所管辖的闸涵（扬水站）和水利枢纽、桥梁、堤防、护岸等水网设施的日常巡查和维护，保障工程正常运行和安全。
地方治理明确措施的记录
-/
def check_f6018a5a9fe2_24 : Rule :=
  ⟨"市、县级水网管理单位要加强对所管辖的闸涵（扬水站）和水利枢纽、桥梁、堤防、护岸等水网设施的日常巡查和维护，", ["保障"], "工程正常运行和安全"⟩
theorem rule_f6018a5a9fe2_24 (e : Evidence) (f : String → Fact) :
    ((review check_f6018a5a9fe2_24 e).1 = .recorded ↔
      check_f6018a5a9fe2_24.verbs ≠ [] ∧ e.scope check_f6018a5a9fe2_24.context = .yes ∧
      e.sameSubject check_f6018a5a9fe2_24.subject = .yes ∧
      ∀ v ∈ check_f6018a5a9fe2_24.verbs, e.measure v check_f6018a5a9fe2_24.subject = .yes) ∧
    review check_f6018a5a9fe2_24 {e with outcome := f} = ((review check_f6018a5a9fe2_24 e).1, f check_f6018a5a9fe2_24.subject) :=
  ⟨recorded_iff check_f6018a5a9fe2_24 e, outcome_independent check_f6018a5a9fe2_24 e f⟩
example : tests check_f6018a5a9fe2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十五条（节选）　市、县级人民政府要加强专职水政监察队伍建设，保障执法经费、车辆、办公场所等需求。
地方治理明确措施的记录
-/
def check_f6018a5a9fe2_25 : Rule :=
  ⟨"市、县级人民政府要加强专职水政监察队伍建设，", ["保障"], "执法经费、车辆、办公场所等需求"⟩
theorem rule_f6018a5a9fe2_25 (e : Evidence) (f : String → Fact) :
    ((review check_f6018a5a9fe2_25 e).1 = .recorded ↔
      check_f6018a5a9fe2_25.verbs ≠ [] ∧ e.scope check_f6018a5a9fe2_25.context = .yes ∧
      e.sameSubject check_f6018a5a9fe2_25.subject = .yes ∧
      ∀ v ∈ check_f6018a5a9fe2_25.verbs, e.measure v check_f6018a5a9fe2_25.subject = .yes) ∧
    review check_f6018a5a9fe2_25 {e with outcome := f} = ((review check_f6018a5a9fe2_25 e).1, f check_f6018a5a9fe2_25.subject) :=
  ⟨recorded_iff check_f6018a5a9fe2_25 e, outcome_independent check_f6018a5a9fe2_25 e f⟩
example : tests check_f6018a5a9fe2_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
