import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三十条（节选）　鼓励建筑垃圾的资源化利用，支持建筑垃圾再生产品的生产企业发展，鼓励建设工程选用建筑垃圾再生产品和可回收利用的建筑材料。
工作措施与目标分列核对
-/
def check_ed87aab0dcb2_30 : Rule :=
  ⟨"", ["鼓励"], "建筑垃圾的资源化利用，支持建筑垃圾再生产品的生产企业发展，鼓励建设工程选用建筑垃圾再生产品和可回收利用的建筑材料"⟩
theorem rule_ed87aab0dcb2_30 (e : Evidence) (f : String → Fact) :
    ((review check_ed87aab0dcb2_30 e).1 = .recorded ↔
      check_ed87aab0dcb2_30.verbs ≠ [] ∧ e.scope check_ed87aab0dcb2_30.context = .yes ∧
      e.sameSubject check_ed87aab0dcb2_30.subject = .yes ∧
      ∀ v ∈ check_ed87aab0dcb2_30.verbs, e.measure v check_ed87aab0dcb2_30.subject = .yes) ∧
    review check_ed87aab0dcb2_30 {e with outcome := f} = ((review check_ed87aab0dcb2_30 e).1, f check_ed87aab0dcb2_30.subject) :=
  ⟨recorded_iff check_ed87aab0dcb2_30 e, outcome_independent check_ed87aab0dcb2_30 e f⟩
example : tests check_ed87aab0dcb2_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二十一条（节选）　鼓励和扶持发展城市垃圾综合利用项目，整合不同类型的垃圾处理，促进固体废物综合利用园区化、规模化、信息化和产业化。
两项措施逐项核对
-/
def check_266a91480f88_21 : Rule :=
  ⟨"", ["鼓励", "扶持"], "发展城市垃圾综合利用项目，整合不同类型的垃圾处理，促进固体废物综合利用园区化、规模化、信息化和产业化"⟩
theorem rule_266a91480f88_21 (e : Evidence) (f : String → Fact) :
    ((review check_266a91480f88_21 e).1 = .recorded ↔
      check_266a91480f88_21.verbs ≠ [] ∧ e.scope check_266a91480f88_21.context = .yes ∧
      e.sameSubject check_266a91480f88_21.subject = .yes ∧
      ∀ v ∈ check_266a91480f88_21.verbs, e.measure v check_266a91480f88_21.subject = .yes) ∧
    review check_266a91480f88_21 {e with outcome := f} = ((review check_266a91480f88_21 e).1, f check_266a91480f88_21.subject) :=
  ⟨recorded_iff check_266a91480f88_21 e, outcome_independent check_266a91480f88_21 e f⟩
example : tests check_266a91480f88_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
