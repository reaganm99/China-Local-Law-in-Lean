import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十三条（节选）　自治州人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_e6983cc7edef_33 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_e6983cc7edef_33 (e : Evidence) (f : String → Fact) :
    ((review check_e6983cc7edef_33 e).1 = .recorded ↔
      check_e6983cc7edef_33.verbs ≠ [] ∧ e.scope check_e6983cc7edef_33.context = .yes ∧
      e.sameSubject check_e6983cc7edef_33.subject = .yes ∧
      ∀ v ∈ check_e6983cc7edef_33.verbs, e.measure v check_e6983cc7edef_33.subject = .yes) ∧
    review check_e6983cc7edef_33 {e with outcome := f} = ((review check_e6983cc7edef_33 e).1, f check_e6983cc7edef_33.subject) :=
  ⟨recorded_iff check_e6983cc7edef_33 e, outcome_independent check_e6983cc7edef_33 e f⟩
example : tests check_e6983cc7edef_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第四十九条（节选）　自治州人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_e6983cc7edef_49 : Rule :=
  ⟨"自治州人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_e6983cc7edef_49 (e : Evidence) (f : String → Fact) :
    ((review check_e6983cc7edef_49 e).1 = .recorded ↔
      check_e6983cc7edef_49.verbs ≠ [] ∧ e.scope check_e6983cc7edef_49.context = .yes ∧
      e.sameSubject check_e6983cc7edef_49.subject = .yes ∧
      ∀ v ∈ check_e6983cc7edef_49.verbs, e.measure v check_e6983cc7edef_49.subject = .yes) ∧
    review check_e6983cc7edef_49 {e with outcome := f} = ((review check_e6983cc7edef_49 e).1, f check_e6983cc7edef_49.subject) :=
  ⟨recorded_iff check_e6983cc7edef_49 e, outcome_independent check_e6983cc7edef_49 e f⟩
example : tests check_e6983cc7edef_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
