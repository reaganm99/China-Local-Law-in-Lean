import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十二条（节选）　鼓励和支持公民、法人及其他组织通过捐赠等方式支持、参与民间传世铜鼓保护与利用、科学研究、文化传承等活动，提高民间传世铜鼓保护利用水平。
两项措施逐项核对
-/
def check_f16056c8603f_32 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人及其他组织通过捐赠等方式支持、参与民间传世铜鼓保护与利用、科学研究、文化传承等活动，提高民间传世铜鼓保护利用水平"⟩
theorem rule_f16056c8603f_32 (e : Evidence) (f : String → Fact) :
    ((review check_f16056c8603f_32 e).1 = .recorded ↔
      check_f16056c8603f_32.verbs ≠ [] ∧ e.scope check_f16056c8603f_32.context = .yes ∧
      e.sameSubject check_f16056c8603f_32.subject = .yes ∧
      ∀ v ∈ check_f16056c8603f_32.verbs, e.measure v check_f16056c8603f_32.subject = .yes) ∧
    review check_f16056c8603f_32 {e with outcome := f} = ((review check_f16056c8603f_32 e).1, f check_f16056c8603f_32.subject) :=
  ⟨recorded_iff check_f16056c8603f_32 e, outcome_independent check_f16056c8603f_32 e f⟩
example : tests check_f16056c8603f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
