import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四条（节选）　本市建立市人民政府统一领导，市、区分级负责，以区为主，部门联动的基本生态控制线管理体制。
地方措施的行为与目标分别核实
-/
def check_2d0221cc7fc0_4 : Rule :=
  ⟨"本市", ["建立"], "市人民政府统一领导，市、区分级负责，以区为主，部门联动的基本生态控制线管理体制"⟩
theorem rule_2d0221cc7fc0_4 (e : Evidence) (f : String → Fact) :
    ((review check_2d0221cc7fc0_4 e).1 = .recorded ↔
      check_2d0221cc7fc0_4.verbs ≠ [] ∧ e.scope check_2d0221cc7fc0_4.context = .yes ∧
      e.sameSubject check_2d0221cc7fc0_4.subject = .yes ∧
      ∀ v ∈ check_2d0221cc7fc0_4.verbs, e.measure v check_2d0221cc7fc0_4.subject = .yes) ∧
    review check_2d0221cc7fc0_4 {e with outcome := f} = ((review check_2d0221cc7fc0_4 e).1, f check_2d0221cc7fc0_4.subject) :=
  ⟨recorded_iff check_2d0221cc7fc0_4 e, outcome_independent check_2d0221cc7fc0_4 e f⟩
example : tests check_2d0221cc7fc0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
