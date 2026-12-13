import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十八条（节选）　住宅小区前期物业服务和保障性住房小区物业服务收费，实行政府指导价；
制度和政策行动的记录与成效分核
-/
def check_038f39fadb8d_48 : Rule :=
  ⟨"住宅小区前期物业服务和保障性住房小区物业服务收费，", ["实行"], "政府指导价"⟩
theorem rule_038f39fadb8d_48 (e : Evidence) (f : String → Fact) :
    ((review check_038f39fadb8d_48 e).1 = .recorded ↔
      check_038f39fadb8d_48.verbs ≠ [] ∧ e.scope check_038f39fadb8d_48.context = .yes ∧
      e.sameSubject check_038f39fadb8d_48.subject = .yes ∧
      ∀ v ∈ check_038f39fadb8d_48.verbs, e.measure v check_038f39fadb8d_48.subject = .yes) ∧
    review check_038f39fadb8d_48 {e with outcome := f} = ((review check_038f39fadb8d_48 e).1, f check_038f39fadb8d_48.subject) :=
  ⟨recorded_iff check_038f39fadb8d_48 e, outcome_independent check_038f39fadb8d_48 e f⟩
example : tests check_038f39fadb8d_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第三条（节选）　城市垃圾管理工作坚持政府主导、社会参与、因地制宜和分类处理的原则，推动实现城市垃圾减量化、资源化、无害化。
制度和政策行动的记录与成效分核
-/
def check_266a91480f88_3 : Rule :=
  ⟨"城市垃圾管理工作", ["坚持"], "政府主导、社会参与、因地制宜和分类处理的原则，推动实现城市垃圾减量化、资源化、无害化"⟩
theorem rule_266a91480f88_3 (e : Evidence) (f : String → Fact) :
    ((review check_266a91480f88_3 e).1 = .recorded ↔
      check_266a91480f88_3.verbs ≠ [] ∧ e.scope check_266a91480f88_3.context = .yes ∧
      e.sameSubject check_266a91480f88_3.subject = .yes ∧
      ∀ v ∈ check_266a91480f88_3.verbs, e.measure v check_266a91480f88_3.subject = .yes) ∧
    review check_266a91480f88_3 {e with outcome := f} = ((review check_266a91480f88_3 e).1, f check_266a91480f88_3.subject) :=
  ⟨recorded_iff check_266a91480f88_3 e, outcome_independent check_266a91480f88_3 e f⟩
example : tests check_266a91480f88_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十六条（节选）　在城市建成区、县城和城乡结合部全面推行清洁取暖，优先利用清洁能源供暖，逐步替代传统的能源消费方式。
制度和政策行动的记录与成效分核
-/
def check_65fbfef5b1cd_16 : Rule :=
  ⟨"在城市建成区、县城和城乡结合部全面", ["推行"], "清洁取暖，优先利用清洁能源供暖，逐步替代传统的能源消费方式"⟩
theorem rule_65fbfef5b1cd_16 (e : Evidence) (f : String → Fact) :
    ((review check_65fbfef5b1cd_16 e).1 = .recorded ↔
      check_65fbfef5b1cd_16.verbs ≠ [] ∧ e.scope check_65fbfef5b1cd_16.context = .yes ∧
      e.sameSubject check_65fbfef5b1cd_16.subject = .yes ∧
      ∀ v ∈ check_65fbfef5b1cd_16.verbs, e.measure v check_65fbfef5b1cd_16.subject = .yes) ∧
    review check_65fbfef5b1cd_16 {e with outcome := f} = ((review check_65fbfef5b1cd_16 e).1, f check_65fbfef5b1cd_16.subject) :=
  ⟨recorded_iff check_65fbfef5b1cd_16 e, outcome_independent check_65fbfef5b1cd_16 e f⟩
example : tests check_65fbfef5b1cd_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第六条（节选）　桑干河流域实行河长制，依法开展流域生态修复与保护工作。
制度和政策行动的记录与成效分核
-/
def check_adbd0f335c7d_6 : Rule :=
  ⟨"桑干河流域", ["实行"], "河长制，依法开展流域生态修复与保护工作"⟩
theorem rule_adbd0f335c7d_6 (e : Evidence) (f : String → Fact) :
    ((review check_adbd0f335c7d_6 e).1 = .recorded ↔
      check_adbd0f335c7d_6.verbs ≠ [] ∧ e.scope check_adbd0f335c7d_6.context = .yes ∧
      e.sameSubject check_adbd0f335c7d_6.subject = .yes ∧
      ∀ v ∈ check_adbd0f335c7d_6.verbs, e.measure v check_adbd0f335c7d_6.subject = .yes) ∧
    review check_adbd0f335c7d_6 {e with outcome := f} = ((review check_adbd0f335c7d_6 e).1, f check_adbd0f335c7d_6.subject) :=
  ⟨recorded_iff check_adbd0f335c7d_6 e, outcome_independent check_adbd0f335c7d_6 e f⟩
example : tests check_adbd0f335c7d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第五条（节选）　本市行政区域内实行林长制，设立市、县、乡、村四级林长，科学确定林长责任区域。
制度和政策行动的记录与成效分核
-/
def check_dc6d3b0dbf17_5 : Rule :=
  ⟨"本市行政区域内", ["实行"], "林长制，设立市、县、乡、村四级林长，科学确定林长责任区域"⟩
theorem rule_dc6d3b0dbf17_5 (e : Evidence) (f : String → Fact) :
    ((review check_dc6d3b0dbf17_5 e).1 = .recorded ↔
      check_dc6d3b0dbf17_5.verbs ≠ [] ∧ e.scope check_dc6d3b0dbf17_5.context = .yes ∧
      e.sameSubject check_dc6d3b0dbf17_5.subject = .yes ∧
      ∀ v ∈ check_dc6d3b0dbf17_5.verbs, e.measure v check_dc6d3b0dbf17_5.subject = .yes) ∧
    review check_dc6d3b0dbf17_5 {e with outcome := f} = ((review check_dc6d3b0dbf17_5 e).1, f check_dc6d3b0dbf17_5.subject) :=
  ⟨recorded_iff check_dc6d3b0dbf17_5 e, outcome_independent check_dc6d3b0dbf17_5 e f⟩
example : tests check_dc6d3b0dbf17_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
