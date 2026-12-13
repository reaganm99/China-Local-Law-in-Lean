import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第四条（节选）　市、县（市、区）人民政府统筹领导中介服务监督管理工作，建立健全部门协同配合、行业组织自律、社会共同监督的中介服务综合监管体系，为形成统一开放、竞争有序的中介服务市场提供服务和支持。
工作措施与目标分列核对
-/
def check_46148f3ee559_4 : Rule :=
  ⟨"市、县（市、区）人民政府", ["统筹"], "领导中介服务监督管理工作，建立健全部门协同配合、行业组织自律、社会共同监督的中介服务综合监管体系，为形成统一开放、竞争有序的中介服务市场提供服务和支持"⟩
theorem rule_46148f3ee559_4 (e : Evidence) (f : String → Fact) :
    ((review check_46148f3ee559_4 e).1 = .recorded ↔
      check_46148f3ee559_4.verbs ≠ [] ∧ e.scope check_46148f3ee559_4.context = .yes ∧
      e.sameSubject check_46148f3ee559_4.subject = .yes ∧
      ∀ v ∈ check_46148f3ee559_4.verbs, e.measure v check_46148f3ee559_4.subject = .yes) ∧
    review check_46148f3ee559_4 {e with outcome := f} = ((review check_46148f3ee559_4 e).1, f check_46148f3ee559_4.subject) :=
  ⟨recorded_iff check_46148f3ee559_4 e, outcome_independent check_46148f3ee559_4 e f⟩
example : tests check_46148f3ee559_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织，通过学术研究、宣传教育、志愿服务、技术支持，设立公益基金、捐赠等方式参与魏长城保护。
两项措施逐项核对
-/
def check_e7cd2e14b1ae_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织，通过学术研究、宣传教育、志愿服务、技术支持，设立公益基金、捐赠等方式参与魏长城保护"⟩
theorem rule_e7cd2e14b1ae_7 (e : Evidence) (f : String → Fact) :
    ((review check_e7cd2e14b1ae_7 e).1 = .recorded ↔
      check_e7cd2e14b1ae_7.verbs ≠ [] ∧ e.scope check_e7cd2e14b1ae_7.context = .yes ∧
      e.sameSubject check_e7cd2e14b1ae_7.subject = .yes ∧
      ∀ v ∈ check_e7cd2e14b1ae_7.verbs, e.measure v check_e7cd2e14b1ae_7.subject = .yes) ∧
    review check_e7cd2e14b1ae_7 {e with outcome := f} = ((review check_e7cd2e14b1ae_7 e).1, f check_e7cd2e14b1ae_7.subject) :=
  ⟨recorded_iff check_e7cd2e14b1ae_7 e, outcome_independent check_e7cd2e14b1ae_7 e f⟩
example : tests check_e7cd2e14b1ae_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十九条（节选）　鼓励支持公民、法人和其他组织开展魏长城主题宣传教育活动，支持新闻媒体开展魏长城保护公益宣传报道，增强全社会长城保护意识。
工作措施与目标分列核对
-/
def check_e7cd2e14b1ae_19 : Rule :=
  ⟨"", ["鼓励"], "支持公民、法人和其他组织开展魏长城主题宣传教育活动，支持新闻媒体开展魏长城保护公益宣传报道，增强全社会长城保护意识"⟩
theorem rule_e7cd2e14b1ae_19 (e : Evidence) (f : String → Fact) :
    ((review check_e7cd2e14b1ae_19 e).1 = .recorded ↔
      check_e7cd2e14b1ae_19.verbs ≠ [] ∧ e.scope check_e7cd2e14b1ae_19.context = .yes ∧
      e.sameSubject check_e7cd2e14b1ae_19.subject = .yes ∧
      ∀ v ∈ check_e7cd2e14b1ae_19.verbs, e.measure v check_e7cd2e14b1ae_19.subject = .yes) ∧
    review check_e7cd2e14b1ae_19 {e with outcome := f} = ((review check_e7cd2e14b1ae_19 e).1, f check_e7cd2e14b1ae_19.subject) :=
  ⟨recorded_iff check_e7cd2e14b1ae_19 e, outcome_independent check_e7cd2e14b1ae_19 e f⟩
example : tests check_e7cd2e14b1ae_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
