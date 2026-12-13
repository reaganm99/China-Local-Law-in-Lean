import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第三条（节选）　开展义务植树活动，实行政府统一领导，主管机构组织，单位具体实施，公民广泛参与的组织形式；
地方治理明确措施的记录
-/
def check_0c077ca88687_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["开展"], "义务植树活动"⟩
theorem rule_0c077ca88687_3 (e : Evidence) (f : String → Fact) :
    ((review check_0c077ca88687_3 e).1 = .recorded ↔
      check_0c077ca88687_3.verbs ≠ [] ∧ e.scope check_0c077ca88687_3.context = .yes ∧
      e.sameSubject check_0c077ca88687_3.subject = .yes ∧
      ∀ v ∈ check_0c077ca88687_3.verbs, e.measure v check_0c077ca88687_3.subject = .yes) ∧
    review check_0c077ca88687_3 {e with outcome := f} = ((review check_0c077ca88687_3 e).1, f check_0c077ca88687_3.subject) :=
  ⟨recorded_iff check_0c077ca88687_3 e, outcome_independent check_0c077ca88687_3 e f⟩
example : tests check_0c077ca88687_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十一条（节选）　自治区依法设立志愿服务基金。
地方治理明确措施的记录
-/
def check_141abe6d9494_21 : Rule :=
  ⟨"自治区依法", ["设立"], "志愿服务基金"⟩
theorem rule_141abe6d9494_21 (e : Evidence) (f : String → Fact) :
    ((review check_141abe6d9494_21 e).1 = .recorded ↔
      check_141abe6d9494_21.verbs ≠ [] ∧ e.scope check_141abe6d9494_21.context = .yes ∧
      e.sameSubject check_141abe6d9494_21.subject = .yes ∧
      ∀ v ∈ check_141abe6d9494_21.verbs, e.measure v check_141abe6d9494_21.subject = .yes) ∧
    review check_141abe6d9494_21 {e with outcome := f} = ((review check_141abe6d9494_21 e).1, f check_141abe6d9494_21.subject) :=
  ⟨recorded_iff check_141abe6d9494_21 e, outcome_independent check_141abe6d9494_21 e f⟩
example : tests check_141abe6d9494_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
