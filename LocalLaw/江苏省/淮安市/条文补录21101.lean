import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第二十八条（节选）　按照直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式分类推进证照分离改革，实施涉企经营许可事项全覆盖清单管理。
地方治理明确措施的记录
-/
def check_86e46b5115c1_28 : Rule :=
  ⟨"按照直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式分类推进证照分离改革，", ["实施"], "涉企经营许可事项全覆盖清单管理"⟩
theorem rule_86e46b5115c1_28 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_28 e).1 = .recorded ↔
      check_86e46b5115c1_28.verbs ≠ [] ∧ e.scope check_86e46b5115c1_28.context = .yes ∧
      e.sameSubject check_86e46b5115c1_28.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_28.verbs, e.measure v check_86e46b5115c1_28.subject = .yes) ∧
    review check_86e46b5115c1_28 {e with outcome := f} = ((review check_86e46b5115c1_28 e).1, f check_86e46b5115c1_28.subject) :=
  ⟨recorded_iff check_86e46b5115c1_28 e, outcome_independent check_86e46b5115c1_28 e f⟩
example : tests check_86e46b5115c1_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十四条（节选）　鼓励单位和个人利用大运河沿线非物质文化遗产开发具有地方特色的文化创意产品，支持和帮助实施生产性保护的非物质文化遗产项目开展产品宣传，建立产品销售渠道和展示平台，扩大传承人群和消费人群，促进大运河沿线非物质文化遗产更好融入现代生活。
地方治理明确措施的记录
-/
def check_6d9eb4f7537e_34 : Rule :=
  ⟨"鼓励单位和个人利用大运河沿线非物质文化遗产开发具有地方特色的文化创意产品，支持和帮助实施生产性保护的非物质文化遗产项目开展产品宣传，", ["建立"], "产品销售渠道和展示平台"⟩
theorem rule_6d9eb4f7537e_34 (e : Evidence) (f : String → Fact) :
    ((review check_6d9eb4f7537e_34 e).1 = .recorded ↔
      check_6d9eb4f7537e_34.verbs ≠ [] ∧ e.scope check_6d9eb4f7537e_34.context = .yes ∧
      e.sameSubject check_6d9eb4f7537e_34.subject = .yes ∧
      ∀ v ∈ check_6d9eb4f7537e_34.verbs, e.measure v check_6d9eb4f7537e_34.subject = .yes) ∧
    review check_6d9eb4f7537e_34 {e with outcome := f} = ((review check_6d9eb4f7537e_34 e).1, f check_6d9eb4f7537e_34.subject) :=
  ⟨recorded_iff check_6d9eb4f7537e_34 e, outcome_independent check_6d9eb4f7537e_34 e f⟩
example : tests check_6d9eb4f7537e_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
