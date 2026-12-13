import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门鼓励、引导减少使用和积极回收一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品，培育有利于规范回收和循环利用、减少污染的新业态新模式。
两项措施逐项核对
-/
def check_d798d109d404_12 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", ["鼓励", "引导"], "减少使用和积极回收一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品，培育有利于规范回收和循环利用、减少污染的新业态新模式"⟩
theorem rule_d798d109d404_12 (e : Evidence) (f : String → Fact) :
    ((review check_d798d109d404_12 e).1 = .recorded ↔
      check_d798d109d404_12.verbs ≠ [] ∧ e.scope check_d798d109d404_12.context = .yes ∧
      e.sameSubject check_d798d109d404_12.subject = .yes ∧
      ∀ v ∈ check_d798d109d404_12.verbs, e.measure v check_d798d109d404_12.subject = .yes) ∧
    review check_d798d109d404_12 {e with outcome := f} = ((review check_d798d109d404_12 e).1, f check_d798d109d404_12.subject) :=
  ⟨recorded_iff check_d798d109d404_12 e, outcome_independent check_d798d109d404_12 e f⟩
example : tests check_d798d109d404_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十一条（节选）　鼓励企业自愿开展清洁生产审核，支持采用先进清洁生产技术、工艺和设备。
工作措施与目标分列核对
-/
def check_2a5cc839d0b2_21 : Rule :=
  ⟨"", ["鼓励"], "企业自愿开展清洁生产审核，支持采用先进清洁生产技术、工艺和设备"⟩
theorem rule_2a5cc839d0b2_21 (e : Evidence) (f : String → Fact) :
    ((review check_2a5cc839d0b2_21 e).1 = .recorded ↔
      check_2a5cc839d0b2_21.verbs ≠ [] ∧ e.scope check_2a5cc839d0b2_21.context = .yes ∧
      e.sameSubject check_2a5cc839d0b2_21.subject = .yes ∧
      ∀ v ∈ check_2a5cc839d0b2_21.verbs, e.measure v check_2a5cc839d0b2_21.subject = .yes) ∧
    review check_2a5cc839d0b2_21 {e with outcome := f} = ((review check_2a5cc839d0b2_21 e).1, f check_2a5cc839d0b2_21.subject) :=
  ⟨recorded_iff check_2a5cc839d0b2_21 e, outcome_independent check_2a5cc839d0b2_21 e f⟩
example : tests check_2a5cc839d0b2_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
