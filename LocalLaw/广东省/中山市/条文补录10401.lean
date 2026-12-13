import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第五条（节选）　本市有序推进智慧交通城市建设，通过建立统一的停车信息综合服务平台，促进停车管理与互联网融合，提高停车场管理的智能化、信息化水平。
工作措施与目标分列核对
-/
def check_f0c272dc9683_5 : Rule :=
  ⟨"本市有序", ["推进"], "智慧交通城市建设，通过建立统一的停车信息综合服务平台，促进停车管理与互联网融合，提高停车场管理的智能化、信息化水平"⟩
theorem rule_f0c272dc9683_5 (e : Evidence) (f : String → Fact) :
    ((review check_f0c272dc9683_5 e).1 = .recorded ↔
      check_f0c272dc9683_5.verbs ≠ [] ∧ e.scope check_f0c272dc9683_5.context = .yes ∧
      e.sameSubject check_f0c272dc9683_5.subject = .yes ∧
      ∀ v ∈ check_f0c272dc9683_5.verbs, e.measure v check_f0c272dc9683_5.subject = .yes) ∧
    review check_f0c272dc9683_5 {e with outcome := f} = ((review check_f0c272dc9683_5 e).1, f check_f0c272dc9683_5.subject) :=
  ⟨recorded_iff check_f0c272dc9683_5 e, outcome_independent check_f0c272dc9683_5 e f⟩
example : tests check_f0c272dc9683_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_b88b5d80b6ad_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_b88b5d80b6ad_4 (e : Evidence) (f : String → Fact) :
    ((review check_b88b5d80b6ad_4 e).1 = .recorded ↔
      check_b88b5d80b6ad_4.verbs ≠ [] ∧ e.scope check_b88b5d80b6ad_4.context = .yes ∧
      e.sameSubject check_b88b5d80b6ad_4.subject = .yes ∧
      ∀ v ∈ check_b88b5d80b6ad_4.verbs, e.measure v check_b88b5d80b6ad_4.subject = .yes) ∧
    review check_b88b5d80b6ad_4 {e with outcome := f} = ((review check_b88b5d80b6ad_4 e).1, f check_b88b5d80b6ad_4.subject) :=
  ⟨recorded_iff check_b88b5d80b6ad_4 e, outcome_independent check_b88b5d80b6ad_4 e f⟩
example : tests check_b88b5d80b6ad_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第十三条（节选）　鼓励和支持本市科研单位、高等院校、企业等与珠海市、江门市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术。
两项措施逐项核对
-/
def check_aaae104b5097_13 : Rule :=
  ⟨"", ["鼓励", "支持"], "本市科研单位、高等院校、企业等与珠海市、江门市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术"⟩
theorem rule_aaae104b5097_13 (e : Evidence) (f : String → Fact) :
    ((review check_aaae104b5097_13 e).1 = .recorded ↔
      check_aaae104b5097_13.verbs ≠ [] ∧ e.scope check_aaae104b5097_13.context = .yes ∧
      e.sameSubject check_aaae104b5097_13.subject = .yes ∧
      ∀ v ∈ check_aaae104b5097_13.verbs, e.measure v check_aaae104b5097_13.subject = .yes) ∧
    review check_aaae104b5097_13 {e with outcome := f} = ((review check_aaae104b5097_13 e).1, f check_aaae104b5097_13.subject) :=
  ⟨recorded_iff check_aaae104b5097_13 e, outcome_independent check_aaae104b5097_13 e f⟩
example : tests check_aaae104b5097_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
