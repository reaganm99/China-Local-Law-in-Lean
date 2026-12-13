import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十二条（节选）　本市推行一点接入、一次申报、一次办结的国际贸易“单一窗口”制度，实现监管部门之间信息互换、监管互认、执法互助。
地方行动与政策成效分开记录
-/
def check_83876447cc30_32 : Rule :=
  ⟨"本市", ["推行"], "一点接入、一次申报、一次办结的国际贸易“单一窗口”制度，实现监管部门之间信息互换、监管互认、执法互助"⟩
theorem rule_83876447cc30_32 (e : Evidence) (f : String → Fact) :
    ((review check_83876447cc30_32 e).1 = .recorded ↔
      check_83876447cc30_32.verbs ≠ [] ∧ e.scope check_83876447cc30_32.context = .yes ∧
      e.sameSubject check_83876447cc30_32.subject = .yes ∧
      ∀ v ∈ check_83876447cc30_32.verbs, e.measure v check_83876447cc30_32.subject = .yes) ∧
    review check_83876447cc30_32 {e with outcome := f} = ((review check_83876447cc30_32 e).1, f check_83876447cc30_32.subject) :=
  ⟨recorded_iff check_83876447cc30_32 e, outcome_independent check_83876447cc30_32 e f⟩
example : tests check_83876447cc30_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第八条（节选）　本市推行电梯“保险+服务”管理模式，鼓励投保电梯综合保险，为电梯全生命周期安全运行提供保障。
地方行动与政策成效分开记录
-/
def check_43edd8188fe4_8 : Rule :=
  ⟨"本市", ["推行"], "电梯“保险+服务”管理模式，鼓励投保电梯综合保险，为电梯全生命周期安全运行提供保障"⟩
theorem rule_43edd8188fe4_8 (e : Evidence) (f : String → Fact) :
    ((review check_43edd8188fe4_8 e).1 = .recorded ↔
      check_43edd8188fe4_8.verbs ≠ [] ∧ e.scope check_43edd8188fe4_8.context = .yes ∧
      e.sameSubject check_43edd8188fe4_8.subject = .yes ∧
      ∀ v ∈ check_43edd8188fe4_8.verbs, e.measure v check_43edd8188fe4_8.subject = .yes) ∧
    review check_43edd8188fe4_8 {e with outcome := f} = ((review check_43edd8188fe4_8 e).1, f check_43edd8188fe4_8.subject) :=
  ⟨recorded_iff check_43edd8188fe4_8 e, outcome_independent check_43edd8188fe4_8 e f⟩
example : tests check_43edd8188fe4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
