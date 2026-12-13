import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第二十九条（节选）　对法律、法规、规章等未明确管理职责的事项，鼓励承办单位主动作为，推动诉求事项解决。
鼓励和支持措施的记录
-/
def check_91d11344c4e4_29 : Rule :=
  ⟨"对法律、法规、规章等未明确管理职责的事项，", ["鼓励"], "承办单位主动作为"⟩
theorem rule_91d11344c4e4_29 (e : Evidence) (f : String → Fact) :
    ((review check_91d11344c4e4_29 e).1 = .recorded ↔
      check_91d11344c4e4_29.verbs ≠ [] ∧ e.scope check_91d11344c4e4_29.context = .yes ∧
      e.sameSubject check_91d11344c4e4_29.subject = .yes ∧
      ∀ v ∈ check_91d11344c4e4_29.verbs, e.measure v check_91d11344c4e4_29.subject = .yes) ∧
    review check_91d11344c4e4_29 {e with outcome := f} = ((review check_91d11344c4e4_29 e).1, f check_91d11344c4e4_29.subject) :=
  ⟨recorded_iff check_91d11344c4e4_29 e, outcome_independent check_91d11344c4e4_29 e f⟩
example : tests check_91d11344c4e4_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第六条（节选）　实施矿山复绿工程，统筹生产矿山采场、排岩场、尾矿库等场区，及历史遗留和政策性关闭的停产、闭坑、废弃矿山的山水林田湖草生态要素，实施生态修复和环境整治，在不改变土地性质的前提下，宜农则农、宜林则林、宜草则草、宜水则水、宜园则园，恢复矿区植被和地质环境。
地方治理明确措施的记录
-/
def check_cab53316512f_6 : Rule :=
  ⟨"实施矿山复绿工程，", ["统筹"], "生产矿山采场、排岩场、尾矿库等场区"⟩
theorem rule_cab53316512f_6 (e : Evidence) (f : String → Fact) :
    ((review check_cab53316512f_6 e).1 = .recorded ↔
      check_cab53316512f_6.verbs ≠ [] ∧ e.scope check_cab53316512f_6.context = .yes ∧
      e.sameSubject check_cab53316512f_6.subject = .yes ∧
      ∀ v ∈ check_cab53316512f_6.verbs, e.measure v check_cab53316512f_6.subject = .yes) ∧
    review check_cab53316512f_6 {e with outcome := f} = ((review check_cab53316512f_6 e).1, f check_cab53316512f_6.subject) :=
  ⟨recorded_iff check_cab53316512f_6 e, outcome_independent check_cab53316512f_6 e f⟩
example : tests check_cab53316512f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
