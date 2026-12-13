import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第二十五条（节选）　市、县（区）人民政府及有关部门应当推进政务服务中心标准化、规范化、智慧化建设。
工作措施与目标分列核对
-/
def check_1135e221887c_25 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当", ["推进"], "政务服务中心标准化、规范化、智慧化建设"⟩
theorem rule_1135e221887c_25 (e : Evidence) (f : String → Fact) :
    ((review check_1135e221887c_25 e).1 = .recorded ↔
      check_1135e221887c_25.verbs ≠ [] ∧ e.scope check_1135e221887c_25.context = .yes ∧
      e.sameSubject check_1135e221887c_25.subject = .yes ∧
      ∀ v ∈ check_1135e221887c_25.verbs, e.measure v check_1135e221887c_25.subject = .yes) ∧
    review check_1135e221887c_25 {e with outcome := f} = ((review check_1135e221887c_25 e).1, f check_1135e221887c_25.subject) :=
  ⟨recorded_iff check_1135e221887c_25 e, outcome_independent check_1135e221887c_25 e f⟩
example : tests check_1135e221887c_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第八条（节选）　鼓励住宅小区按照物业管理相关规定，利用公共空间、公共设施建设共享充电设施。
工作措施与目标分列核对
-/
def check_c77c1758e643_8 : Rule :=
  ⟨"", ["鼓励"], "住宅小区按照物业管理相关规定，利用公共空间、公共设施建设共享充电设施"⟩
theorem rule_c77c1758e643_8 (e : Evidence) (f : String → Fact) :
    ((review check_c77c1758e643_8 e).1 = .recorded ↔
      check_c77c1758e643_8.verbs ≠ [] ∧ e.scope check_c77c1758e643_8.context = .yes ∧
      e.sameSubject check_c77c1758e643_8.subject = .yes ∧
      ∀ v ∈ check_c77c1758e643_8.verbs, e.measure v check_c77c1758e643_8.subject = .yes) ∧
    review check_c77c1758e643_8 {e with outcome := f} = ((review check_c77c1758e643_8 e).1, f check_c77c1758e643_8.subject) :=
  ⟨recorded_iff check_c77c1758e643_8 e, outcome_independent check_c77c1758e643_8 e f⟩
example : tests check_c77c1758e643_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十条（节选）　市、县（区）人民政府应当推动闲置停车设施的有效利用。
工作措施与目标分列核对
-/
def check_c77c1758e643_10 : Rule :=
  ⟨"市、县（区）人民政府应当", ["推动"], "闲置停车设施的有效利用"⟩
theorem rule_c77c1758e643_10 (e : Evidence) (f : String → Fact) :
    ((review check_c77c1758e643_10 e).1 = .recorded ↔
      check_c77c1758e643_10.verbs ≠ [] ∧ e.scope check_c77c1758e643_10.context = .yes ∧
      e.sameSubject check_c77c1758e643_10.subject = .yes ∧
      ∀ v ∈ check_c77c1758e643_10.verbs, e.measure v check_c77c1758e643_10.subject = .yes) ∧
    review check_c77c1758e643_10 {e with outcome := f} = ((review check_c77c1758e643_10 e).1, f check_c77c1758e643_10.subject) :=
  ⟨recorded_iff check_c77c1758e643_10 e, outcome_independent check_c77c1758e643_10 e f⟩
example : tests check_c77c1758e643_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
