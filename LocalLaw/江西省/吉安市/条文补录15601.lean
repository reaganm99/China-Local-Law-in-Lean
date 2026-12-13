import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十四条（节选）　鼓励引导金融机构和社会资本投资“井冈山”农产品区域公用品牌建设。
地方行动与政策成效分开记录
-/
def check_f1694e5fcd24_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "引导金融机构和社会资本投资“井冈山”农产品区域公用品牌建设"⟩
theorem rule_f1694e5fcd24_14 (e : Evidence) (f : String → Fact) :
    ((review check_f1694e5fcd24_14 e).1 = .recorded ↔
      check_f1694e5fcd24_14.verbs ≠ [] ∧ e.scope check_f1694e5fcd24_14.context = .yes ∧
      e.sameSubject check_f1694e5fcd24_14.subject = .yes ∧
      ∀ v ∈ check_f1694e5fcd24_14.verbs, e.measure v check_f1694e5fcd24_14.subject = .yes) ∧
    review check_f1694e5fcd24_14 {e with outcome := f} = ((review check_f1694e5fcd24_14 e).1, f check_f1694e5fcd24_14.subject) :=
  ⟨recorded_iff check_f1694e5fcd24_14 e, outcome_independent check_f1694e5fcd24_14 e f⟩
example : tests check_f1694e5fcd24_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
