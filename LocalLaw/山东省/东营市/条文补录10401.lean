import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三十二条（节选）　鼓励体育运动学校、体育俱乐部开设公益性课后体育兴趣班，支持学校与社会力量合作创建公益性体育俱乐部。
工作措施与目标分列核对
-/
def check_0bd4a23a317b_32 : Rule :=
  ⟨"", ["鼓励"], "体育运动学校、体育俱乐部开设公益性课后体育兴趣班，支持学校与社会力量合作创建公益性体育俱乐部"⟩
theorem rule_0bd4a23a317b_32 (e : Evidence) (f : String → Fact) :
    ((review check_0bd4a23a317b_32 e).1 = .recorded ↔
      check_0bd4a23a317b_32.verbs ≠ [] ∧ e.scope check_0bd4a23a317b_32.context = .yes ∧
      e.sameSubject check_0bd4a23a317b_32.subject = .yes ∧
      ∀ v ∈ check_0bd4a23a317b_32.verbs, e.measure v check_0bd4a23a317b_32.subject = .yes) ∧
    review check_0bd4a23a317b_32 {e with outcome := f} = ((review check_0bd4a23a317b_32 e).1, f check_0bd4a23a317b_32.subject) :=
  ⟨recorded_iff check_0bd4a23a317b_32 e, outcome_independent check_0bd4a23a317b_32 e f⟩
example : tests check_0bd4a23a317b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十二条（节选）　市人民代表大会及其常务委员会加强对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用。
工作措施与目标分列核对
-/
def check_797c8ad1598d_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用"⟩
theorem rule_797c8ad1598d_12 (e : Evidence) (f : String → Fact) :
    ((review check_797c8ad1598d_12 e).1 = .recorded ↔
      check_797c8ad1598d_12.verbs ≠ [] ∧ e.scope check_797c8ad1598d_12.context = .yes ∧
      e.sameSubject check_797c8ad1598d_12.subject = .yes ∧
      ∀ v ∈ check_797c8ad1598d_12.verbs, e.measure v check_797c8ad1598d_12.subject = .yes) ∧
    review check_797c8ad1598d_12 {e with outcome := f} = ((review check_797c8ad1598d_12 e).1, f check_797c8ad1598d_12.subject) :=
  ⟨recorded_iff check_797c8ad1598d_12 e, outcome_independent check_797c8ad1598d_12 e f⟩
example : tests check_797c8ad1598d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第七十二条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_797c8ad1598d_72 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_797c8ad1598d_72 (e : Evidence) (f : String → Fact) :
    ((review check_797c8ad1598d_72 e).1 = .recorded ↔
      check_797c8ad1598d_72.verbs ≠ [] ∧ e.scope check_797c8ad1598d_72.context = .yes ∧
      e.sameSubject check_797c8ad1598d_72.subject = .yes ∧
      ∀ v ∈ check_797c8ad1598d_72.verbs, e.measure v check_797c8ad1598d_72.subject = .yes) ∧
    review check_797c8ad1598d_72 {e with outcome := f} = ((review check_797c8ad1598d_72 e).1, f check_797c8ad1598d_72.subject) :=
  ⟨recorded_iff check_797c8ad1598d_72 e, outcome_independent check_797c8ad1598d_72 e f⟩
example : tests check_797c8ad1598d_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
