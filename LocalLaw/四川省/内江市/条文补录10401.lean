import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第七十二条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_0ce8f41ab7e1_72 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_0ce8f41ab7e1_72 (e : Evidence) (f : String → Fact) :
    ((review check_0ce8f41ab7e1_72 e).1 = .recorded ↔
      check_0ce8f41ab7e1_72.verbs ≠ [] ∧ e.scope check_0ce8f41ab7e1_72.context = .yes ∧
      e.sameSubject check_0ce8f41ab7e1_72.subject = .yes ∧
      ∀ v ∈ check_0ce8f41ab7e1_72.verbs, e.measure v check_0ce8f41ab7e1_72.subject = .yes) ∧
    review check_0ce8f41ab7e1_72 {e with outcome := f} = ((review check_0ce8f41ab7e1_72 e).1, f check_0ce8f41ab7e1_72.subject) :=
  ⟨recorded_iff check_0ce8f41ab7e1_72 e, outcome_independent check_0ce8f41ab7e1_72 e f⟩
example : tests check_0ce8f41ab7e1_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十八条（节选）　鼓励餐饮合理消费、净菜上市、洁净农副产品进城，避免商品过度包装，倡导绿色办公。
工作措施与目标分列核对
-/
def check_d0bb90d4f38e_18 : Rule :=
  ⟨"", ["鼓励"], "餐饮合理消费、净菜上市、洁净农副产品进城，避免商品过度包装，倡导绿色办公"⟩
theorem rule_d0bb90d4f38e_18 (e : Evidence) (f : String → Fact) :
    ((review check_d0bb90d4f38e_18 e).1 = .recorded ↔
      check_d0bb90d4f38e_18.verbs ≠ [] ∧ e.scope check_d0bb90d4f38e_18.context = .yes ∧
      e.sameSubject check_d0bb90d4f38e_18.subject = .yes ∧
      ∀ v ∈ check_d0bb90d4f38e_18.verbs, e.measure v check_d0bb90d4f38e_18.subject = .yes) ∧
    review check_d0bb90d4f38e_18 {e with outcome := f} = ((review check_d0bb90d4f38e_18 e).1, f check_d0bb90d4f38e_18.subject) :=
  ⟨recorded_iff check_d0bb90d4f38e_18 e, outcome_independent check_d0bb90d4f38e_18 e f⟩
example : tests check_d0bb90d4f38e_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
