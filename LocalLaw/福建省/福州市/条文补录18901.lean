import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十三条（节选）　鼓励公民为需要急救的人员拨打急救电话呼救，并提供必要帮助。
专门事项的工作原则与地方行动
-/
def check_f90cb62a7e56_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民为需要急救的人员拨打急救电话呼救，并提供必要帮助"⟩
theorem rule_f90cb62a7e56_23 (e : Evidence) (f : String → Fact) :
    ((review check_f90cb62a7e56_23 e).1 = .recorded ↔
      check_f90cb62a7e56_23.verbs ≠ [] ∧ e.scope check_f90cb62a7e56_23.context = .yes ∧
      e.sameSubject check_f90cb62a7e56_23.subject = .yes ∧
      ∀ v ∈ check_f90cb62a7e56_23.verbs, e.measure v check_f90cb62a7e56_23.subject = .yes) ∧
    review check_f90cb62a7e56_23 {e with outcome := f} = ((review check_f90cb62a7e56_23 e).1, f check_f90cb62a7e56_23.subject) :=
  ⟨recorded_iff check_f90cb62a7e56_23 e, outcome_independent check_f90cb62a7e56_23 e f⟩
example : tests check_f90cb62a7e56_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
