import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第九条（节选）　民政部门会同自然资源、发展改革等部门，根据国土空间总体规划、老年人口分布、老龄化趋势和养老服务需求等情况，按照便民就近、均衡布局的原则编制养老服务设施布局专项规划，经本级人民政府批准后组织实施。
并列工作原则逐项记录
-/
def check_a83ad8cdf931_9 : Rule :=
  ⟨"民政部门会同自然资源、发展改革等部门，根据国土空间总体规划、老年人口分布、老龄化趋势和养老服务需求等情况，按照便民就近、均衡布局的原则编制养老服务设施布局专项规划，经本级人民政府批准后组织实施。", ["便民就近", "均衡布局"], .plain⟩
theorem rule_a83ad8cdf931_9 (e : Evidence) :
    review check_a83ad8cdf931_9 e = .recorded ↔ e.scope check_a83ad8cdf931_9.passage = .yes ∧ e.sameCase = .yes ∧
      check_a83ad8cdf931_9.items ≠ [] ∧ (∀ x ∈ check_a83ad8cdf931_9.items, e.item x = .yes) ∧
      relationFact check_a83ad8cdf931_9 e = .yes :=
  recorded_iff check_a83ad8cdf931_9 e
example : tests check_a83ad8cdf931_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第三条（节选）　化石保护工作贯彻以保护为主、合理利用、加强管理的方针。
并列工作原则逐项记录
-/
def check_936531c486b1_3 : Rule :=
  ⟨"化石保护工作贯彻以保护为主、合理利用、加强管理的方针。", ["以保护为主", "合理利用", "加强管理"], .plain⟩
theorem rule_936531c486b1_3 (e : Evidence) :
    review check_936531c486b1_3 e = .recorded ↔ e.scope check_936531c486b1_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_936531c486b1_3.items ≠ [] ∧ (∀ x ∈ check_936531c486b1_3.items, e.item x = .yes) ∧
      relationFact check_936531c486b1_3 e = .yes :=
  recorded_iff check_936531c486b1_3 e
example : tests check_936531c486b1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
