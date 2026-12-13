import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十条（节选）　鼓励人群密集的公共场所配备急救药品和器材设施，鼓励临街国家机关、企事业单位、商铺等将内部厕所、车位免费向社会开放，鼓励国家机关、企事业单位、社会组织的文化体育设施免费向社会开放。
专门事项的工作原则与地方行动
-/
def check_ca1911cce052_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "人群密集的公共场所配备急救药品和器材设施，鼓励临街国家机关、企事业单位、商铺等将内部厕所、车位免费向社会开放，鼓励国家机关、企事业单位、社会组织的文化体育设施免费向社会开放"⟩
theorem rule_ca1911cce052_30 (e : Evidence) (f : String → Fact) :
    ((review check_ca1911cce052_30 e).1 = .recorded ↔
      check_ca1911cce052_30.verbs ≠ [] ∧ e.scope check_ca1911cce052_30.context = .yes ∧
      e.sameSubject check_ca1911cce052_30.subject = .yes ∧
      ∀ v ∈ check_ca1911cce052_30.verbs, e.measure v check_ca1911cce052_30.subject = .yes) ∧
    review check_ca1911cce052_30 {e with outcome := f} = ((review check_ca1911cce052_30 e).1, f check_ca1911cce052_30.subject) :=
  ⟨recorded_iff check_ca1911cce052_30 e, outcome_independent check_ca1911cce052_30 e f⟩
example : tests check_ca1911cce052_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
