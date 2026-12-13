import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十一条（节选）　市、县（区）人民政府应当采取措施保证中小学校、幼儿园按照规划进行建设。
工作措施与目标分列核对
-/
def check_1ac784f9fbd1_11 : Rule :=
  ⟨"市、县（区）人民政府应当", ["采取"], "措施保证中小学校、幼儿园按照规划进行建设"⟩
theorem rule_1ac784f9fbd1_11 (e : Evidence) (f : String → Fact) :
    ((review check_1ac784f9fbd1_11 e).1 = .recorded ↔
      check_1ac784f9fbd1_11.verbs ≠ [] ∧ e.scope check_1ac784f9fbd1_11.context = .yes ∧
      e.sameSubject check_1ac784f9fbd1_11.subject = .yes ∧
      ∀ v ∈ check_1ac784f9fbd1_11.verbs, e.measure v check_1ac784f9fbd1_11.subject = .yes) ∧
    review check_1ac784f9fbd1_11 {e with outcome := f} = ((review check_1ac784f9fbd1_11 e).1, f check_1ac784f9fbd1_11.subject) :=
  ⟨recorded_iff check_1ac784f9fbd1_11 e, outcome_independent check_1ac784f9fbd1_11 e f⟩
example : tests check_1ac784f9fbd1_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第二十条（节选）　鼓励成立法治宣传志愿者协会，支持法治宣传志愿者开展法治讲座、法治文艺、法律服务等法治宣传教育活动。
工作措施与目标分列核对
-/
def check_ab71613475ed_20 : Rule :=
  ⟨"", ["鼓励"], "成立法治宣传志愿者协会，支持法治宣传志愿者开展法治讲座、法治文艺、法律服务等法治宣传教育活动"⟩
theorem rule_ab71613475ed_20 (e : Evidence) (f : String → Fact) :
    ((review check_ab71613475ed_20 e).1 = .recorded ↔
      check_ab71613475ed_20.verbs ≠ [] ∧ e.scope check_ab71613475ed_20.context = .yes ∧
      e.sameSubject check_ab71613475ed_20.subject = .yes ∧
      ∀ v ∈ check_ab71613475ed_20.verbs, e.measure v check_ab71613475ed_20.subject = .yes) ∧
    review check_ab71613475ed_20 {e with outcome := f} = ((review check_ab71613475ed_20 e).1, f check_ab71613475ed_20.subject) :=
  ⟨recorded_iff check_ab71613475ed_20 e, outcome_independent check_ab71613475ed_20 e f⟩
example : tests check_ab71613475ed_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
