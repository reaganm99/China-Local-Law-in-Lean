import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十二条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_3f94a88eb82f_52 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_3f94a88eb82f_52 (e : Evidence) :
    review check_3f94a88eb82f_52 e = .recorded ↔ e.scope check_3f94a88eb82f_52.passage = .yes ∧ e.sameCase = .yes ∧
      check_3f94a88eb82f_52.items ≠ [] ∧ (∀ x ∈ check_3f94a88eb82f_52.items, e.item x = .yes) ∧
      relationFact check_3f94a88eb82f_52 e = .yes :=
  recorded_iff check_3f94a88eb82f_52 e
example : tests check_3f94a88eb82f_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三条（节选）　城镇燃气管理坚持统筹规划、保障安全、确保供应、规范服务、节能高效、建管并重的原则。
原则的逐项及关联记录
-/
def check_fd9490a6d090_3 : Rule :=
  ⟨"城镇燃气管理坚持统筹规划、保障安全、确保供应、规范服务、节能高效、建管并重的原则。", ["统筹规划", "保障安全", "确保供应", "规范服务", "节能高效", "建管并重"], .link⟩
theorem rule_fd9490a6d090_3 (e : Evidence) :
    review check_fd9490a6d090_3 e = .recorded ↔ e.scope check_fd9490a6d090_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_fd9490a6d090_3.items ≠ [] ∧ (∀ x ∈ check_fd9490a6d090_3.items, e.item x = .yes) ∧
      relationFact check_fd9490a6d090_3 e = .yes :=
  recorded_iff check_fd9490a6d090_3 e
example : tests check_fd9490a6d090_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二条（节选）　居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_39e9a4982da2_2 : Rule :=
  ⟨"居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_39e9a4982da2_2 (e : Evidence) :
    review check_39e9a4982da2_2 e = .recorded ↔ e.scope check_39e9a4982da2_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_39e9a4982da2_2.items ≠ [] ∧ (∀ x ∈ check_39e9a4982da2_2.items, e.item x = .yes) ∧
      relationFact check_39e9a4982da2_2 e = .yes :=
  recorded_iff check_39e9a4982da2_2 e
example : tests check_39e9a4982da2_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十条（节选）　一窗通办事项实行前台综合受理、后台分类办理、统一窗口出件。
并列措施记录核对
-/
def check_8c04426c8c57_40 : Rule :=
  ⟨"一窗通办事项实行前台综合受理、后台分类办理、统一窗口出件。", ["前台综合受理", "后台分类办理", "统一窗口出件"], .series⟩
theorem rule_8c04426c8c57_40 (e : Evidence) :
    review check_8c04426c8c57_40 e = .recorded ↔ e.scope check_8c04426c8c57_40.passage = .yes ∧ e.sameCase = .yes ∧
      check_8c04426c8c57_40.items ≠ [] ∧ (∀ x ∈ check_8c04426c8c57_40.items, e.item x = .yes) ∧
      relationFact check_8c04426c8c57_40 e = .yes :=
  recorded_iff check_8c04426c8c57_40 e
example : tests check_8c04426c8c57_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
