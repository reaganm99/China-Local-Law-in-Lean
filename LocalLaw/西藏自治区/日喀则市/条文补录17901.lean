import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第三条（节选）　城市公园管理坚持以人民为中心，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，培育和践行社会主义核心价值观，促进各民族交往交流交融。
制度和政策行动的记录与成效分核
-/
def check_59fb2faa2dd2_3 : Rule :=
  ⟨"城市公园管理", ["坚持"], "以人民为中心，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，培育和践行社会主义核心价值观，促进各民族交往交流交融"⟩
theorem rule_59fb2faa2dd2_3 (e : Evidence) (f : String → Fact) :
    ((review check_59fb2faa2dd2_3 e).1 = .recorded ↔
      check_59fb2faa2dd2_3.verbs ≠ [] ∧ e.scope check_59fb2faa2dd2_3.context = .yes ∧
      e.sameSubject check_59fb2faa2dd2_3.subject = .yes ∧
      ∀ v ∈ check_59fb2faa2dd2_3.verbs, e.measure v check_59fb2faa2dd2_3.subject = .yes) ∧
    review check_59fb2faa2dd2_3 {e with outcome := f} = ((review check_59fb2faa2dd2_3 e).1, f check_59fb2faa2dd2_3.subject) :=
  ⟨recorded_iff check_59fb2faa2dd2_3 e, outcome_independent check_59fb2faa2dd2_3 e f⟩
example : tests check_59fb2faa2dd2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十九条（节选）　雅鲁藏布江流域县（区）人民政府参照市级协作机制，建立相应的跨区域协作机制。
制度和政策行动的记录与成效分核
-/
def check_9b3688ca4533_49 : Rule :=
  ⟨"雅鲁藏布江流域县（区）人民政府参照市级协作机制，", ["建立"], "相应的跨区域协作机制"⟩
theorem rule_9b3688ca4533_49 (e : Evidence) (f : String → Fact) :
    ((review check_9b3688ca4533_49 e).1 = .recorded ↔
      check_9b3688ca4533_49.verbs ≠ [] ∧ e.scope check_9b3688ca4533_49.context = .yes ∧
      e.sameSubject check_9b3688ca4533_49.subject = .yes ∧
      ∀ v ∈ check_9b3688ca4533_49.verbs, e.measure v check_9b3688ca4533_49.subject = .yes) ∧
    review check_9b3688ca4533_49 {e with outcome := f} = ((review check_9b3688ca4533_49 e).1, f check_9b3688ca4533_49.subject) :=
  ⟨recorded_iff check_9b3688ca4533_49 e, outcome_independent check_9b3688ca4533_49 e f⟩
example : tests check_9b3688ca4533_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
