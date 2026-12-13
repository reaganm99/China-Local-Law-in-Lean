import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十九条（节选）　本市实行政务服务事项告知承诺制。
工作措施与目标分列核对
-/
def check_cc0a9c3d7703_29 : Rule :=
  ⟨"本市", ["实行"], "政务服务事项告知承诺制"⟩
theorem rule_cc0a9c3d7703_29 (e : Evidence) (f : String → Fact) :
    ((review check_cc0a9c3d7703_29 e).1 = .recorded ↔
      check_cc0a9c3d7703_29.verbs ≠ [] ∧ e.scope check_cc0a9c3d7703_29.context = .yes ∧
      e.sameSubject check_cc0a9c3d7703_29.subject = .yes ∧
      ∀ v ∈ check_cc0a9c3d7703_29.verbs, e.measure v check_cc0a9c3d7703_29.subject = .yes) ∧
    review check_cc0a9c3d7703_29 {e with outcome := f} = ((review check_cc0a9c3d7703_29 e).1, f check_cc0a9c3d7703_29.subject) :=
  ⟨recorded_iff check_cc0a9c3d7703_29 e, outcome_independent check_cc0a9c3d7703_29 e f⟩
example : tests check_cc0a9c3d7703_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全涉及市场主体的政策信息公开发布制度，编制并公开涉企政策清单，完善政策发布、解读机制，推进涉企政策精准推送。
工作措施与目标分列核对
-/
def check_cc0a9c3d7703_36 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当", ["建立"], "健全涉及市场主体的政策信息公开发布制度，编制并公开涉企政策清单，完善政策发布、解读机制，推进涉企政策精准推送"⟩
theorem rule_cc0a9c3d7703_36 (e : Evidence) (f : String → Fact) :
    ((review check_cc0a9c3d7703_36 e).1 = .recorded ↔
      check_cc0a9c3d7703_36.verbs ≠ [] ∧ e.scope check_cc0a9c3d7703_36.context = .yes ∧
      e.sameSubject check_cc0a9c3d7703_36.subject = .yes ∧
      ∀ v ∈ check_cc0a9c3d7703_36.verbs, e.measure v check_cc0a9c3d7703_36.subject = .yes) ∧
    review check_cc0a9c3d7703_36 {e with outcome := f} = ((review check_cc0a9c3d7703_36 e).1, f check_cc0a9c3d7703_36.subject) :=
  ⟨recorded_iff check_cc0a9c3d7703_36 e, outcome_independent check_cc0a9c3d7703_36 e f⟩
example : tests check_cc0a9c3d7703_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第七条（节选）　本市有序推进停车管理的智能化、信息化建设，提高智慧停车管理水平。
工作措施与目标分列核对
-/
def check_b966712276a8_7 : Rule :=
  ⟨"本市有序", ["推进"], "停车管理的智能化、信息化建设，提高智慧停车管理水平"⟩
theorem rule_b966712276a8_7 (e : Evidence) (f : String → Fact) :
    ((review check_b966712276a8_7 e).1 = .recorded ↔
      check_b966712276a8_7.verbs ≠ [] ∧ e.scope check_b966712276a8_7.context = .yes ∧
      e.sameSubject check_b966712276a8_7.subject = .yes ∧
      ∀ v ∈ check_b966712276a8_7.verbs, e.measure v check_b966712276a8_7.subject = .yes) ∧
    review check_b966712276a8_7 {e with outcome := f} = ((review check_b966712276a8_7 e).1, f check_b966712276a8_7.subject) :=
  ⟨recorded_iff check_b966712276a8_7 e, outcome_independent check_b966712276a8_7 e f⟩
example : tests check_b966712276a8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十九条（节选）　市、县（市、区）体育、教育主管部门共同组织在校学生运动水平等级认证，实行教育和体育系统高水平赛事互认。
工作措施与目标分列核对
-/
def check_538ab0144956_29 : Rule :=
  ⟨"市、县（市、区）体育、教育主管部门共同", ["组织"], "在校学生运动水平等级认证，实行教育和体育系统高水平赛事互认"⟩
theorem rule_538ab0144956_29 (e : Evidence) (f : String → Fact) :
    ((review check_538ab0144956_29 e).1 = .recorded ↔
      check_538ab0144956_29.verbs ≠ [] ∧ e.scope check_538ab0144956_29.context = .yes ∧
      e.sameSubject check_538ab0144956_29.subject = .yes ∧
      ∀ v ∈ check_538ab0144956_29.verbs, e.measure v check_538ab0144956_29.subject = .yes) ∧
    review check_538ab0144956_29 {e with outcome := f} = ((review check_538ab0144956_29 e).1, f check_538ab0144956_29.subject) :=
  ⟨recorded_iff check_538ab0144956_29 e, outcome_independent check_538ab0144956_29 e f⟩
