import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_d653614b330a_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_d653614b330a_48 (e : Evidence) (f : String → Fact) :
    ((review check_d653614b330a_48 e).1 = .recorded ↔
      check_d653614b330a_48.verbs ≠ [] ∧ e.scope check_d653614b330a_48.context = .yes ∧
      e.sameSubject check_d653614b330a_48.subject = .yes ∧
      ∀ v ∈ check_d653614b330a_48.verbs, e.measure v check_d653614b330a_48.subject = .yes) ∧
    review check_d653614b330a_48 {e with outcome := f} = ((review check_d653614b330a_48 e).1, f check_d653614b330a_48.subject) :=
  ⟨recorded_iff check_d653614b330a_48 e, outcome_independent check_d653614b330a_48 e f⟩
example : tests check_d653614b330a_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十八条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_d653614b330a_58 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_d653614b330a_58 (e : Evidence) (f : String → Fact) :
    ((review check_d653614b330a_58 e).1 = .recorded ↔
      check_d653614b330a_58.verbs ≠ [] ∧ e.scope check_d653614b330a_58.context = .yes ∧
      e.sameSubject check_d653614b330a_58.subject = .yes ∧
      ∀ v ∈ check_d653614b330a_58.verbs, e.measure v check_d653614b330a_58.subject = .yes) ∧
    review check_d653614b330a_58 {e with outcome := f} = ((review check_d653614b330a_58 e).1, f check_d653614b330a_58.subject) :=
  ⟨recorded_iff check_d653614b330a_58 e, outcome_independent check_d653614b330a_58 e f⟩
example : tests check_d653614b330a_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第四条（节选）　县级以上人民政府统筹做好机动车和非道路移动机械排气污染防治工作，并将其纳入国民经济和社会发展规划，加强监督管理能力建设，将所需的工作经费纳入本级财政预算。
工作措施与目标分列核对
-/
def check_1967c8443af3_4 : Rule :=
  ⟨"县级以上人民政府", ["统筹"], "做好机动车和非道路移动机械排气污染防治工作，并将其纳入国民经济和社会发展规划，加强监督管理能力建设，将所需的工作经费纳入本级财政预算"⟩
theorem rule_1967c8443af3_4 (e : Evidence) (f : String → Fact) :
    ((review check_1967c8443af3_4 e).1 = .recorded ↔
      check_1967c8443af3_4.verbs ≠ [] ∧ e.scope check_1967c8443af3_4.context = .yes ∧
      e.sameSubject check_1967c8443af3_4.subject = .yes ∧
      ∀ v ∈ check_1967c8443af3_4.verbs, e.measure v check_1967c8443af3_4.subject = .yes) ∧
    review check_1967c8443af3_4 {e with outcome := f} = ((review check_1967c8443af3_4 e).1, f check_1967c8443af3_4.subject) :=
  ⟨recorded_iff check_1967c8443af3_4 e, outcome_independent check_1967c8443af3_4 e f⟩
example : tests check_1967c8443af3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与集中式饮用水水源保护活动，鼓励和支持社会资本参与集中式饮用水水源保护和基础设施建设。
工作措施与目标分列核对
-/
def check_057b76f6d51c_8 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织参与集中式饮用水水源保护活动，鼓励和支持社会资本参与集中式饮用水水源保护和基础设施建设"⟩
theorem rule_057b76f6d51c_8 (e : Evidence) (f : String → Fact) :
    ((review check_057b76f6d51c_8 e).1 = .recorded ↔
      check_057b76f6d51c_8.verbs ≠ [] ∧ e.scope check_057b76f6d51c_8.context = .yes ∧
      e.sameSubject check_057b76f6d51c_8.subject = .yes ∧
      ∀ v ∈ check_057b76f6d51c_8.verbs, e.measure v check_057b76f6d51c_8.subject = .yes) ∧
    review check_057b76f6d51c_8 {e with outcome := f} = ((review check_057b76f6d51c_8 e).1, f check_057b76f6d51c_8.subject) :=
  ⟨recorded_iff check_057b76f6d51c_8 e, outcome_independent check_057b76f6d51c_8 e f⟩
example : tests check_057b76f6d51c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
