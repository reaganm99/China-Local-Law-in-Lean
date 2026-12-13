import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第三条（节选）　各级人民政府切实加强对企业负担管理工作的领导，加强监督检查。
工作措施与目标分列核对
-/
def check_7cfa0f38d60f_3 : Rule :=
  ⟨"各级人民政府切实", ["加强"], "对企业负担管理工作的领导，加强监督检查"⟩
theorem rule_7cfa0f38d60f_3 (e : Evidence) (f : String → Fact) :
    ((review check_7cfa0f38d60f_3 e).1 = .recorded ↔
      check_7cfa0f38d60f_3.verbs ≠ [] ∧ e.scope check_7cfa0f38d60f_3.context = .yes ∧
      e.sameSubject check_7cfa0f38d60f_3.subject = .yes ∧
      ∀ v ∈ check_7cfa0f38d60f_3.verbs, e.measure v check_7cfa0f38d60f_3.subject = .yes) ∧
    review check_7cfa0f38d60f_3 {e with outcome := f} = ((review check_7cfa0f38d60f_3 e).1, f check_7cfa0f38d60f_3.subject) :=
  ⟨recorded_iff check_7cfa0f38d60f_3 e, outcome_independent check_7cfa0f38d60f_3 e f⟩
example : tests check_7cfa0f38d60f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十条（节选）　鼓励开展高速公路科学技术研究，推进交通基础设施网与运输服务网、信息网、能源网融合发展，积极推广、使用先进的管理方法、技术、设备。
工作措施与目标分列核对
-/
def check_e5669cdbddaf_10 : Rule :=
  ⟨"", ["鼓励"], "开展高速公路科学技术研究，推进交通基础设施网与运输服务网、信息网、能源网融合发展，积极推广、使用先进的管理方法、技术、设备"⟩
theorem rule_e5669cdbddaf_10 (e : Evidence) (f : String → Fact) :
    ((review check_e5669cdbddaf_10 e).1 = .recorded ↔
      check_e5669cdbddaf_10.verbs ≠ [] ∧ e.scope check_e5669cdbddaf_10.context = .yes ∧
      e.sameSubject check_e5669cdbddaf_10.subject = .yes ∧
      ∀ v ∈ check_e5669cdbddaf_10.verbs, e.measure v check_e5669cdbddaf_10.subject = .yes) ∧
    review check_e5669cdbddaf_10 {e with outcome := f} = ((review check_e5669cdbddaf_10 e).1, f check_e5669cdbddaf_10.subject) :=
  ⟨recorded_iff check_e5669cdbddaf_10 e, outcome_independent check_e5669cdbddaf_10 e f⟩
example : tests check_e5669cdbddaf_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
