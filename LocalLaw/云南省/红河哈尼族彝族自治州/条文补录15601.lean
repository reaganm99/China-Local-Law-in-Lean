import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十五条（节选）　支持学校、幼儿园与专业心理健康机构合作，加强对留守儿童心理健康问题的早期发现和及时干预工作，对存在行为异常、心理障碍等情况的留守儿童，及时进行心理健康教育和辅导，并做好信息保密工作。
地方行动与政策成效分开记录
-/
def check_641f3b59ba48_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "学校、幼儿园与专业心理健康机构合作，加强对留守儿童心理健康问题的早期发现和及时干预工作，对存在行为异常、心理障碍等情况的留守儿童，及时进行心理健康教育和辅导，并做好信息保密工作"⟩
theorem rule_641f3b59ba48_15 (e : Evidence) (f : String → Fact) :
    ((review check_641f3b59ba48_15 e).1 = .recorded ↔
      check_641f3b59ba48_15.verbs ≠ [] ∧ e.scope check_641f3b59ba48_15.context = .yes ∧
      e.sameSubject check_641f3b59ba48_15.subject = .yes ∧
      ∀ v ∈ check_641f3b59ba48_15.verbs, e.measure v check_641f3b59ba48_15.subject = .yes) ∧
    review check_641f3b59ba48_15 {e with outcome := f} = ((review check_641f3b59ba48_15 e).1, f check_641f3b59ba48_15.subject) :=
  ⟨recorded_iff check_641f3b59ba48_15 e, outcome_independent check_641f3b59ba48_15 e f⟩
example : tests check_641f3b59ba48_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
