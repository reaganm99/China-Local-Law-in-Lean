import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十三条（节选）　鼓励发展海港与小清河直达船舶运输，支持发展煤炭、矿石、铝矾土等货物的内河集装箱运输。
工作措施与目标分列核对
-/
def check_be691cf34257_33 : Rule :=
  ⟨"", ["鼓励"], "发展海港与小清河直达船舶运输，支持发展煤炭、矿石、铝矾土等货物的内河集装箱运输"⟩
theorem rule_be691cf34257_33 (e : Evidence) (f : String → Fact) :
    ((review check_be691cf34257_33 e).1 = .recorded ↔
      check_be691cf34257_33.verbs ≠ [] ∧ e.scope check_be691cf34257_33.context = .yes ∧
      e.sameSubject check_be691cf34257_33.subject = .yes ∧
      ∀ v ∈ check_be691cf34257_33.verbs, e.measure v check_be691cf34257_33.subject = .yes) ∧
    review check_be691cf34257_33 {e with outcome := f} = ((review check_be691cf34257_33 e).1, f check_be691cf34257_33.subject) :=
  ⟨recorded_iff check_be691cf34257_33 e, outcome_independent check_be691cf34257_33 e f⟩
example : tests check_be691cf34257_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十二条（节选）　鼓励粮食经营者为农户提供清理、烘干、储存等服务。
工作措施与目标分列核对
-/
def check_3d89f5a2f877_52 : Rule :=
  ⟨"", ["鼓励"], "粮食经营者为农户提供清理、烘干、储存等服务"⟩
theorem rule_3d89f5a2f877_52 (e : Evidence) (f : String → Fact) :
    ((review check_3d89f5a2f877_52 e).1 = .recorded ↔
      check_3d89f5a2f877_52.verbs ≠ [] ∧ e.scope check_3d89f5a2f877_52.context = .yes ∧
      e.sameSubject check_3d89f5a2f877_52.subject = .yes ∧
      ∀ v ∈ check_3d89f5a2f877_52.verbs, e.measure v check_3d89f5a2f877_52.subject = .yes) ∧
    review check_3d89f5a2f877_52 {e with outcome := f} = ((review check_3d89f5a2f877_52 e).1, f check_3d89f5a2f877_52.subject) :=
  ⟨recorded_iff check_3d89f5a2f877_52 e, outcome_independent check_3d89f5a2f877_52 e f⟩
example : tests check_3d89f5a2f877_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
