import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第三十四条（节选）　村庄住宅建设严格实行“一户一宅、建新拆旧、带图审批、现场办公、管好工匠、管住材料”管理要求，提升乡村建设风貌。
制度和政策行动的记录与成效分核
-/
def check_666a5303770d_34 : Rule :=
  ⟨"村庄住宅建设严格", ["实行"], "“一户一宅、建新拆旧、带图审批、现场办公、管好工匠、管住材料”管理要求，提升乡村建设风貌"⟩
theorem rule_666a5303770d_34 (e : Evidence) (f : String → Fact) :
    ((review check_666a5303770d_34 e).1 = .recorded ↔
      check_666a5303770d_34.verbs ≠ [] ∧ e.scope check_666a5303770d_34.context = .yes ∧
      e.sameSubject check_666a5303770d_34.subject = .yes ∧
      ∀ v ∈ check_666a5303770d_34.verbs, e.measure v check_666a5303770d_34.subject = .yes) ∧
    review check_666a5303770d_34 {e with outcome := f} = ((review check_666a5303770d_34 e).1, f check_666a5303770d_34.subject) :=
  ⟨recorded_iff check_666a5303770d_34 e, outcome_independent check_666a5303770d_34 e f⟩
example : tests check_666a5303770d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
