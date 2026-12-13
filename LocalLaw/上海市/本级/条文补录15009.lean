import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十三条（节选）　本市持续推进低效建设用地减量化。
工作措施与目标分列核对
-/
def check_94f4eb59eabd_33 : Rule :=
  ⟨"本市持续", ["推进"], "低效建设用地减量化"⟩
theorem rule_94f4eb59eabd_33 (e : Evidence) (f : String → Fact) :
    ((review check_94f4eb59eabd_33 e).1 = .recorded ↔
      check_94f4eb59eabd_33.verbs ≠ [] ∧ e.scope check_94f4eb59eabd_33.context = .yes ∧
      e.sameSubject check_94f4eb59eabd_33.subject = .yes ∧
      ∀ v ∈ check_94f4eb59eabd_33.verbs, e.measure v check_94f4eb59eabd_33.subject = .yes) ∧
    review check_94f4eb59eabd_33 {e with outcome := f} = ((review check_94f4eb59eabd_33 e).1, f check_94f4eb59eabd_33.subject) :=
  ⟨recorded_iff check_94f4eb59eabd_33 e, outcome_independent check_94f4eb59eabd_33 e f⟩
example : tests check_94f4eb59eabd_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十三条（节选）　支持示范区实施生态系统一体化保护和修复，提升区域生态系统质量和稳定性。
工作措施与目标分列核对
-/
def check_5179785fa92b_33 : Rule :=
  ⟨"", ["支持"], "示范区实施生态系统一体化保护和修复，提升区域生态系统质量和稳定性"⟩
theorem rule_5179785fa92b_33 (e : Evidence) (f : String → Fact) :
    ((review check_5179785fa92b_33 e).1 = .recorded ↔
      check_5179785fa92b_33.verbs ≠ [] ∧ e.scope check_5179785fa92b_33.context = .yes ∧
      e.sameSubject check_5179785fa92b_33.subject = .yes ∧
      ∀ v ∈ check_5179785fa92b_33.verbs, e.measure v check_5179785fa92b_33.subject = .yes) ∧
    review check_5179785fa92b_33 {e with outcome := f} = ((review check_5179785fa92b_33 e).1, f check_5179785fa92b_33.subject) :=
  ⟨recorded_iff check_5179785fa92b_33 e, outcome_independent check_5179785fa92b_33 e f⟩
example : tests check_5179785fa92b_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第七条（节选）　本市建立司法鉴定工作衔接协调机制。
工作措施与目标分列核对
-/
def check_48d2c42b3aa9_7 : Rule :=
  ⟨"本市", ["建立"], "司法鉴定工作衔接协调机制"⟩
theorem rule_48d2c42b3aa9_7 (e : Evidence) (f : String → Fact) :
    ((review check_48d2c42b3aa9_7 e).1 = .recorded ↔
      check_48d2c42b3aa9_7.verbs ≠ [] ∧ e.scope check_48d2c42b3aa9_7.context = .yes ∧
      e.sameSubject check_48d2c42b3aa9_7.subject = .yes ∧
      ∀ v ∈ check_48d2c42b3aa9_7.verbs, e.measure v check_48d2c42b3aa9_7.subject = .yes) ∧
    review check_48d2c42b3aa9_7 {e with outcome := f} = ((review check_48d2c42b3aa9_7 e).1, f check_48d2c42b3aa9_7.subject) :=
  ⟨recorded_iff check_48d2c42b3aa9_7 e, outcome_independent check_48d2c42b3aa9_7 e f⟩
example : tests check_48d2c42b3aa9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
