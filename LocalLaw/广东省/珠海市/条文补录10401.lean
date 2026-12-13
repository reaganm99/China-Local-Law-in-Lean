import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六十七条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_4bf95396d49a_67 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_4bf95396d49a_67 (e : Evidence) (f : String → Fact) :
    ((review check_4bf95396d49a_67 e).1 = .recorded ↔
      check_4bf95396d49a_67.verbs ≠ [] ∧ e.scope check_4bf95396d49a_67.context = .yes ∧
      e.sameSubject check_4bf95396d49a_67.subject = .yes ∧
      ∀ v ∈ check_4bf95396d49a_67.verbs, e.measure v check_4bf95396d49a_67.subject = .yes) ∧
    review check_4bf95396d49a_67 {e with outcome := f} = ((review check_4bf95396d49a_67 e).1, f check_4bf95396d49a_67.subject) :=
  ⟨recorded_iff check_4bf95396d49a_67 e, outcome_independent check_4bf95396d49a_67 e f⟩
example : tests check_4bf95396d49a_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第二十九条（节选）　政府鼓励采用综合管廊、共用管沟、共用管块等建设方式建设地下管线，提高地下空间利用效率。
工作措施与目标分列核对
-/
def check_e5f1db6603dc_29 : Rule :=
  ⟨"政府", ["鼓励"], "采用综合管廊、共用管沟、共用管块等建设方式建设地下管线，提高地下空间利用效率"⟩
theorem rule_e5f1db6603dc_29 (e : Evidence) (f : String → Fact) :
    ((review check_e5f1db6603dc_29 e).1 = .recorded ↔
      check_e5f1db6603dc_29.verbs ≠ [] ∧ e.scope check_e5f1db6603dc_29.context = .yes ∧
      e.sameSubject check_e5f1db6603dc_29.subject = .yes ∧
      ∀ v ∈ check_e5f1db6603dc_29.verbs, e.measure v check_e5f1db6603dc_29.subject = .yes) ∧
    review check_e5f1db6603dc_29 {e with outcome := f} = ((review check_e5f1db6603dc_29 e).1, f check_e5f1db6603dc_29.subject) :=
  ⟨recorded_iff check_e5f1db6603dc_29 e, outcome_independent check_e5f1db6603dc_29 e f⟩
example : tests check_e5f1db6603dc_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第十七条（节选）　市人民政府组织设立社会保险基金监督委员会，对社会保险基金的管理进行社会监督。
工作措施与目标分列核对
-/
def check_dca747e4086d_17 : Rule :=
  ⟨"市人民政府", ["组织"], "设立社会保险基金监督委员会，对社会保险基金的管理进行社会监督"⟩
theorem rule_dca747e4086d_17 (e : Evidence) (f : String → Fact) :
    ((review check_dca747e4086d_17 e).1 = .recorded ↔
      check_dca747e4086d_17.verbs ≠ [] ∧ e.scope check_dca747e4086d_17.context = .yes ∧
      e.sameSubject check_dca747e4086d_17.subject = .yes ∧
      ∀ v ∈ check_dca747e4086d_17.verbs, e.measure v check_dca747e4086d_17.subject = .yes) ∧
    review check_dca747e4086d_17 {e with outcome := f} = ((review check_dca747e4086d_17 e).1, f check_dca747e4086d_17.subject) :=
  ⟨recorded_iff check_dca747e4086d_17 e, outcome_independent check_dca747e4086d_17 e f⟩
example : tests check_dca747e4086d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
