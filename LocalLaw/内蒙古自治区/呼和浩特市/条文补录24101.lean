import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第五条（节选）　市、旗、县、区人民政府要加强义务植树的宣传动员，把全民义务植树事业纳入国民经济和社会发展计划，并纳入当地的生态建设和土地利用总体规划。
地方措施的行为与目标分别核实
-/
def check_8b889ea7ac66_5 : Rule :=
  ⟨"市、旗、县、区人民政府要", ["加强"], "义务植树的宣传动员，把全民义务植树事业纳入国民经济和社会发展计划，并纳入当地的生态建设和土地利用总体规划"⟩
theorem rule_8b889ea7ac66_5 (e : Evidence) (f : String → Fact) :
    ((review check_8b889ea7ac66_5 e).1 = .recorded ↔
      check_8b889ea7ac66_5.verbs ≠ [] ∧ e.scope check_8b889ea7ac66_5.context = .yes ∧
      e.sameSubject check_8b889ea7ac66_5.subject = .yes ∧
      ∀ v ∈ check_8b889ea7ac66_5.verbs, e.measure v check_8b889ea7ac66_5.subject = .yes) ∧
    review check_8b889ea7ac66_5 {e with outcome := f} = ((review check_8b889ea7ac66_5 e).1, f check_8b889ea7ac66_5.subject) :=
  ⟨recorded_iff check_8b889ea7ac66_5 e, outcome_independent check_8b889ea7ac66_5 e f⟩
example : tests check_8b889ea7ac66_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十八条（节选）　各级人民政府要加快村庄、集镇建设，鼓励单位和个人参与公共设施的建设。
地方措施的行为与目标分别核实
-/
def check_5da3b8f500b4_28 : Rule :=
  ⟨"各级人民政府要", ["加快"], "村庄、集镇建设，鼓励单位和个人参与公共设施的建设"⟩
theorem rule_5da3b8f500b4_28 (e : Evidence) (f : String → Fact) :
    ((review check_5da3b8f500b4_28 e).1 = .recorded ↔
      check_5da3b8f500b4_28.verbs ≠ [] ∧ e.scope check_5da3b8f500b4_28.context = .yes ∧
      e.sameSubject check_5da3b8f500b4_28.subject = .yes ∧
      ∀ v ∈ check_5da3b8f500b4_28.verbs, e.measure v check_5da3b8f500b4_28.subject = .yes) ∧
    review check_5da3b8f500b4_28 {e with outcome := f} = ((review check_5da3b8f500b4_28 e).1, f check_5da3b8f500b4_28.subject) :=
  ⟨recorded_iff check_5da3b8f500b4_28 e, outcome_independent check_5da3b8f500b4_28 e f⟩
example : tests check_5da3b8f500b4_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位要加强对干部、职工的管理和教育，增强道德观念、纪律观念和法制观念。
地方措施的行为与目标分别核实
-/
def check_6763d18b9d4d_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位要", ["加强"], "对干部、职工的管理和教育，增强道德观念、纪律观念和法制观念"⟩
theorem rule_6763d18b9d4d_8 (e : Evidence) (f : String → Fact) :
    ((review check_6763d18b9d4d_8 e).1 = .recorded ↔
      check_6763d18b9d4d_8.verbs ≠ [] ∧ e.scope check_6763d18b9d4d_8.context = .yes ∧
      e.sameSubject check_6763d18b9d4d_8.subject = .yes ∧
      ∀ v ∈ check_6763d18b9d4d_8.verbs, e.measure v check_6763d18b9d4d_8.subject = .yes) ∧
    review check_6763d18b9d4d_8 {e with outcome := f} = ((review check_6763d18b9d4d_8 e).1, f check_6763d18b9d4d_8.subject) :=
  ⟨recorded_iff check_6763d18b9d4d_8 e, outcome_independent check_6763d18b9d4d_8 e f⟩
example : tests check_6763d18b9d4d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
