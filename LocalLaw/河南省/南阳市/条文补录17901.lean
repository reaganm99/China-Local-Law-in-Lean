import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处以及村、社区，设立便民服务中心或者便民服务站，为市场主体就近办理政务服务事项提供便利。
制度和政策行动的记录与成效分核
-/
def check_17ce3eecf48b_25 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处以及村、社区，", ["设立"], "便民服务中心或者便民服务站，为市场主体就近办理政务服务事项提供便利"⟩
theorem rule_17ce3eecf48b_25 (e : Evidence) (f : String → Fact) :
    ((review check_17ce3eecf48b_25 e).1 = .recorded ↔
      check_17ce3eecf48b_25.verbs ≠ [] ∧ e.scope check_17ce3eecf48b_25.context = .yes ∧
      e.sameSubject check_17ce3eecf48b_25.subject = .yes ∧
      ∀ v ∈ check_17ce3eecf48b_25.verbs, e.measure v check_17ce3eecf48b_25.subject = .yes) ∧
    review check_17ce3eecf48b_25 {e with outcome := f} = ((review check_17ce3eecf48b_25 e).1, f check_17ce3eecf48b_25.subject) :=
  ⟨recorded_iff check_17ce3eecf48b_25 e, outcome_independent check_17ce3eecf48b_25 e f⟩
example : tests check_17ce3eecf48b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十六条（节选）　高新技术产业开发区、城乡一体化示范区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依照本条例做好本辖区优化营商环境工作。
制度和政策行动的记录与成效分核
-/
def check_17ce3eecf48b_46 : Rule :=
  ⟨"高新技术产业开发区、城乡一体化示范区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依照本条例做好本辖区", ["优化"], "营商环境工作"⟩
theorem rule_17ce3eecf48b_46 (e : Evidence) (f : String → Fact) :
    ((review check_17ce3eecf48b_46 e).1 = .recorded ↔
      check_17ce3eecf48b_46.verbs ≠ [] ∧ e.scope check_17ce3eecf48b_46.context = .yes ∧
      e.sameSubject check_17ce3eecf48b_46.subject = .yes ∧
      ∀ v ∈ check_17ce3eecf48b_46.verbs, e.measure v check_17ce3eecf48b_46.subject = .yes) ∧
    review check_17ce3eecf48b_46 {e with outcome := f} = ((review check_17ce3eecf48b_46 e).1, f check_17ce3eecf48b_46.subject) :=
  ⟨recorded_iff check_17ce3eecf48b_46 e, outcome_independent check_17ce3eecf48b_46 e f⟩
example : tests check_17ce3eecf48b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十五条（节选）　政府全额投资建设的公共停车场和道路停车泊位实行特许经营，通过招投标等公开竞争方式确定经营主体。
制度和政策行动的记录与成效分核
-/
def check_076b07001083_15 : Rule :=
  ⟨"政府全额投资建设的公共停车场和道路停车泊位", ["实行"], "特许经营，通过招投标等公开竞争方式确定经营主体"⟩
theorem rule_076b07001083_15 (e : Evidence) (f : String → Fact) :
    ((review check_076b07001083_15 e).1 = .recorded ↔
      check_076b07001083_15.verbs ≠ [] ∧ e.scope check_076b07001083_15.context = .yes ∧
      e.sameSubject check_076b07001083_15.subject = .yes ∧
      ∀ v ∈ check_076b07001083_15.verbs, e.measure v check_076b07001083_15.subject = .yes) ∧
    review check_076b07001083_15 {e with outcome := f} = ((review check_076b07001083_15 e).1, f check_076b07001083_15.subject) :=
  ⟨recorded_iff check_076b07001083_15 e, outcome_independent check_076b07001083_15 e f⟩
example : tests check_076b07001083_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
