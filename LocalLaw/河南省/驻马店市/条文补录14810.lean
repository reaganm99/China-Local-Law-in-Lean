import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十八条（节选）　鼓励国家机关、企业事业单位、社会组织设立爱心驿站和爱心服务点，为环卫工人和其他需要帮助的人员提供饮用水、餐饮加热、休憩、如厕等便利服务。
工作措施与目标分列核对
-/
def check_106b3a7d4343_18 : Rule :=
  ⟨"", ["鼓励"], "国家机关、企业事业单位、社会组织设立爱心驿站和爱心服务点，为环卫工人和其他需要帮助的人员提供饮用水、餐饮加热、休憩、如厕等便利服务"⟩
theorem rule_106b3a7d4343_18 (e : Evidence) (f : String → Fact) :
    ((review check_106b3a7d4343_18 e).1 = .recorded ↔
      check_106b3a7d4343_18.verbs ≠ [] ∧ e.scope check_106b3a7d4343_18.context = .yes ∧
      e.sameSubject check_106b3a7d4343_18.subject = .yes ∧
      ∀ v ∈ check_106b3a7d4343_18.verbs, e.measure v check_106b3a7d4343_18.subject = .yes) ∧
    review check_106b3a7d4343_18 {e with outcome := f} = ((review check_106b3a7d4343_18 e).1, f check_106b3a7d4343_18.subject) :=
  ⟨recorded_iff check_106b3a7d4343_18 e, outcome_independent check_106b3a7d4343_18 e f⟩
example : tests check_106b3a7d4343_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
