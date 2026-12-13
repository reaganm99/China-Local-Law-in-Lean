import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三条（节选）　省人民政府根据国家促进中小企业发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，激发中小企业活力，促进中小企业可持续发展。
并列工作原则逐项记录
-/
def check_29f2b5dcb97a_3 : Rule :=
  ⟨"省人民政府根据国家促进中小企业发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，激发中小企业活力，促进中小企业可持续发展。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_29f2b5dcb97a_3 (e : Evidence) :
    review check_29f2b5dcb97a_3 e = .recorded ↔ e.scope check_29f2b5dcb97a_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_29f2b5dcb97a_3.items ≠ [] ∧ (∀ x ∈ check_29f2b5dcb97a_3.items, e.item x = .yes) ∧
      relationFact check_29f2b5dcb97a_3 e = .yes :=
  recorded_iff check_29f2b5dcb97a_3 e
example : tests check_29f2b5dcb97a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十一条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_cd18224d19e5_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_cd18224d19e5_11 (e : Evidence) :
    review check_cd18224d19e5_11 e = .recorded ↔ e.scope check_cd18224d19e5_11.passage = .yes ∧ e.sameCase = .yes ∧
      check_cd18224d19e5_11.items ≠ [] ∧ (∀ x ∈ check_cd18224d19e5_11.items, e.item x = .yes) ∧
      relationFact check_cd18224d19e5_11 e = .yes :=
  recorded_iff check_cd18224d19e5_11 e
example : tests check_cd18224d19e5_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_0b03233960e6_3 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_0b03233960e6_3 (e : Evidence) :
    review check_0b03233960e6_3 e = .recorded ↔ e.scope check_0b03233960e6_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_0b03233960e6_3.items ≠ [] ∧ (∀ x ∈ check_0b03233960e6_3.items, e.item x = .yes) ∧
      relationFact check_0b03233960e6_3 e = .yes :=
  recorded_iff check_0b03233960e6_3 e
example : tests check_0b03233960e6_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十条（节选）　各级人民代表大会和县级以上人民代表大会常务委员会依照法定职权，在各项工作中落实铸牢中华民族共同体意识、推进中华民族共同体建设的要求。
并列工作原则逐项记录
-/
def check_a981f432ac65_10 : Rule :=
  ⟨"各级人民代表大会和县级以上人民代表大会常务委员会依照法定职权，在各项工作中落实铸牢中华民族共同体意识、推进中华民族共同体建设的要求。", ["铸牢中华民族共同体意识", "推进中华民族共同体建设"], .plain⟩
theorem rule_a981f432ac65_10 (e : Evidence) :
    review check_a981f432ac65_10 e = .recorded ↔ e.scope check_a981f432ac65_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_a981f432ac65_10.items ≠ [] ∧ (∀ x ∈ check_a981f432ac65_10.items, e.item x = .yes) ∧
      relationFact check_a981f432ac65_10 e = .yes :=
  recorded_iff check_a981f432ac65_10 e
example : tests check_a981f432ac65_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
