import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十二条（节选）　鼓励和推广机制砂石的生产应用，逐步减少河道采砂量。
两项措施逐项核对
-/
def check_2d43a677dec4_32 : Rule :=
  ⟨"", ["鼓励", "推广"], "机制砂石的生产应用，逐步减少河道采砂量"⟩
theorem rule_2d43a677dec4_32 (e : Evidence) (f : String → Fact) :
    ((review check_2d43a677dec4_32 e).1 = .recorded ↔
      check_2d43a677dec4_32.verbs ≠ [] ∧ e.scope check_2d43a677dec4_32.context = .yes ∧
      e.sameSubject check_2d43a677dec4_32.subject = .yes ∧
      ∀ v ∈ check_2d43a677dec4_32.verbs, e.measure v check_2d43a677dec4_32.subject = .yes) ∧
    review check_2d43a677dec4_32 {e with outcome := f} = ((review check_2d43a677dec4_32 e).1, f check_2d43a677dec4_32.subject) :=
  ⟨recorded_iff check_2d43a677dec4_32 e, outcome_independent check_2d43a677dec4_32 e f⟩
example : tests check_2d43a677dec4_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第六条（节选）　市、县级人民政府鼓励建立多渠道资金筹措机制，通过市场化方式，引导各类市场主体参与生活垃圾源头减量和收集、处理、监督等活动。
工作措施与目标分列核对
-/
def check_1f51a4a674b7_6 : Rule :=
  ⟨"市、县级人民政府", ["鼓励"], "建立多渠道资金筹措机制，通过市场化方式，引导各类市场主体参与生活垃圾源头减量和收集、处理、监督等活动"⟩
theorem rule_1f51a4a674b7_6 (e : Evidence) (f : String → Fact) :
    ((review check_1f51a4a674b7_6 e).1 = .recorded ↔
      check_1f51a4a674b7_6.verbs ≠ [] ∧ e.scope check_1f51a4a674b7_6.context = .yes ∧
      e.sameSubject check_1f51a4a674b7_6.subject = .yes ∧
      ∀ v ∈ check_1f51a4a674b7_6.verbs, e.measure v check_1f51a4a674b7_6.subject = .yes) ∧
    review check_1f51a4a674b7_6 {e with outcome := f} = ((review check_1f51a4a674b7_6 e).1, f check_1f51a4a674b7_6.subject) :=
  ⟨recorded_iff check_1f51a4a674b7_6 e, outcome_independent check_1f51a4a674b7_6 e f⟩
example : tests check_1f51a4a674b7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
