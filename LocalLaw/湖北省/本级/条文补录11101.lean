import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d83a689ed2cf_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d83a689ed2cf_2 (e : Evidence) :
    review check_d83a689ed2cf_2 e = .recorded ↔ e.scope check_d83a689ed2cf_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d83a689ed2cf_2.items ≠ [] ∧ (∀ x ∈ check_d83a689ed2cf_2.items, e.item x = .yes) ∧
      relationFact check_d83a689ed2cf_2 e = .yes :=
  recorded_iff check_d83a689ed2cf_2 e
example : tests check_d83a689ed2cf_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三条（节选）　就业是民生之本，把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持政府促进就业、劳动者自主择业、市场调节就业的方针，以创业带动就业，多渠道扩大就业。
并列工作原则逐项记录
-/
def check_436973e351c5_3 : Rule :=
  ⟨"就业是民生之本，把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持政府促进就业、劳动者自主择业、市场调节就业的方针，以创业带动就业，多渠道扩大就业。", ["政府促进就业", "劳动者自主择业", "市场调节就业"], .plain⟩
theorem rule_436973e351c5_3 (e : Evidence) :
    review check_436973e351c5_3 e = .recorded ↔ e.scope check_436973e351c5_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_436973e351c5_3.items ≠ [] ∧ (∀ x ∈ check_436973e351c5_3.items, e.item x = .yes) ∧
      relationFact check_436973e351c5_3 e = .yes :=
  recorded_iff check_436973e351c5_3 e
example : tests check_436973e351c5_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三条（节选）　知识产权促进和保护坚持质量优先、依法保护、激励创新、开放合作、系统协同，全面提升知识产权创造、运用、保护、管理和服务水平。
并列措施记录核对
-/
def check_770b46c47394_3 : Rule :=
  ⟨"知识产权促进和保护坚持质量优先、依法保护、激励创新、开放合作、系统协同，全面提升知识产权创造、运用、保护、管理和服务水平。", ["质量优先", "依法保护", "激励创新", "开放合作", "系统协同"], .series⟩
theorem rule_770b46c47394_3 (e : Evidence) :
    review check_770b46c47394_3 e = .recorded ↔ e.scope check_770b46c47394_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_770b46c47394_3.items ≠ [] ∧ (∀ x ∈ check_770b46c47394_3.items, e.item x = .yes) ∧
      relationFact check_770b46c47394_3 e = .yes :=
  recorded_iff check_770b46c47394_3 e
example : tests check_770b46c47394_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三条（节选）　铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全党委领导、政府统筹、企业负责、行业监管、多方协同、社会共治的工作机制。
并列工作原则逐项记录
-/
def check_de1fa597a792_3 : Rule :=
  ⟨"铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全党委领导、政府统筹、企业负责、行业监管、多方协同、社会共治的工作机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_de1fa597a792_3 (e : Evidence) :
    review check_de1fa597a792_3 e = .recorded ↔ e.scope check_de1fa597a792_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_de1fa597a792_3.items ≠ [] ∧ (∀ x ∈ check_de1fa597a792_3.items, e.item x = .yes) ∧
      relationFact check_de1fa597a792_3 e = .yes :=
  recorded_iff check_de1fa597a792_3 e
example : tests check_de1fa597a792_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
