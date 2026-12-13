import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十二条（节选）　市、区人民政府鼓励企业、社会组织将依法收集、存储的非公共数据纳入城市大数据平台，引导数据资源的共享和开放，促进公共数据与非公共数据的融合共用、创新利用。
工作措施与目标分列核对
-/
def check_5c48229f8231_12 : Rule :=
  ⟨"市、区人民政府", ["鼓励"], "企业、社会组织将依法收集、存储的非公共数据纳入城市大数据平台，引导数据资源的共享和开放，促进公共数据与非公共数据的融合共用、创新利用"⟩
theorem rule_5c48229f8231_12 (e : Evidence) (f : String → Fact) :
    ((review check_5c48229f8231_12 e).1 = .recorded ↔
      check_5c48229f8231_12.verbs ≠ [] ∧ e.scope check_5c48229f8231_12.context = .yes ∧
      e.sameSubject check_5c48229f8231_12.subject = .yes ∧
      ∀ v ∈ check_5c48229f8231_12.verbs, e.measure v check_5c48229f8231_12.subject = .yes) ∧
    review check_5c48229f8231_12 {e with outcome := f} = ((review check_5c48229f8231_12 e).1, f check_5c48229f8231_12.subject) :=
  ⟨recorded_iff check_5c48229f8231_12 e, outcome_independent check_5c48229f8231_12 e f⟩
example : tests check_5c48229f8231_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
