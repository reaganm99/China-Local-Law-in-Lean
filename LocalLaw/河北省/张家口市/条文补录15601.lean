import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十条（节选）　开展生活垃圾分类知识宣传，普及分类投放知识；
地方行动与政策成效分开记录
-/
def check_1f51a4a674b7_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "生活垃圾分类知识宣传，普及分类投放知识"⟩
theorem rule_1f51a4a674b7_20 (e : Evidence) (f : String → Fact) :
    ((review check_1f51a4a674b7_20 e).1 = .recorded ↔
      check_1f51a4a674b7_20.verbs ≠ [] ∧ e.scope check_1f51a4a674b7_20.context = .yes ∧
      e.sameSubject check_1f51a4a674b7_20.subject = .yes ∧
      ∀ v ∈ check_1f51a4a674b7_20.verbs, e.measure v check_1f51a4a674b7_20.subject = .yes) ∧
    review check_1f51a4a674b7_20 {e with outcome := f} = ((review check_1f51a4a674b7_20 e).1, f check_1f51a4a674b7_20.subject) :=
  ⟨recorded_iff check_1f51a4a674b7_20 e, outcome_independent check_1f51a4a674b7_20 e f⟩
example : tests check_1f51a4a674b7_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十三条（节选）　鼓励采用“互联网+”回收、智能回收等方式，增强可回收物收集及资源化利用的便捷性。
地方行动与政策成效分开记录
-/
def check_1f51a4a674b7_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "采用“互联网+”回收、智能回收等方式，增强可回收物收集及资源化利用的便捷性"⟩
theorem rule_1f51a4a674b7_23 (e : Evidence) (f : String → Fact) :
    ((review check_1f51a4a674b7_23 e).1 = .recorded ↔
      check_1f51a4a674b7_23.verbs ≠ [] ∧ e.scope check_1f51a4a674b7_23.context = .yes ∧
      e.sameSubject check_1f51a4a674b7_23.subject = .yes ∧
      ∀ v ∈ check_1f51a4a674b7_23.verbs, e.measure v check_1f51a4a674b7_23.subject = .yes) ∧
    review check_1f51a4a674b7_23 {e with outcome := f} = ((review check_1f51a4a674b7_23 e).1, f check_1f51a4a674b7_23.subject) :=
  ⟨recorded_iff check_1f51a4a674b7_23 e, outcome_independent check_1f51a4a674b7_23 e f⟩
example : tests check_1f51a4a674b7_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
