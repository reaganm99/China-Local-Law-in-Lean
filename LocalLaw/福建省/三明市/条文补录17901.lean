import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第三条（节选）　养犬管理遵循政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_09e3fa417a65_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_09e3fa417a65_3 (e : Evidence) (f : String → Fact) :
    ((review check_09e3fa417a65_3 e).1 = .recorded ↔
      check_09e3fa417a65_3.verbs ≠ [] ∧ e.scope check_09e3fa417a65_3.context = .yes ∧
      e.sameSubject check_09e3fa417a65_3.subject = .yes ∧
      ∀ v ∈ check_09e3fa417a65_3.verbs, e.measure v check_09e3fa417a65_3.subject = .yes) ∧
    review check_09e3fa417a65_3 {e with outcome := f} = ((review check_09e3fa417a65_3 e).1, f check_09e3fa417a65_3.subject) :=
  ⟨recorded_iff check_09e3fa417a65_3 e, outcome_independent check_09e3fa417a65_3 e f⟩
example : tests check_09e3fa417a65_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第二十五条（节选）　加强对名城保护范围内不同时期、不同类型的历史建筑和传统风貌建筑的保护，重点保护体现其核心价值的外观、结构和构件等。
制度和政策行动的记录与成效分核
-/
def check_f75aaeb10db0_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对名城保护范围内不同时期、不同类型的历史建筑和传统风貌建筑的保护，重点保护体现其核心价值的外观、结构和构件等"⟩
theorem rule_f75aaeb10db0_25 (e : Evidence) (f : String → Fact) :
    ((review check_f75aaeb10db0_25 e).1 = .recorded ↔
      check_f75aaeb10db0_25.verbs ≠ [] ∧ e.scope check_f75aaeb10db0_25.context = .yes ∧
      e.sameSubject check_f75aaeb10db0_25.subject = .yes ∧
      ∀ v ∈ check_f75aaeb10db0_25.verbs, e.measure v check_f75aaeb10db0_25.subject = .yes) ∧
    review check_f75aaeb10db0_25 {e with outcome := f} = ((review check_f75aaeb10db0_25 e).1, f check_f75aaeb10db0_25.subject) :=
  ⟨recorded_iff check_f75aaeb10db0_25 e, outcome_independent check_f75aaeb10db0_25 e f⟩
example : tests check_f75aaeb10db0_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
