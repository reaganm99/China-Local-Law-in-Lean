import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十四条（节选）　市、区人民政府和江北新区管理机构及其有关部门推动南京都市圈建立产业链知识产权保护机制，建立国内重点区域、重点市场的保护联络机制。
工作措施与目标分列核对
-/
def check_719bc0378481_34 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", ["推动"], "南京都市圈建立产业链知识产权保护机制，建立国内重点区域、重点市场的保护联络机制"⟩
theorem rule_719bc0378481_34 (e : Evidence) (f : String → Fact) :
    ((review check_719bc0378481_34 e).1 = .recorded ↔
      check_719bc0378481_34.verbs ≠ [] ∧ e.scope check_719bc0378481_34.context = .yes ∧
      e.sameSubject check_719bc0378481_34.subject = .yes ∧
      ∀ v ∈ check_719bc0378481_34.verbs, e.measure v check_719bc0378481_34.subject = .yes) ∧
    review check_719bc0378481_34 {e with outcome := f} = ((review check_719bc0378481_34 e).1, f check_719bc0378481_34.subject) :=
  ⟨recorded_iff check_719bc0378481_34 e, outcome_independent check_719bc0378481_34 e f⟩
example : tests check_719bc0378481_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第七条（节选）　本市建立红色文化资源保护利用联席会议制度，统筹红色文化资源保护利用工作，协调跨部门重大事项，研究解决保护利用工作中的重要问题，督促落实红色文化资源保护利用的重要工作。
工作措施与目标分列核对
-/
def check_95c5d8b0a110_7 : Rule :=
  ⟨"本市", ["建立"], "红色文化资源保护利用联席会议制度，统筹红色文化资源保护利用工作，协调跨部门重大事项，研究解决保护利用工作中的重要问题，督促落实红色文化资源保护利用的重要工作"⟩
theorem rule_95c5d8b0a110_7 (e : Evidence) (f : String → Fact) :
    ((review check_95c5d8b0a110_7 e).1 = .recorded ↔
      check_95c5d8b0a110_7.verbs ≠ [] ∧ e.scope check_95c5d8b0a110_7.context = .yes ∧
      e.sameSubject check_95c5d8b0a110_7.subject = .yes ∧
      ∀ v ∈ check_95c5d8b0a110_7.verbs, e.measure v check_95c5d8b0a110_7.subject = .yes) ∧
    review check_95c5d8b0a110_7 {e with outcome := f} = ((review check_95c5d8b0a110_7 e).1, f check_95c5d8b0a110_7.subject) :=
  ⟨recorded_iff check_95c5d8b0a110_7 e, outcome_independent check_95c5d8b0a110_7 e f⟩
example : tests check_95c5d8b0a110_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
