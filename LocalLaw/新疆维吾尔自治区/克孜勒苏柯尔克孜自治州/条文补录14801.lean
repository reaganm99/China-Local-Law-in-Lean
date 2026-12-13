import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十五条（节选）　鼓励公共停车场、向社会提供停车服务的专用停车场经营者购买停车场责任保险。
工作措施与目标分列核对
-/
def check_f50eb2e5cae2_15 : Rule :=
  ⟨"", ["鼓励"], "公共停车场、向社会提供停车服务的专用停车场经营者购买停车场责任保险"⟩
theorem rule_f50eb2e5cae2_15 (e : Evidence) (f : String → Fact) :
    ((review check_f50eb2e5cae2_15 e).1 = .recorded ↔
      check_f50eb2e5cae2_15.verbs ≠ [] ∧ e.scope check_f50eb2e5cae2_15.context = .yes ∧
      e.sameSubject check_f50eb2e5cae2_15.subject = .yes ∧
      ∀ v ∈ check_f50eb2e5cae2_15.verbs, e.measure v check_f50eb2e5cae2_15.subject = .yes) ∧
    review check_f50eb2e5cae2_15 {e with outcome := f} = ((review check_f50eb2e5cae2_15 e).1, f check_f50eb2e5cae2_15.subject) :=
  ⟨recorded_iff check_f50eb2e5cae2_15 e, outcome_independent check_f50eb2e5cae2_15 e f⟩
example : tests check_f50eb2e5cae2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
