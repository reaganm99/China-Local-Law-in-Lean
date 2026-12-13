import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十四条（节选）　实行垃圾分类，及时收集、清运垃圾；
地方行动与政策成效分开记录
-/
def check_6ec67b33b8f9_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "垃圾分类，及时收集、清运垃圾"⟩
theorem rule_6ec67b33b8f9_24 (e : Evidence) (f : String → Fact) :
    ((review check_6ec67b33b8f9_24 e).1 = .recorded ↔
      check_6ec67b33b8f9_24.verbs ≠ [] ∧ e.scope check_6ec67b33b8f9_24.context = .yes ∧
      e.sameSubject check_6ec67b33b8f9_24.subject = .yes ∧
      ∀ v ∈ check_6ec67b33b8f9_24.verbs, e.measure v check_6ec67b33b8f9_24.subject = .yes) ∧
    review check_6ec67b33b8f9_24 {e with outcome := f} = ((review check_6ec67b33b8f9_24 e).1, f check_6ec67b33b8f9_24.subject) :=
  ⟨recorded_iff check_6ec67b33b8f9_24 e, outcome_independent check_6ec67b33b8f9_24 e f⟩
example : tests check_6ec67b33b8f9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第四条（节选）　建立停车信息管理平台，推动机动车停车的智能化、信息化建设，提高停车服务、管理的科技化水平。
地方行动与政策成效分开记录
-/
def check_ccf69c6c2aaf_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "停车信息管理平台，推动机动车停车的智能化、信息化建设，提高停车服务、管理的科技化水平"⟩
theorem rule_ccf69c6c2aaf_4 (e : Evidence) (f : String → Fact) :
    ((review check_ccf69c6c2aaf_4 e).1 = .recorded ↔
      check_ccf69c6c2aaf_4.verbs ≠ [] ∧ e.scope check_ccf69c6c2aaf_4.context = .yes ∧
      e.sameSubject check_ccf69c6c2aaf_4.subject = .yes ∧
      ∀ v ∈ check_ccf69c6c2aaf_4.verbs, e.measure v check_ccf69c6c2aaf_4.subject = .yes) ∧
    review check_ccf69c6c2aaf_4 {e with outcome := f} = ((review check_ccf69c6c2aaf_4 e).1, f check_ccf69c6c2aaf_4.subject) :=
  ⟨recorded_iff check_ccf69c6c2aaf_4 e, outcome_independent check_ccf69c6c2aaf_4 e f⟩
example : tests check_ccf69c6c2aaf_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
