import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第二条（节选）　代表议案处理工作要以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，完整准确贯彻新时代党的治疆方略，牢牢扭住新疆工作总目标，依法保障代表履行职责。
制度和政策行动的记录与成效分核
-/
def check_6c0ccca11d67_2 : Rule :=
  ⟨"代表议案处理工作要以习近平新时代中国特色社会主义思想为指导，", ["坚持"], "党的领导、人民当家作主、依法治国有机统一，完整准确贯彻新时代党的治疆方略，牢牢扭住新疆工作总目标，依法保障代表履行职责"⟩
theorem rule_6c0ccca11d67_2 (e : Evidence) (f : String → Fact) :
    ((review check_6c0ccca11d67_2 e).1 = .recorded ↔
      check_6c0ccca11d67_2.verbs ≠ [] ∧ e.scope check_6c0ccca11d67_2.context = .yes ∧
      e.sameSubject check_6c0ccca11d67_2.subject = .yes ∧
      ∀ v ∈ check_6c0ccca11d67_2.verbs, e.measure v check_6c0ccca11d67_2.subject = .yes) ∧
    review check_6c0ccca11d67_2 {e with outcome := f} = ((review check_6c0ccca11d67_2 e).1, f check_6c0ccca11d67_2.subject) :=
  ⟨recorded_iff check_6c0ccca11d67_2 e, outcome_independent check_6c0ccca11d67_2 e f⟩
example : tests check_6c0ccca11d67_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
