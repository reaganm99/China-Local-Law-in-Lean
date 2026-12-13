import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十七条（节选）　三海保护管理实行湖（河）长制。
制度和政策行动的记录与成效分核
-/
def check_edd8197f25fa_17 : Rule :=
  ⟨"三海保护管理", ["实行"], "湖（河）长制"⟩
theorem rule_edd8197f25fa_17 (e : Evidence) (f : String → Fact) :
    ((review check_edd8197f25fa_17 e).1 = .recorded ↔
      check_edd8197f25fa_17.verbs ≠ [] ∧ e.scope check_edd8197f25fa_17.context = .yes ∧
      e.sameSubject check_edd8197f25fa_17.subject = .yes ∧
      ∀ v ∈ check_edd8197f25fa_17.verbs, e.measure v check_edd8197f25fa_17.subject = .yes) ∧
    review check_edd8197f25fa_17 {e with outcome := f} = ((review check_edd8197f25fa_17 e).1, f check_edd8197f25fa_17.subject) :=
  ⟨recorded_iff check_edd8197f25fa_17 e, outcome_independent check_edd8197f25fa_17 e f⟩
example : tests check_edd8197f25fa_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第四条（节选）　非遗代表性传承人的保护工作，坚持政府主导、社会参与、保护为主、传承发展的原则。
制度和政策行动的记录与成效分核
-/
def check_9cd403870e4a_4 : Rule :=
  ⟨"非遗代表性传承人的保护工作，", ["坚持"], "政府主导、社会参与、保护为主、传承发展的原则"⟩
theorem rule_9cd403870e4a_4 (e : Evidence) (f : String → Fact) :
    ((review check_9cd403870e4a_4 e).1 = .recorded ↔
      check_9cd403870e4a_4.verbs ≠ [] ∧ e.scope check_9cd403870e4a_4.context = .yes ∧
      e.sameSubject check_9cd403870e4a_4.subject = .yes ∧
      ∀ v ∈ check_9cd403870e4a_4.verbs, e.measure v check_9cd403870e4a_4.subject = .yes) ∧
    review check_9cd403870e4a_4 {e with outcome := f} = ((review check_9cd403870e4a_4 e).1, f check_9cd403870e4a_4.subject) :=
  ⟨recorded_iff check_9cd403870e4a_4 e, outcome_independent check_9cd403870e4a_4 e f⟩
example : tests check_9cd403870e4a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
