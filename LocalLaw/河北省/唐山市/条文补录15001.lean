import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十八条（节选）　提倡为残疾人、未成年人、老年人、城乡特困人员和其他有特殊困难需要帮助的社会群体、个人提供志愿服务。
工作措施与目标分列核对
-/
def check_871dc37d252a_18 : Rule :=
  ⟨"", ["提倡"], "为残疾人、未成年人、老年人、城乡特困人员和其他有特殊困难需要帮助的社会群体、个人提供志愿服务"⟩
theorem rule_871dc37d252a_18 (e : Evidence) (f : String → Fact) :
    ((review check_871dc37d252a_18 e).1 = .recorded ↔
      check_871dc37d252a_18.verbs ≠ [] ∧ e.scope check_871dc37d252a_18.context = .yes ∧
      e.sameSubject check_871dc37d252a_18.subject = .yes ∧
      ∀ v ∈ check_871dc37d252a_18.verbs, e.measure v check_871dc37d252a_18.subject = .yes) ∧
    review check_871dc37d252a_18 {e with outcome := f} = ((review check_871dc37d252a_18 e).1, f check_871dc37d252a_18.subject) :=
  ⟨recorded_iff check_871dc37d252a_18 e, outcome_independent check_871dc37d252a_18 e f⟩
example : tests check_871dc37d252a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
