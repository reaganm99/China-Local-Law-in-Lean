import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第八条（节选）　鼓励银行业金融机构加大对小微企业的信贷支持，优化信贷结构，提高小微企业贷款的规模和比重，减少贷款附加费用，简化贷款审批手续，改善小微企业信贷环境。
地方行动与政策成效分开记录
-/
def check_bc11b548a2a2_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "银行业金融机构加大对小微企业的信贷支持，优化信贷结构，提高小微企业贷款的规模和比重，减少贷款附加费用，简化贷款审批手续，改善小微企业信贷环境"⟩
theorem rule_bc11b548a2a2_8 (e : Evidence) (f : String → Fact) :
    ((review check_bc11b548a2a2_8 e).1 = .recorded ↔
      check_bc11b548a2a2_8.verbs ≠ [] ∧ e.scope check_bc11b548a2a2_8.context = .yes ∧
      e.sameSubject check_bc11b548a2a2_8.subject = .yes ∧
      ∀ v ∈ check_bc11b548a2a2_8.verbs, e.measure v check_bc11b548a2a2_8.subject = .yes) ∧
    review check_bc11b548a2a2_8 {e with outcome := f} = ((review check_bc11b548a2a2_8 e).1, f check_bc11b548a2a2_8.subject) :=
  ⟨recorded_iff check_bc11b548a2a2_8 e, outcome_independent check_bc11b548a2a2_8 e f⟩
example : tests check_bc11b548a2a2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第七条（节选）　鼓励电梯行业协会、管理责任人、生产单位、维护保养单位和检验、检测机构单独或者联合投保电梯安全责任保险，鼓励保险机构提供电梯安全责任保险产品和服务。
地方行动与政策成效分开记录
-/
def check_8fe19cdc3d45_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电梯行业协会、管理责任人、生产单位、维护保养单位和检验、检测机构单独或者联合投保电梯安全责任保险，鼓励保险机构提供电梯安全责任保险产品和服务"⟩
theorem rule_8fe19cdc3d45_7 (e : Evidence) (f : String → Fact) :
    ((review check_8fe19cdc3d45_7 e).1 = .recorded ↔
      check_8fe19cdc3d45_7.verbs ≠ [] ∧ e.scope check_8fe19cdc3d45_7.context = .yes ∧
      e.sameSubject check_8fe19cdc3d45_7.subject = .yes ∧
      ∀ v ∈ check_8fe19cdc3d45_7.verbs, e.measure v check_8fe19cdc3d45_7.subject = .yes) ∧
    review check_8fe19cdc3d45_7 {e with outcome := f} = ((review check_8fe19cdc3d45_7 e).1, f check_8fe19cdc3d45_7.subject) :=
  ⟨recorded_iff check_8fe19cdc3d45_7 e, outcome_independent check_8fe19cdc3d45_7 e f⟩
example : tests check_8fe19cdc3d45_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
