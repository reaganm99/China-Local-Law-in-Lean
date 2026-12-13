import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第三条（节选）　乡村人居环境改善工作坚持政府主导、群众参与、因地制宜、建管并重的原则。
制度和政策行动的记录与成效分核
-/
def check_cea68238e033_3 : Rule :=
  ⟨"乡村人居环境改善工作", ["坚持"], "政府主导、群众参与、因地制宜、建管并重的原则"⟩
theorem rule_cea68238e033_3 (e : Evidence) (f : String → Fact) :
    ((review check_cea68238e033_3 e).1 = .recorded ↔
      check_cea68238e033_3.verbs ≠ [] ∧ e.scope check_cea68238e033_3.context = .yes ∧
      e.sameSubject check_cea68238e033_3.subject = .yes ∧
      ∀ v ∈ check_cea68238e033_3.verbs, e.measure v check_cea68238e033_3.subject = .yes) ∧
    review check_cea68238e033_3 {e with outcome := f} = ((review check_cea68238e033_3 e).1, f check_cea68238e033_3.subject) :=
  ⟨recorded_iff check_cea68238e033_3 e, outcome_independent check_cea68238e033_3 e f⟩
example : tests check_cea68238e033_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第四条（节选）　古淮河保护坚持政府主导、社会参与、统筹规划、生态优先、合理利用的原则。
制度和政策行动的记录与成效分核
-/
def check_886a0c835495_4 : Rule :=
  ⟨"古淮河保护", ["坚持"], "政府主导、社会参与、统筹规划、生态优先、合理利用的原则"⟩
theorem rule_886a0c835495_4 (e : Evidence) (f : String → Fact) :
    ((review check_886a0c835495_4 e).1 = .recorded ↔
      check_886a0c835495_4.verbs ≠ [] ∧ e.scope check_886a0c835495_4.context = .yes ∧
      e.sameSubject check_886a0c835495_4.subject = .yes ∧
      ∀ v ∈ check_886a0c835495_4.verbs, e.measure v check_886a0c835495_4.subject = .yes) ∧
    review check_886a0c835495_4 {e with outcome := f} = ((review check_886a0c835495_4 e).1, f check_886a0c835495_4.subject) :=
  ⟨recorded_iff check_886a0c835495_4 e, outcome_independent check_886a0c835495_4 e f⟩
example : tests check_886a0c835495_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三条（节选）　文明行为促进坚持党委统一领导、政府组织实施、社会参与、奖惩并举、系统推进的原则。
制度和政策行动的记录与成效分核
-/
def check_da58e444018b_3 : Rule :=
  ⟨"文明行为促进", ["坚持"], "党委统一领导、政府组织实施、社会参与、奖惩并举、系统推进的原则"⟩
theorem rule_da58e444018b_3 (e : Evidence) (f : String → Fact) :
    ((review check_da58e444018b_3 e).1 = .recorded ↔
      check_da58e444018b_3.verbs ≠ [] ∧ e.scope check_da58e444018b_3.context = .yes ∧
      e.sameSubject check_da58e444018b_3.subject = .yes ∧
      ∀ v ∈ check_da58e444018b_3.verbs, e.measure v check_da58e444018b_3.subject = .yes) ∧
    review check_da58e444018b_3 {e with outcome := f} = ((review check_da58e444018b_3 e).1, f check_da58e444018b_3.subject) :=
  ⟨recorded_iff check_da58e444018b_3 e, outcome_independent check_da58e444018b_3 e f⟩
example : tests check_da58e444018b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
