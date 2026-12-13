import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十条（节选）　8.经批准允许在施工现场搅拌混凝土、砂浆的，采取降尘防尘措施；
地方治理明确措施的记录
-/
def check_c3575f281dbf_20 : Rule :=
  ⟨"8.经批准允许在施工现场搅拌混凝土、砂浆的，", ["采取"], "降尘防尘措施"⟩
theorem rule_c3575f281dbf_20 (e : Evidence) (f : String → Fact) :
    ((review check_c3575f281dbf_20 e).1 = .recorded ↔
      check_c3575f281dbf_20.verbs ≠ [] ∧ e.scope check_c3575f281dbf_20.context = .yes ∧
      e.sameSubject check_c3575f281dbf_20.subject = .yes ∧
      ∀ v ∈ check_c3575f281dbf_20.verbs, e.measure v check_c3575f281dbf_20.subject = .yes) ∧
    review check_c3575f281dbf_20 {e with outcome := f} = ((review check_c3575f281dbf_20 e).1, f check_c3575f281dbf_20.subject) :=
  ⟨recorded_iff check_c3575f281dbf_20 e, outcome_independent check_c3575f281dbf_20 e f⟩
example : tests check_c3575f281dbf_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第九条（节选）　水源保护区划分为一级保护区、二级保护区，并在保护区外围设立准保护区，实行分级保护与管理。
地方治理明确措施的记录
-/
def check_d1f860fe7ac5_9 : Rule :=
  ⟨"水源保护区划分为一级保护区、二级保护区，并在保护区外围设立准保护区，", ["实行"], "分级保护与管理"⟩
theorem rule_d1f860fe7ac5_9 (e : Evidence) (f : String → Fact) :
    ((review check_d1f860fe7ac5_9 e).1 = .recorded ↔
      check_d1f860fe7ac5_9.verbs ≠ [] ∧ e.scope check_d1f860fe7ac5_9.context = .yes ∧
      e.sameSubject check_d1f860fe7ac5_9.subject = .yes ∧
      ∀ v ∈ check_d1f860fe7ac5_9.verbs, e.measure v check_d1f860fe7ac5_9.subject = .yes) ∧
    review check_d1f860fe7ac5_9 {e with outcome := f} = ((review check_d1f860fe7ac5_9 e).1, f check_d1f860fe7ac5_9.subject) :=
  ⟨recorded_iff check_d1f860fe7ac5_9 e, outcome_independent check_d1f860fe7ac5_9 e f⟩
example : tests check_d1f860fe7ac5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第二十二条（节选）　饮用水供水单位对供水水质负责，做好取水口和出水口的水质检测工作，保障供水设施安全可靠运行、供水水质符合国家有关标准。
地方治理明确措施的记录
-/
def check_d1f860fe7ac5_22 : Rule :=
  ⟨"饮用水供水单位对供水水质负责，做好取水口和出水口的水质检测工作，", ["保障"], "供水设施安全可靠运行、供水水质符合国家有关标准"⟩
theorem rule_d1f860fe7ac5_22 (e : Evidence) (f : String → Fact) :
    ((review check_d1f860fe7ac5_22 e).1 = .recorded ↔
      check_d1f860fe7ac5_22.verbs ≠ [] ∧ e.scope check_d1f860fe7ac5_22.context = .yes ∧
      e.sameSubject check_d1f860fe7ac5_22.subject = .yes ∧
      ∀ v ∈ check_d1f860fe7ac5_22.verbs, e.measure v check_d1f860fe7ac5_22.subject = .yes) ∧
    review check_d1f860fe7ac5_22 {e with outcome := f} = ((review check_d1f860fe7ac5_22 e).1, f check_d1f860fe7ac5_22.subject) :=
  ⟨recorded_iff check_d1f860fe7ac5_22 e, outcome_independent check_d1f860fe7ac5_22 e f⟩
example : tests check_d1f860fe7ac5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第五条（节选）　县级以上人民政府设置的河长制工作机构，承担河长制组织实施具体工作，落实河长确定的事项。
地方治理明确措施的记录
-/
def check_18b4a453138b_5 : Rule :=
  ⟨"县级以上人民政府设置的河长制工作机构，承担河长制组织实施具体工作，", ["落实"], "河长确定的事项"⟩
theorem rule_18b4a453138b_5 (e : Evidence) (f : String → Fact) :
    ((review check_18b4a453138b_5 e).1 = .recorded ↔
      check_18b4a453138b_5.verbs ≠ [] ∧ e.scope check_18b4a453138b_5.context = .yes ∧
      e.sameSubject check_18b4a453138b_5.subject = .yes ∧
      ∀ v ∈ check_18b4a453138b_5.verbs, e.measure v check_18b4a453138b_5.subject = .yes) ∧
    review check_18b4a453138b_5 {e with outcome := f} = ((review check_18b4a453138b_5 e).1, f check_18b4a453138b_5.subject) :=
  ⟨recorded_iff check_18b4a453138b_5 e, outcome_independent check_18b4a453138b_5 e f⟩
example : tests check_18b4a453138b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
