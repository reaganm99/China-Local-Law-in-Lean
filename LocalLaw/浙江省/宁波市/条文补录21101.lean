import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二条（节选）　国务院批准大榭岛成片开发，实行经济技术开发区的政策。
地方治理明确措施的记录
-/
def check_aaf19dfc6b17_2 : Rule :=
  ⟨"国务院批准大榭岛成片开发，", ["实行"], "经济技术开发区的政策"⟩
theorem rule_aaf19dfc6b17_2 (e : Evidence) (f : String → Fact) :
    ((review check_aaf19dfc6b17_2 e).1 = .recorded ↔
      check_aaf19dfc6b17_2.verbs ≠ [] ∧ e.scope check_aaf19dfc6b17_2.context = .yes ∧
      e.sameSubject check_aaf19dfc6b17_2.subject = .yes ∧
      ∀ v ∈ check_aaf19dfc6b17_2.verbs, e.measure v check_aaf19dfc6b17_2.subject = .yes) ∧
    review check_aaf19dfc6b17_2 {e with outcome := f} = ((review check_aaf19dfc6b17_2 e).1, f check_aaf19dfc6b17_2.subject) :=
  ⟨recorded_iff check_aaf19dfc6b17_2 e, outcome_independent check_aaf19dfc6b17_2 e f⟩
example : tests check_aaf19dfc6b17_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第八条（节选）　开发区管委会可根据工作需要，设立若干职能机构，具体负责开发区各项行政管理事务。
地方治理明确措施的记录
-/
def check_aaf19dfc6b17_8 : Rule :=
  ⟨"开发区管委会可根据工作需要，", ["设立"], "若干职能机构"⟩
theorem rule_aaf19dfc6b17_8 (e : Evidence) (f : String → Fact) :
    ((review check_aaf19dfc6b17_8 e).1 = .recorded ↔
      check_aaf19dfc6b17_8.verbs ≠ [] ∧ e.scope check_aaf19dfc6b17_8.context = .yes ∧
      e.sameSubject check_aaf19dfc6b17_8.subject = .yes ∧
      ∀ v ∈ check_aaf19dfc6b17_8.verbs, e.measure v check_aaf19dfc6b17_8.subject = .yes) ∧
    review check_aaf19dfc6b17_8 {e with outcome := f} = ((review check_aaf19dfc6b17_8 e).1, f check_aaf19dfc6b17_8.subject) :=
  ⟨recorded_iff check_aaf19dfc6b17_8 e, outcome_independent check_aaf19dfc6b17_8 e f⟩
example : tests check_aaf19dfc6b17_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十三条（节选）　宁波历史文化名城严格保护沿奉化江、余姚江和甬江不同时期历史城区的空间格局、历史风貌和自然环境。
地方治理明确措施的记录
-/
def check_584f3ba643b1_23 : Rule :=
  ⟨"宁波历史文化名城严格", ["保护"], "沿奉化江、余姚江和甬江不同时期历史城区的空间格局、历史风貌和自然环境"⟩
theorem rule_584f3ba643b1_23 (e : Evidence) (f : String → Fact) :
    ((review check_584f3ba643b1_23 e).1 = .recorded ↔
      check_584f3ba643b1_23.verbs ≠ [] ∧ e.scope check_584f3ba643b1_23.context = .yes ∧
      e.sameSubject check_584f3ba643b1_23.subject = .yes ∧
      ∀ v ∈ check_584f3ba643b1_23.verbs, e.measure v check_584f3ba643b1_23.subject = .yes) ∧
    review check_584f3ba643b1_23 {e with outcome := f} = ((review check_584f3ba643b1_23 e).1, f check_584f3ba643b1_23.subject) :=
  ⟨recorded_iff check_584f3ba643b1_23 e, outcome_independent check_584f3ba643b1_23 e f⟩
example : tests check_584f3ba643b1_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第八条（节选）　学校安全工作实行校长负责制，校长负责学校安全工作的组织和管理，实施安全管理岗位责任制。
地方治理明确措施的记录
-/
def check_d0bbd11e06a9_8 : Rule :=
  ⟨"学校安全工作实行校长负责制，校长负责学校安全工作的组织和管理，", ["实施"], "安全管理岗位责任制"⟩
theorem rule_d0bbd11e06a9_8 (e : Evidence) (f : String → Fact) :
    ((review check_d0bbd11e06a9_8 e).1 = .recorded ↔
      check_d0bbd11e06a9_8.verbs ≠ [] ∧ e.scope check_d0bbd11e06a9_8.context = .yes ∧
      e.sameSubject check_d0bbd11e06a9_8.subject = .yes ∧
      ∀ v ∈ check_d0bbd11e06a9_8.verbs, e.measure v check_d0bbd11e06a9_8.subject = .yes) ∧
    review check_d0bbd11e06a9_8 {e with outcome := f} = ((review check_d0bbd11e06a9_8 e).1, f check_d0bbd11e06a9_8.subject) :=
  ⟨recorded_iff check_d0bbd11e06a9_8 e, outcome_independent check_d0bbd11e06a9_8 e f⟩
example : tests check_d0bbd11e06a9_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