example : tests check_538ab0144956_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第六条（节选）　鼓励和加强城市园林绿化的科学研究，推广先进技术，提高城市园林绿化的科学化和艺术化水平。
两项措施逐项核对
-/
def check_0e413a032353_6 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市园林绿化的科学研究，推广先进技术，提高城市园林绿化的科学化和艺术化水平"⟩
theorem rule_0e413a032353_6 (e : Evidence) (f : String → Fact) :
    ((review check_0e413a032353_6 e).1 = .recorded ↔
      check_0e413a032353_6.verbs ≠ [] ∧ e.scope check_0e413a032353_6.context = .yes ∧
      e.sameSubject check_0e413a032353_6.subject = .yes ∧
      ∀ v ∈ check_0e413a032353_6.verbs, e.measure v check_0e413a032353_6.subject = .yes) ∧
    review check_0e413a032353_6 {e with outcome := f} = ((review check_0e413a032353_6 e).1, f check_0e413a032353_6.subject) :=
  ⟨recorded_iff check_0e413a032353_6 e, outcome_independent check_0e413a032353_6 e f⟩
example : tests check_0e413a032353_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第三十七条（节选）　本市实行生活垃圾分类投放、分类收集、分类运输和分类处置。
工作措施与目标分列核对
-/
def check_8483990dde02_37 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放、分类收集、分类运输和分类处置"⟩
theorem rule_8483990dde02_37 (e : Evidence) (f : String → Fact) :
    ((review check_8483990dde02_37 e).1 = .recorded ↔
      check_8483990dde02_37.verbs ≠ [] ∧ e.scope check_8483990dde02_37.context = .yes ∧
      e.sameSubject check_8483990dde02_37.subject = .yes ∧
      ∀ v ∈ check_8483990dde02_37.verbs, e.measure v check_8483990dde02_37.subject = .yes) ∧
    review check_8483990dde02_37 {e with outcome := f} = ((review check_8483990dde02_37 e).1, f check_8483990dde02_37.subject) :=
  ⟨recorded_iff check_8483990dde02_37 e, outcome_independent check_8483990dde02_37 e f⟩
example : tests check_8483990dde02_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十四条（节选）　工会依法建立劳动法律监督组织，对用人单位遵守劳动法律法规的情况进行监督。
工作措施与目标分列核对
-/
def check_43637c5b48e4_24 : Rule :=
  ⟨"工会依法", ["建立"], "劳动法律监督组织，对用人单位遵守劳动法律法规的情况进行监督"⟩
theorem rule_43637c5b48e4_24 (e : Evidence) (f : String → Fact) :
    ((review check_43637c5b48e4_24 e).1 = .recorded ↔
      check_43637c5b48e4_24.verbs ≠ [] ∧ e.scope check_43637c5b48e4_24.context = .yes ∧
      e.sameSubject check_43637c5b48e4_24.subject = .yes ∧
      ∀ v ∈ check_43637c5b48e4_24.verbs, e.measure v check_43637c5b48e4_24.subject = .yes) ∧
    review check_43637c5b48e4_24 {e with outcome := f} = ((review check_43637c5b48e4_24 e).1, f check_43637c5b48e4_24.subject) :=
  ⟨recorded_iff check_43637c5b48e4_24 e, outcome_independent check_43637c5b48e4_24 e f⟩
example : tests check_43637c5b48e4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第四条（节选）　县级以上人民政府统筹安排教育设施的基本建设用地和建设资金，协调解决规划建设管理中的重大事项。
工作措施与目标分列核对
-/
def check_cf6832bcf45d_4 : Rule :=
  ⟨"县级以上人民政府", ["统筹"], "安排教育设施的基本建设用地和建设资金，协调解决规划建设管理中的重大事项"⟩
theorem rule_cf6832bcf45d_4 (e : Evidence) (f : String → Fact) :
    ((review check_cf6832bcf45d_4 e).1 = .recorded ↔
      check_cf6832bcf45d_4.verbs ≠ [] ∧ e.scope check_cf6832bcf45d_4.context = .yes ∧
      e.sameSubject check_cf6832bcf45d_4.subject = .yes ∧
      ∀ v ∈ check_cf6832bcf45d_4.verbs, e.measure v check_cf6832bcf45d_4.subject = .yes) ∧
    review check_cf6832bcf45d_4 {e with outcome := f} = ((review check_cf6832bcf45d_4 e).1, f check_cf6832bcf45d_4.subject) :=
  ⟨recorded_iff check_cf6832bcf45d_4 e, outcome_independent check_cf6832bcf45d_4 e f⟩
example : tests check_cf6832bcf45d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
