import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十五条（节选）　鼓励城镇学校教师到农村牧区学校从事教育教学工作。
工作措施与目标分列核对
-/
def check_824ff4829c3a_35 : Rule :=
  ⟨"", ["鼓励"], "城镇学校教师到农村牧区学校从事教育教学工作"⟩
theorem rule_824ff4829c3a_35 (e : Evidence) (f : String → Fact) :
    ((review check_824ff4829c3a_35 e).1 = .recorded ↔
      check_824ff4829c3a_35.verbs ≠ [] ∧ e.scope check_824ff4829c3a_35.context = .yes ∧
      e.sameSubject check_824ff4829c3a_35.subject = .yes ∧
      ∀ v ∈ check_824ff4829c3a_35.verbs, e.measure v check_824ff4829c3a_35.subject = .yes) ∧
    review check_824ff4829c3a_35 {e with outcome := f} = ((review check_824ff4829c3a_35 e).1, f check_824ff4829c3a_35.subject) :=
  ⟨recorded_iff check_824ff4829c3a_35 e, outcome_independent check_824ff4829c3a_35 e f⟩
example : tests check_824ff4829c3a_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十二条（节选）　鼓励社会组织和个人捐资助学，帮助农村牧区学校和城镇薄弱学校改善办学条件，对农村牧区寄宿学校学生和家庭经济困难学生补助生活费。
工作措施与目标分列核对
-/
def check_824ff4829c3a_52 : Rule :=
  ⟨"", ["鼓励"], "社会组织和个人捐资助学，帮助农村牧区学校和城镇薄弱学校改善办学条件，对农村牧区寄宿学校学生和家庭经济困难学生补助生活费"⟩
theorem rule_824ff4829c3a_52 (e : Evidence) (f : String → Fact) :
    ((review check_824ff4829c3a_52 e).1 = .recorded ↔
      check_824ff4829c3a_52.verbs ≠ [] ∧ e.scope check_824ff4829c3a_52.context = .yes ∧
      e.sameSubject check_824ff4829c3a_52.subject = .yes ∧
      ∀ v ∈ check_824ff4829c3a_52.verbs, e.measure v check_824ff4829c3a_52.subject = .yes) ∧
    review check_824ff4829c3a_52 {e with outcome := f} = ((review check_824ff4829c3a_52 e).1, f check_824ff4829c3a_52.subject) :=
  ⟨recorded_iff check_824ff4829c3a_52 e, outcome_independent check_824ff4829c3a_52 e f⟩
example : tests check_824ff4829c3a_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十三条（节选）　本省依法实行退耕、退牧还草和禁牧、休牧制度。
工作措施与目标分列核对
-/
def check_d4ff5d87c899_43 : Rule :=
  ⟨"本省依法", ["实行"], "退耕、退牧还草和禁牧、休牧制度"⟩
theorem rule_d4ff5d87c899_43 (e : Evidence) (f : String → Fact) :
    ((review check_d4ff5d87c899_43 e).1 = .recorded ↔
      check_d4ff5d87c899_43.verbs ≠ [] ∧ e.scope check_d4ff5d87c899_43.context = .yes ∧
      e.sameSubject check_d4ff5d87c899_43.subject = .yes ∧
      ∀ v ∈ check_d4ff5d87c899_43.verbs, e.measure v check_d4ff5d87c899_43.subject = .yes) ∧
    review check_d4ff5d87c899_43 {e with outcome := f} = ((review check_d4ff5d87c899_43 e).1, f check_d4ff5d87c899_43.subject) :=
  ⟨recorded_iff check_d4ff5d87c899_43 e, outcome_independent check_d4ff5d87c899_43 e f⟩
example : tests check_d4ff5d87c899_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十三条（节选）　支持、鼓励科技、教育工作者进行科普作品创作，宣传科学知识，传授科学技术和方法，担任中小学校科普活动的指导教师。
两项措施逐项核对
-/
def check_1c0ae4883950_23 : Rule :=
  ⟨"", ["支持", "鼓励"], "科技、教育工作者进行科普作品创作，宣传科学知识，传授科学技术和方法，担任中小学校科普活动的指导教师"⟩
theorem rule_1c0ae4883950_23 (e : Evidence) (f : String → Fact) :
    ((review check_1c0ae4883950_23 e).1 = .recorded ↔
      check_1c0ae4883950_23.verbs ≠ [] ∧ e.scope check_1c0ae4883950_23.context = .yes ∧
      e.sameSubject check_1c0ae4883950_23.subject = .yes ∧
      ∀ v ∈ check_1c0ae4883950_23.verbs, e.measure v check_1c0ae4883950_23.subject = .yes) ∧
    review check_1c0ae4883950_23 {e with outcome := f} = ((review check_1c0ae4883950_23 e).1, f check_1c0ae4883950_23.subject) :=
  ⟨recorded_iff check_1c0ae4883950_23 e, outcome_independent check_1c0ae4883950_23 e f⟩
example : tests check_1c0ae4883950_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
