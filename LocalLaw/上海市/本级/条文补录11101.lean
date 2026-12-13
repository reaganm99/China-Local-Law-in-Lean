import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第六十二条（节选）　（五）中心城分区规划是指城市总体规划确定的中心城内各分区的规划，其目标是落实城市总体规划对中心城内土地利用、人口分布、产业布局、基础设施和公共服务设施等提出的要求。
并列工作原则逐项记录
-/
def check_f9563f9fdfd6_62 : Rule :=
  ⟨"（五）中心城分区规划是指城市总体规划确定的中心城内各分区的规划，其目标是落实城市总体规划对中心城内土地利用、人口分布、产业布局、基础设施和公共服务设施等提出的要求。", ["城市总体规划对中心城内土地利用", "人口分布", "产业布局", "基础设施和公共服务设施等提出"], .plain⟩
theorem rule_f9563f9fdfd6_62 (e : Evidence) :
    review check_f9563f9fdfd6_62 e = .recorded ↔ e.scope check_f9563f9fdfd6_62.passage = .yes ∧ e.sameCase = .yes ∧
      check_f9563f9fdfd6_62.items ≠ [] ∧ (∀ x ∈ check_f9563f9fdfd6_62.items, e.item x = .yes) ∧
      relationFact check_f9563f9fdfd6_62 e = .yes :=
  recorded_iff check_f9563f9fdfd6_62 e
example : tests check_f9563f9fdfd6_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_0fb7a48fcc14_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_0fb7a48fcc14_2 (e : Evidence) :
    review check_0fb7a48fcc14_2 e = .recorded ↔ e.scope check_0fb7a48fcc14_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_0fb7a48fcc14_2.items ≠ [] ∧ (∀ x ∈ check_0fb7a48fcc14_2.items, e.item x = .yes) ∧
      relationFact check_0fb7a48fcc14_2 e = .yes :=
  recorded_iff check_0fb7a48fcc14_2 e
example : tests check_0fb7a48fcc14_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三条（节选）　本市铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、行业监管、企业负责、协同管理、社会共治相结合的运行机制。
并列工作原则逐项记录
-/
def check_3e5067337c17_3 : Rule :=
  ⟨"本市铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、行业监管、企业负责、协同管理、社会共治相结合的运行机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_3e5067337c17_3 (e : Evidence) :
    review check_3e5067337c17_3 e = .recorded ↔ e.scope check_3e5067337c17_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_3e5067337c17_3.items ≠ [] ∧ (∀ x ∈ check_3e5067337c17_3.items, e.item x = .yes) ∧
      relationFact check_3e5067337c17_3 e = .yes :=
  recorded_iff check_3e5067337c17_3 e
example : tests check_3e5067337c17_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
