import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第十一条（节选）　深化深哈对口合作，加强两地项目、资本、人才、技术等方面交流，推进科技成果转化合作机制落地实施，支持企业与深圳市龙头企业、领军企业等开展精准对接合作。
地方行动与政策成效分开记录
-/
def check_d11c90ac11e8_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "深哈对口合作，加强两地项目、资本、人才、技术等方面交流，推进科技成果转化合作机制落地实施，支持企业与深圳市龙头企业、领军企业等开展精准对接合作"⟩
theorem rule_d11c90ac11e8_11 (e : Evidence) (f : String → Fact) :
    ((review check_d11c90ac11e8_11 e).1 = .recorded ↔
      check_d11c90ac11e8_11.verbs ≠ [] ∧ e.scope check_d11c90ac11e8_11.context = .yes ∧
      e.sameSubject check_d11c90ac11e8_11.subject = .yes ∧
      ∀ v ∈ check_d11c90ac11e8_11.verbs, e.measure v check_d11c90ac11e8_11.subject = .yes) ∧
    review check_d11c90ac11e8_11 {e with outcome := f} = ((review check_d11c90ac11e8_11 e).1, f check_d11c90ac11e8_11.subject) :=
  ⟨recorded_iff check_d11c90ac11e8_11 e, outcome_independent check_d11c90ac11e8_11 e f⟩
example : tests check_d11c90ac11e8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
