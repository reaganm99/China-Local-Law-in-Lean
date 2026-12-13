import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十四条（节选）　自治区支持科技企业孵化器、大学科技园等科技企业孵化机构发展，为初创期科技型中小企业提供孵化场地、资金支持、创业辅导、研究开发与管理咨询等服务。
工作措施与目标分列核对
-/
def check_62a7c8aac3fc_34 : Rule :=
  ⟨"自治区", ["支持"], "科技企业孵化器、大学科技园等科技企业孵化机构发展，为初创期科技型中小企业提供孵化场地、资金支持、创业辅导、研究开发与管理咨询等服务"⟩
theorem rule_62a7c8aac3fc_34 (e : Evidence) (f : String → Fact) :
    ((review check_62a7c8aac3fc_34 e).1 = .recorded ↔
      check_62a7c8aac3fc_34.verbs ≠ [] ∧ e.scope check_62a7c8aac3fc_34.context = .yes ∧
      e.sameSubject check_62a7c8aac3fc_34.subject = .yes ∧
      ∀ v ∈ check_62a7c8aac3fc_34.verbs, e.measure v check_62a7c8aac3fc_34.subject = .yes) ∧
    review check_62a7c8aac3fc_34 {e with outcome := f} = ((review check_62a7c8aac3fc_34 e).1, f check_62a7c8aac3fc_34.subject) :=
  ⟨recorded_iff check_62a7c8aac3fc_34 e, outcome_independent check_62a7c8aac3fc_34 e f⟩
example : tests check_62a7c8aac3fc_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第七条（节选）　自治区鼓励、支持一切组织和个人对损害消费者合法权益的行为进行社会监督。
两项措施逐项核对
-/
def check_eb986fca3ed3_7 : Rule :=
  ⟨"自治区", ["鼓励", "支持"], "一切组织和个人对损害消费者合法权益的行为进行社会监督"⟩
theorem rule_eb986fca3ed3_7 (e : Evidence) (f : String → Fact) :
    ((review check_eb986fca3ed3_7 e).1 = .recorded ↔
      check_eb986fca3ed3_7.verbs ≠ [] ∧ e.scope check_eb986fca3ed3_7.context = .yes ∧
      e.sameSubject check_eb986fca3ed3_7.subject = .yes ∧
      ∀ v ∈ check_eb986fca3ed3_7.verbs, e.measure v check_eb986fca3ed3_7.subject = .yes) ∧
    review check_eb986fca3ed3_7 {e with outcome := f} = ((review check_eb986fca3ed3_7 e).1, f check_eb986fca3ed3_7.subject) :=
  ⟨recorded_iff check_eb986fca3ed3_7 e, outcome_independent check_eb986fca3ed3_7 e f⟩
example : tests check_eb986fca3ed3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
