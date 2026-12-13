import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立政务数据资源管理和信息共享应用工作机制，实行政务数据资源统一目录管理，做到共享为常态、不共享为例外。
工作措施与目标分列核对
-/
def check_8c9207a71c16_23 : Rule :=
  ⟨"市、县（区）人民政府应当", ["建立"], "政务数据资源管理和信息共享应用工作机制，实行政务数据资源统一目录管理，做到共享为常态、不共享为例外"⟩
theorem rule_8c9207a71c16_23 (e : Evidence) (f : String → Fact) :
    ((review check_8c9207a71c16_23 e).1 = .recorded ↔
      check_8c9207a71c16_23.verbs ≠ [] ∧ e.scope check_8c9207a71c16_23.context = .yes ∧
      e.sameSubject check_8c9207a71c16_23.subject = .yes ∧
      ∀ v ∈ check_8c9207a71c16_23.verbs, e.measure v check_8c9207a71c16_23.subject = .yes) ∧
    review check_8c9207a71c16_23 {e with outcome := f} = ((review check_8c9207a71c16_23 e).1, f check_8c9207a71c16_23.subject) :=
  ⟨recorded_iff check_8c9207a71c16_23 e, outcome_independent check_8c9207a71c16_23 e f⟩
example : tests check_8c9207a71c16_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十一条（节选）　鼓励城镇居民通过租赁产权明晰的闲置宅基地房屋、合作经营方式开展民宿经营，支持农户和返乡人员开发利用自有房屋经营民宿。
工作措施与目标分列核对
-/
def check_2b9aee0fd7bf_11 : Rule :=
  ⟨"", ["鼓励"], "城镇居民通过租赁产权明晰的闲置宅基地房屋、合作经营方式开展民宿经营，支持农户和返乡人员开发利用自有房屋经营民宿"⟩
theorem rule_2b9aee0fd7bf_11 (e : Evidence) (f : String → Fact) :
    ((review check_2b9aee0fd7bf_11 e).1 = .recorded ↔
      check_2b9aee0fd7bf_11.verbs ≠ [] ∧ e.scope check_2b9aee0fd7bf_11.context = .yes ∧
      e.sameSubject check_2b9aee0fd7bf_11.subject = .yes ∧
      ∀ v ∈ check_2b9aee0fd7bf_11.verbs, e.measure v check_2b9aee0fd7bf_11.subject = .yes) ∧
    review check_2b9aee0fd7bf_11 {e with outcome := f} = ((review check_2b9aee0fd7bf_11 e).1, f check_2b9aee0fd7bf_11.subject) :=
  ⟨recorded_iff check_2b9aee0fd7bf_11 e, outcome_independent check_2b9aee0fd7bf_11 e f⟩
example : tests check_2b9aee0fd7bf_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
