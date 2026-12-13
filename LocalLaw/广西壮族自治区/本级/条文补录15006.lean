import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十四条（节选）　鼓励志愿服务组织、志愿者到革命老区、少数民族地区、边境地区、大石山区、贫困地区开展志愿服务活动。
工作措施与目标分列核对
-/
def check_36cb7aec25a5_24 : Rule :=
  ⟨"", ["鼓励"], "志愿服务组织、志愿者到革命老区、少数民族地区、边境地区、大石山区、贫困地区开展志愿服务活动"⟩
theorem rule_36cb7aec25a5_24 (e : Evidence) (f : String → Fact) :
    ((review check_36cb7aec25a5_24 e).1 = .recorded ↔
      check_36cb7aec25a5_24.verbs ≠ [] ∧ e.scope check_36cb7aec25a5_24.context = .yes ∧
      e.sameSubject check_36cb7aec25a5_24.subject = .yes ∧
      ∀ v ∈ check_36cb7aec25a5_24.verbs, e.measure v check_36cb7aec25a5_24.subject = .yes) ∧
    review check_36cb7aec25a5_24 {e with outcome := f} = ((review check_36cb7aec25a5_24 e).1, f check_36cb7aec25a5_24.subject) :=
  ⟨recorded_iff check_36cb7aec25a5_24 e, outcome_independent check_36cb7aec25a5_24 e f⟩
example : tests check_36cb7aec25a5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
