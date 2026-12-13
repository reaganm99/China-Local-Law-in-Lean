import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三条（节选）　本市坚持保护和激发市场主体活力，坚持营造公开透明、公平惠及的政务环境，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针。
并列工作原则逐项记录
-/
def check_6c2c6488da41_3 : Rule :=
  ⟨"本市坚持保护和激发市场主体活力，坚持营造公开透明、公平惠及的政务环境，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_6c2c6488da41_3 (e : Evidence) :
    review check_6c2c6488da41_3 e = .recorded ↔ e.scope check_6c2c6488da41_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_6c2c6488da41_3.items ≠ [] ∧ (∀ x ∈ check_6c2c6488da41_3.items, e.item x = .yes) ∧
      relationFact check_6c2c6488da41_3 e = .yes :=
  recorded_iff check_6c2c6488da41_3 e
example : tests check_6c2c6488da41_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十三条（节选）　排污单位的重点大气污染物排放总量由环境保护行政主管部门根据本市大气污染物排放和控制标准、清洁生产水平、重点大气污染物排放总量控制要求、产业布局和结构优化等因素，按照公开、公平、公正的原则核定。
并列工作原则逐项记录
-/
def check_070b03337fb1_43 : Rule :=
  ⟨"排污单位的重点大气污染物排放总量由环境保护行政主管部门根据本市大气污染物排放和控制标准、清洁生产水平、重点大气污染物排放总量控制要求、产业布局和结构优化等因素，按照公开、公平、公正的原则核定。", ["公开", "公平", "公正"], .plain⟩
theorem rule_070b03337fb1_43 (e : Evidence) :
    review check_070b03337fb1_43 e = .recorded ↔ e.scope check_070b03337fb1_43.passage = .yes ∧ e.sameCase = .yes ∧
      check_070b03337fb1_43.items ≠ [] ∧ (∀ x ∈ check_070b03337fb1_43.items, e.item x = .yes) ∧
      relationFact check_070b03337fb1_43 e = .yes :=
  recorded_iff check_070b03337fb1_43 e
example : tests check_070b03337fb1_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第二条（节选）　居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d951e40849cc_2 : Rule :=
  ⟨"居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d951e40849cc_2 (e : Evidence) :
    review check_d951e40849cc_2 e = .recorded ↔ e.scope check_d951e40849cc_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d951e40849cc_2.items ≠ [] ∧ (∀ x ∈ check_d951e40849cc_2.items, e.item x = .yes) ∧
      relationFact check_d951e40849cc_2 e = .yes :=
  recorded_iff check_d951e40849cc_2 e
example : tests check_d951e40849cc_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二条（节选）　村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_7a1c3c943ebe_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_7a1c3c943ebe_2 (e : Evidence) :
    review check_7a1c3c943ebe_2 e = .recorded ↔ e.scope check_7a1c3c943ebe_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_7a1c3c943ebe_2.items ≠ [] ∧ (∀ x ∈ check_7a1c3c943ebe_2.items, e.item x = .yes) ∧
      relationFact check_7a1c3c943ebe_2 e = .yes :=
  recorded_iff check_7a1c3c943ebe_2 e
example : tests check_7a1c3c943ebe_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二条（节选）　本市防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益和防汛与抗旱相结合的原则，兴利除害，确保首都安全。
原则的逐项及关联记录
-/
def check_48a8b1488034_2 : Rule :=
  ⟨"本市防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益和防汛与抗旱相结合的原则，兴利除害，确保首都安全。", ["全面规划", "统筹兼顾", "预防为主", "综合治理", "局部利益服从全局利益和防汛与抗旱相结合"], .link⟩
theorem rule_48a8b1488034_2 (e : Evidence) :
    review check_48a8b1488034_2 e = .recorded ↔ e.scope check_48a8b1488034_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_48a8b1488034_2.items ≠ [] ∧ (∀ x ∈ check_48a8b1488034_2.items, e.item x = .yes) ∧
      relationFact check_48a8b1488034_2 e = .yes :=
  recorded_iff check_48a8b1488034_2 e
example : tests check_48a8b1488034_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第四条（节选）　本市对域内长城实行整体保护、分段管理、逐级负责。
并列措施记录核对
-/
def check_d89de885c8e2_4 : Rule :=
  ⟨"本市对域内长城实行整体保护、分段管理、逐级负责。", ["整体保护", "分段管理", "逐级负责"], .series⟩
theorem rule_d89de885c8e2_4 (e : Evidence) :
    review check_d89de885c8e2_4 e = .recorded ↔ e.scope check_d89de885c8e2_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_d89de885c8e2_4.items ≠ [] ∧ (∀ x ∈ check_d89de885c8e2_4.items, e.item x = .yes) ∧
      relationFact check_d89de885c8e2_4 e = .yes :=
  recorded_iff check_d89de885c8e2_4 e
example : tests check_d89de885c8e2_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
