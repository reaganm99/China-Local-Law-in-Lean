import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第十九条（节选）　鼓励使用生物可降解农用薄膜。
地方行动与政策成效分开记录
-/
def check_a2992bc77491_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "使用生物可降解农用薄膜"⟩
theorem rule_a2992bc77491_19 (e : Evidence) (f : String → Fact) :
    ((review check_a2992bc77491_19 e).1 = .recorded ↔
      check_a2992bc77491_19.verbs ≠ [] ∧ e.scope check_a2992bc77491_19.context = .yes ∧
      e.sameSubject check_a2992bc77491_19.subject = .yes ∧
      ∀ v ∈ check_a2992bc77491_19.verbs, e.measure v check_a2992bc77491_19.subject = .yes) ∧
    review check_a2992bc77491_19 {e with outcome := f} = ((review check_a2992bc77491_19 e).1, f check_a2992bc77491_19.subject) :=
  ⟨recorded_iff check_a2992bc77491_19 e, outcome_independent check_a2992bc77491_19 e f⟩
example : tests check_a2992bc77491_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十四条（节选）　弘扬社会正气，鼓励采取合法适当的方式实施与自身能力相符的见义勇为行为。
地方行动与政策成效分开记录
-/
def check_4000e221409e_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "社会正气，鼓励采取合法适当的方式实施与自身能力相符的见义勇为行为"⟩
theorem rule_4000e221409e_14 (e : Evidence) (f : String → Fact) :
    ((review check_4000e221409e_14 e).1 = .recorded ↔
      check_4000e221409e_14.verbs ≠ [] ∧ e.scope check_4000e221409e_14.context = .yes ∧
      e.sameSubject check_4000e221409e_14.subject = .yes ∧
      ∀ v ∈ check_4000e221409e_14.verbs, e.measure v check_4000e221409e_14.subject = .yes) ∧
    review check_4000e221409e_14 {e with outcome := f} = ((review check_4000e221409e_14 e).1, f check_4000e221409e_14.subject) :=
  ⟨recorded_iff check_4000e221409e_14 e, outcome_independent check_4000e221409e_14 e f⟩
example : tests check_4000e221409e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
