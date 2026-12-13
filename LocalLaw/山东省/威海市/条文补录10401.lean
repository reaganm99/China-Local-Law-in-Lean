import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第二十五条（节选）　鼓励专用停车场向公众开放。
工作措施与目标分列核对
-/
def check_b1f0c753829c_25 : Rule :=
  ⟨"", ["鼓励"], "专用停车场向公众开放"⟩
theorem rule_b1f0c753829c_25 (e : Evidence) (f : String → Fact) :
    ((review check_b1f0c753829c_25 e).1 = .recorded ↔
      check_b1f0c753829c_25.verbs ≠ [] ∧ e.scope check_b1f0c753829c_25.context = .yes ∧
      e.sameSubject check_b1f0c753829c_25.subject = .yes ∧
      ∀ v ∈ check_b1f0c753829c_25.verbs, e.measure v check_b1f0c753829c_25.subject = .yes) ∧
    review check_b1f0c753829c_25 {e with outcome := f} = ((review check_b1f0c753829c_25 e).1, f check_b1f0c753829c_25.subject) :=
  ⟨recorded_iff check_b1f0c753829c_25 e, outcome_independent check_b1f0c753829c_25 e f⟩
example : tests check_b1f0c753829c_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十二条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_8dabf71afec6_62 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_8dabf71afec6_62 (e : Evidence) (f : String → Fact) :
    ((review check_8dabf71afec6_62 e).1 = .recorded ↔
      check_8dabf71afec6_62.verbs ≠ [] ∧ e.scope check_8dabf71afec6_62.context = .yes ∧
      e.sameSubject check_8dabf71afec6_62.subject = .yes ∧
      ∀ v ∈ check_8dabf71afec6_62.verbs, e.measure v check_8dabf71afec6_62.subject = .yes) ∧
    review check_8dabf71afec6_62 {e with outcome := f} = ((review check_8dabf71afec6_62 e).1, f check_8dabf71afec6_62.subject) :=
  ⟨recorded_iff check_8dabf71afec6_62 e, outcome_independent check_8dabf71afec6_62 e f⟩
example : tests check_8dabf71afec6_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十五条（节选）　鼓励公共厕所提供热水洗手等服务。
工作措施与目标分列核对
-/
def check_a351da003a05_65 : Rule :=
  ⟨"", ["鼓励"], "公共厕所提供热水洗手等服务"⟩
theorem rule_a351da003a05_65 (e : Evidence) (f : String → Fact) :
    ((review check_a351da003a05_65 e).1 = .recorded ↔
      check_a351da003a05_65.verbs ≠ [] ∧ e.scope check_a351da003a05_65.context = .yes ∧
      e.sameSubject check_a351da003a05_65.subject = .yes ∧
      ∀ v ∈ check_a351da003a05_65.verbs, e.measure v check_a351da003a05_65.subject = .yes) ∧
    review check_a351da003a05_65 {e with outcome := f} = ((review check_a351da003a05_65 e).1, f check_a351da003a05_65.subject) :=
  ⟨recorded_iff check_a351da003a05_65 e, outcome_independent check_a351da003a05_65 e f⟩
example : tests check_a351da003a05_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
