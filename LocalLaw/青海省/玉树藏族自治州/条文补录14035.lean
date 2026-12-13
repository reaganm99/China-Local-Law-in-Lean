import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十六条（节选）　鼓励和支持具备条件的传统建筑作为博物馆、村史馆、非物质文化遗产传习所、文化站、图书室等场所和文化创意产业、传统技艺体验等基地，推动传统文化遗产的活化利用与传承。
两项措施逐项核对
-/
def check_2523b0ec3d4b_36 : Rule :=
  ⟨"", ["鼓励", "支持"], "具备条件的传统建筑作为博物馆、村史馆、非物质文化遗产传习所、文化站、图书室等场所和文化创意产业、传统技艺体验等基地，推动传统文化遗产的活化利用与传承"⟩
theorem rule_2523b0ec3d4b_36 (e : Evidence) (f : String → Fact) :
    ((review check_2523b0ec3d4b_36 e).1 = .recorded ↔
      check_2523b0ec3d4b_36.verbs ≠ [] ∧ e.scope check_2523b0ec3d4b_36.context = .yes ∧
      e.sameSubject check_2523b0ec3d4b_36.subject = .yes ∧
      ∀ v ∈ check_2523b0ec3d4b_36.verbs, e.measure v check_2523b0ec3d4b_36.subject = .yes) ∧
    review check_2523b0ec3d4b_36 {e with outcome := f} = ((review check_2523b0ec3d4b_36 e).1, f check_2523b0ec3d4b_36.subject) :=
  ⟨recorded_iff check_2523b0ec3d4b_36 e, outcome_independent check_2523b0ec3d4b_36 e f⟩
example : tests check_2523b0ec3d4b_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十二条（节选）　支持有条件的普通公路改造为观光旅游公路，鼓励高速公路、国道、省道等的服务区、养护站、道班提供旅游服务。
工作措施与目标分列核对
-/
def check_767f05af29a5_12 : Rule :=
  ⟨"", ["支持"], "有条件的普通公路改造为观光旅游公路，鼓励高速公路、国道、省道等的服务区、养护站、道班提供旅游服务"⟩
theorem rule_767f05af29a5_12 (e : Evidence) (f : String → Fact) :
    ((review check_767f05af29a5_12 e).1 = .recorded ↔
      check_767f05af29a5_12.verbs ≠ [] ∧ e.scope check_767f05af29a5_12.context = .yes ∧
      e.sameSubject check_767f05af29a5_12.subject = .yes ∧
      ∀ v ∈ check_767f05af29a5_12.verbs, e.measure v check_767f05af29a5_12.subject = .yes) ∧
    review check_767f05af29a5_12 {e with outcome := f} = ((review check_767f05af29a5_12 e).1, f check_767f05af29a5_12.subject) :=
  ⟨recorded_iff check_767f05af29a5_12 e, outcome_independent check_767f05af29a5_12 e f⟩
example : tests check_767f05af29a5_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十一条（节选）　鼓励国际生态旅游重点景区（点）和旅游企业培育特色明显的生态旅游资源品牌。
工作措施与目标分列核对
-/
def check_767f05af29a5_31 : Rule :=
  ⟨"", ["鼓励"], "国际生态旅游重点景区（点）和旅游企业培育特色明显的生态旅游资源品牌"⟩
theorem rule_767f05af29a5_31 (e : Evidence) (f : String → Fact) :
    ((review check_767f05af29a5_31 e).1 = .recorded ↔
      check_767f05af29a5_31.verbs ≠ [] ∧ e.scope check_767f05af29a5_31.context = .yes ∧
      e.sameSubject check_767f05af29a5_31.subject = .yes ∧
      ∀ v ∈ check_767f05af29a5_31.verbs, e.measure v check_767f05af29a5_31.subject = .yes) ∧
    review check_767f05af29a5_31 {e with outcome := f} = ((review check_767f05af29a5_31 e).1, f check_767f05af29a5_31.subject) :=
  ⟨recorded_iff check_767f05af29a5_31 e, outcome_independent check_767f05af29a5_31 e f⟩
example : tests check_767f05af29a5_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十一条（节选）　鼓励高等院校、科研机构、企业和社会组织围绕高寒高海拔地区固体废物减量化、资源化、无害化开展技术研究、成果转化与示范应用。
工作措施与目标分列核对
-/
def check_6fea64d53765_41 : Rule :=
  ⟨"", ["鼓励"], "高等院校、科研机构、企业和社会组织围绕高寒高海拔地区固体废物减量化、资源化、无害化开展技术研究、成果转化与示范应用"⟩
theorem rule_6fea64d53765_41 (e : Evidence) (f : String → Fact) :
    ((review check_6fea64d53765_41 e).1 = .recorded ↔
      check_6fea64d53765_41.verbs ≠ [] ∧ e.scope check_6fea64d53765_41.context = .yes ∧
      e.sameSubject check_6fea64d53765_41.subject = .yes ∧
      ∀ v ∈ check_6fea64d53765_41.verbs, e.measure v check_6fea64d53765_41.subject = .yes) ∧
    review check_6fea64d53765_41 {e with outcome := f} = ((review check_6fea64d53765_41 e).1, f check_6fea64d53765_41.subject) :=
  ⟨recorded_iff check_6fea64d53765_41 e, outcome_independent check_6fea64d53765_41 e f⟩
example : tests check_6fea64d53765_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
