import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第六条（节选）　法律规定的机关、单位、有关组织和个人，依法采取生态环境损害赔偿诉讼、环境公益诉讼、环境侵权责任诉讼等方式促进硒资源的保护、利用与管理工作。
地方治理明确措施的记录
-/
def check_cb192b0190a6_6 : Rule :=
  ⟨"法律规定的机关、单位、有关组织和个人，依法", ["采取"], "生态环境损害赔偿诉讼、环境公益诉讼、环境侵权责任诉讼等方式促进硒资源的保护、利用与管理工作"⟩
theorem rule_cb192b0190a6_6 (e : Evidence) (f : String → Fact) :
    ((review check_cb192b0190a6_6 e).1 = .recorded ↔
      check_cb192b0190a6_6.verbs ≠ [] ∧ e.scope check_cb192b0190a6_6.context = .yes ∧
      e.sameSubject check_cb192b0190a6_6.subject = .yes ∧
      ∀ v ∈ check_cb192b0190a6_6.verbs, e.measure v check_cb192b0190a6_6.subject = .yes) ∧
    review check_cb192b0190a6_6 {e with outcome := f} = ((review check_cb192b0190a6_6 e).1, f check_cb192b0190a6_6.subject) :=
  ⟨recorded_iff check_cb192b0190a6_6 e, outcome_independent check_cb192b0190a6_6 e f⟩
example : tests check_cb192b0190a6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
