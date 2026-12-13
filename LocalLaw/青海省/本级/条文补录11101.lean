import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_e847b4816944_10 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_e847b4816944_10 (e : Evidence) :
    review check_e847b4816944_10 e = .recorded ↔ e.scope check_e847b4816944_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_e847b4816944_10.items ≠ [] ∧ (∀ x ∈ check_e847b4816944_10.items, e.item x = .yes) ∧
      relationFact check_e847b4816944_10 e = .yes :=
  recorded_iff check_e847b4816944_10 e
example : tests check_e847b4816944_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第四条（节选）　省人民政府向省人大常委会报告国有资产管理情况要区分各类国有资产不同情况，坚持清产核资、突出重点、先易后难、稳步推进。
并列措施记录核对
-/
def check_cf03917619ca_4 : Rule :=
  ⟨"省人民政府向省人大常委会报告国有资产管理情况要区分各类国有资产不同情况，坚持清产核资、突出重点、先易后难、稳步推进。", ["清产核资", "突出重点", "先易后难", "稳步推进"], .series⟩
theorem rule_cf03917619ca_4 (e : Evidence) :
    review check_cf03917619ca_4 e = .recorded ↔ e.scope check_cf03917619ca_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_cf03917619ca_4.items ≠ [] ∧ (∀ x ∈ check_cf03917619ca_4.items, e.item x = .yes) ∧
      relationFact check_cf03917619ca_4 e = .yes :=
  recorded_iff check_cf03917619ca_4 e
example : tests check_cf03917619ca_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_655de84c6799_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_655de84c6799_2 (e : Evidence) :
    review check_655de84c6799_2 e = .recorded ↔ e.scope check_655de84c6799_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_655de84c6799_2.items ≠ [] ∧ (∀ x ∈ check_655de84c6799_2.items, e.item x = .yes) ∧
      relationFact check_655de84c6799_2 e = .yes :=
  recorded_iff check_655de84c6799_2 e
example : tests check_655de84c6799_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。
并列工作原则逐项记录
-/
def check_c2d07e3a94ca_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。", ["预防为主", "保护优先", "全面规划", "综合治理", "因地制宜", "突出重点", "科学管理", "注重效益"], .plain⟩
theorem rule_c2d07e3a94ca_3 (e : Evidence) :
    review check_c2d07e3a94ca_3 e = .recorded ↔ e.scope check_c2d07e3a94ca_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_c2d07e3a94ca_3.items ≠ [] ∧ (∀ x ∈ check_c2d07e3a94ca_3.items, e.item x = .yes) ∧
      relationFact check_c2d07e3a94ca_3 e = .yes :=
  recorded_iff check_c2d07e3a94ca_3 e
example : tests check_c2d07e3a94ca_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
