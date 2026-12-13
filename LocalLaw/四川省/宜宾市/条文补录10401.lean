import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十三条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_6debdb6cee23_73 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_6debdb6cee23_73 (e : Evidence) (f : String → Fact) :
    ((review check_6debdb6cee23_73 e).1 = .recorded ↔
      check_6debdb6cee23_73.verbs ≠ [] ∧ e.scope check_6debdb6cee23_73.context = .yes ∧
      e.sameSubject check_6debdb6cee23_73.subject = .yes ∧
      ∀ v ∈ check_6debdb6cee23_73.verbs, e.measure v check_6debdb6cee23_73.subject = .yes) ∧
    review check_6debdb6cee23_73 {e with outcome := f} = ((review check_6debdb6cee23_73 e).1, f check_6debdb6cee23_73.subject) :=
  ⟨recorded_iff check_6debdb6cee23_73 e, outcome_independent check_6debdb6cee23_73 e f⟩
example : tests check_6debdb6cee23_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第四条（节选）　宜宾三江新区管理委员会依法统筹做好辖区内海绵城市建设管理工作，发挥示范引领作用。
工作措施与目标分列核对
-/
def check_bc812ecb41d5_4 : Rule :=
  ⟨"宜宾三江新区管理委员会依法", ["统筹"], "做好辖区内海绵城市建设管理工作，发挥示范引领作用"⟩
theorem rule_bc812ecb41d5_4 (e : Evidence) (f : String → Fact) :
    ((review check_bc812ecb41d5_4 e).1 = .recorded ↔
      check_bc812ecb41d5_4.verbs ≠ [] ∧ e.scope check_bc812ecb41d5_4.context = .yes ∧
      e.sameSubject check_bc812ecb41d5_4.subject = .yes ∧
      ∀ v ∈ check_bc812ecb41d5_4.verbs, e.measure v check_bc812ecb41d5_4.subject = .yes) ∧
    review check_bc812ecb41d5_4 {e with outcome := f} = ((review check_bc812ecb41d5_4 e).1, f check_bc812ecb41d5_4.subject) :=
  ⟨recorded_iff check_bc812ecb41d5_4 e, outcome_independent check_bc812ecb41d5_4 e f⟩
example : tests check_bc812ecb41d5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
