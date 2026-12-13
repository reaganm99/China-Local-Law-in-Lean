import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第六条（节选）　市人民政府公共资源交易监督管理部门依法对本行政区域内公共资源交易活动实施综合监督管理，研究拟定公共资源交易制度和措施，负责指导市级公共资源交易平台的交易活动，对招标项目开展随机抽查，协同住房和城乡建设行政主管部门依法对建设工程招标投标活动进行规范化管理。
地方治理明确措施的记录
-/
def check_ec59706402f5_6 : Rule :=
  ⟨"市人民政府公共资源交易监督管理部门依法对本行政区域内公共资源交易活动实施综合监督管理，研究拟定公共资源交易制度和措施，负责", ["指导"], "市级公共资源交易平台的交易活动"⟩
theorem rule_ec59706402f5_6 (e : Evidence) (f : String → Fact) :
    ((review check_ec59706402f5_6 e).1 = .recorded ↔
      check_ec59706402f5_6.verbs ≠ [] ∧ e.scope check_ec59706402f5_6.context = .yes ∧
      e.sameSubject check_ec59706402f5_6.subject = .yes ∧
      ∀ v ∈ check_ec59706402f5_6.verbs, e.measure v check_ec59706402f5_6.subject = .yes) ∧
    review check_ec59706402f5_6 {e with outcome := f} = ((review check_ec59706402f5_6 e).1, f check_ec59706402f5_6.subject) :=
  ⟨recorded_iff check_ec59706402f5_6 e, outcome_independent check_ec59706402f5_6 e f⟩
example : tests check_ec59706402f5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
