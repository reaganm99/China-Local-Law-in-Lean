import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十八条（节选）　鼓励乡镇企业技术创新，乡镇企业用于技术改造和新产品开发的费用从成本中据实列支。
工作措施与目标分列核对
-/
def check_be3312706a53_18 : Rule :=
  ⟨"", ["鼓励"], "乡镇企业技术创新，乡镇企业用于技术改造和新产品开发的费用从成本中据实列支"⟩
theorem rule_be3312706a53_18 (e : Evidence) (f : String → Fact) :
    ((review check_be3312706a53_18 e).1 = .recorded ↔
      check_be3312706a53_18.verbs ≠ [] ∧ e.scope check_be3312706a53_18.context = .yes ∧
      e.sameSubject check_be3312706a53_18.subject = .yes ∧
      ∀ v ∈ check_be3312706a53_18.verbs, e.measure v check_be3312706a53_18.subject = .yes) ∧
    review check_be3312706a53_18 {e with outcome := f} = ((review check_be3312706a53_18 e).1, f check_be3312706a53_18.subject) :=
  ⟨recorded_iff check_be3312706a53_18 e, outcome_independent check_be3312706a53_18 e f⟩
example : tests check_be3312706a53_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第九条（节选）　鼓励、支持社会力量和个人捐赠。
两项措施逐项核对
-/
def check_65200513a5f1_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量和个人捐赠"⟩
theorem rule_65200513a5f1_9 (e : Evidence) (f : String → Fact) :
    ((review check_65200513a5f1_9 e).1 = .recorded ↔
      check_65200513a5f1_9.verbs ≠ [] ∧ e.scope check_65200513a5f1_9.context = .yes ∧
      e.sameSubject check_65200513a5f1_9.subject = .yes ∧
      ∀ v ∈ check_65200513a5f1_9.verbs, e.measure v check_65200513a5f1_9.subject = .yes) ∧
    review check_65200513a5f1_9 {e with outcome := f} = ((review check_65200513a5f1_9 e).1, f check_65200513a5f1_9.subject) :=
  ⟨recorded_iff check_65200513a5f1_9 e, outcome_independent check_65200513a5f1_9 e f⟩
example : tests check_65200513a5f1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十七条（节选）　鼓励企业投资建设奶源基地。
工作措施与目标分列核对
-/
def check_0256bb63654b_17 : Rule :=
  ⟨"", ["鼓励"], "企业投资建设奶源基地"⟩
theorem rule_0256bb63654b_17 (e : Evidence) (f : String → Fact) :
    ((review check_0256bb63654b_17 e).1 = .recorded ↔
      check_0256bb63654b_17.verbs ≠ [] ∧ e.scope check_0256bb63654b_17.context = .yes ∧
      e.sameSubject check_0256bb63654b_17.subject = .yes ∧
      ∀ v ∈ check_0256bb63654b_17.verbs, e.measure v check_0256bb63654b_17.subject = .yes) ∧
    review check_0256bb63654b_17 {e with outcome := f} = ((review check_0256bb63654b_17 e).1, f check_0256bb63654b_17.subject) :=
  ⟨recorded_iff check_0256bb63654b_17 e, outcome_independent check_0256bb63654b_17 e f⟩
example : tests check_0256bb63654b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十四条（节选）　鼓励和提倡企业、社会团体、集体或个人在自愿基础上资助义务教育。
两项措施逐项核对
-/
def check_32b7abce4e02_34 : Rule :=
  ⟨"", ["鼓励", "提倡"], "企业、社会团体、集体或个人在自愿基础上资助义务教育"⟩
theorem rule_32b7abce4e02_34 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_34 e).1 = .recorded ↔
      check_32b7abce4e02_34.verbs ≠ [] ∧ e.scope check_32b7abce4e02_34.context = .yes ∧
      e.sameSubject check_32b7abce4e02_34.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_34.verbs, e.measure v check_32b7abce4e02_34.subject = .yes) ∧
    review check_32b7abce4e02_34 {e with outcome := f} = ((review check_32b7abce4e02_34 e).1, f check_32b7abce4e02_34.subject) :=
  ⟨recorded_iff check_32b7abce4e02_34 e, outcome_independent check_32b7abce4e02_34 e f⟩
example : tests check_32b7abce4e02_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十七条（节选）　鼓励和支持企业、事业单位和其他社会力量举办各类小学或初级中等学校。
两项措施逐项核对
-/
def check_32b7abce4e02_37 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、事业单位和其他社会力量举办各类小学或初级中等学校"⟩
theorem rule_32b7abce4e02_37 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_37 e).1 = .recorded ↔
      check_32b7abce4e02_37.verbs ≠ [] ∧ e.scope check_32b7abce4e02_37.context = .yes ∧
      e.sameSubject check_32b7abce4e02_37.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_37.verbs, e.measure v check_32b7abce4e02_37.subject = .yes) ∧
    review check_32b7abce4e02_37 {e with outcome := f} = ((review check_32b7abce4e02_37 e).1, f check_32b7abce4e02_37.subject) :=
  ⟨recorded_iff check_32b7abce4e02_37 e, outcome_independent check_32b7abce4e02_37 e f⟩
example : tests check_32b7abce4e02_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十四条（节选）　各级各类学校及其他教育机构实行教师职务制度。
工作措施与目标分列核对
-/
def check_34ed1c097421_14 : Rule :=
  ⟨"各级各类学校及其他教育机构", ["实行"], "教师职务制度"⟩
theorem rule_34ed1c097421_14 (e : Evidence) (f : String → Fact) :
    ((review check_34ed1c097421_14 e).1 = .recorded ↔
      check_34ed1c097421_14.verbs ≠ [] ∧ e.scope check_34ed1c097421_14.context = .yes ∧
      e.sameSubject check_34ed1c097421_14.subject = .yes ∧
      ∀ v ∈ check_34ed1c097421_14.verbs, e.measure v check_34ed1c097421_14.subject = .yes) ∧
    review check_34ed1c097421_14 {e with outcome := f} = ((review check_34ed1c097421_14 e).1, f check_34ed1c097421_14.subject) :=
  ⟨recorded_iff check_34ed1c097421_14 e, outcome_independent check_34ed1c097421_14 e f⟩
example : tests check_34ed1c097421_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四条（节选）　本省推行和完善母婴保健保偿责任制。
两项措施逐项核对
-/
def check_2faecfb8e650_4 : Rule :=
  ⟨"本省", ["推行", "完善"], "母婴保健保偿责任制"⟩
theorem rule_2faecfb8e650_4 (e : Evidence) (f : String → Fact) :
    ((review check_2faecfb8e650_4 e).1 = .recorded ↔
      check_2faecfb8e650_4.verbs ≠ [] ∧ e.scope check_2faecfb8e650_4.context = .yes ∧
      e.sameSubject check_2faecfb8e650_4.subject = .yes ∧
      ∀ v ∈ check_2faecfb8e650_4.verbs, e.measure v check_2faecfb8e650_4.subject = .yes) ∧
    review check_2faecfb8e650_4 {e with outcome := f} = ((review check_2faecfb8e650_4 e).1, f check_2faecfb8e650_4.subject) :=
  ⟨recorded_iff check_2faecfb8e650_4 e, outcome_independent check_2faecfb8e650_4 e f⟩
example : tests check_2faecfb8e650_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十九条（节选）　鼓励大、中专毕业生到民族学校任教。
工作措施与目标分列核对
-/
def check_a82d1d841bfd_19 : Rule :=
  ⟨"", ["鼓励"], "大、中专毕业生到民族学校任教"⟩
theorem rule_a82d1d841bfd_19 (e : Evidence) (f : String → Fact) :
    ((review check_a82d1d841bfd_19 e).1 = .recorded ↔
      check_a82d1d841bfd_19.verbs ≠ [] ∧ e.scope check_a82d1d841bfd_19.context = .yes ∧
      e.sameSubject check_a82d1d841bfd_19.subject = .yes ∧
      ∀ v ∈ check_a82d1d841bfd_19.verbs, e.measure v check_a82d1d841bfd_19.subject = .yes) ∧
    review check_a82d1d841bfd_19 {e with outcome := f} = ((review check_a82d1d841bfd_19 e).1, f check_a82d1d841bfd_19.subject) :=
  ⟨recorded_iff check_a82d1d841bfd_19 e, outcome_independent check_a82d1d841bfd_19 e f⟩
example : tests check_a82d1d841bfd_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三十二条（节选）　鼓励高等学校、科研机构、企业等建立健全知识产权内部管理和保护制度，采取保护措施，提高保护意识，增强自我保护能力。
工作措施与目标分列核对
-/
def check_7035628d2f11_32 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研机构、企业等建立健全知识产权内部管理和保护制度，采取保护措施，提高保护意识，增强自我保护能力"⟩
theorem rule_7035628d2f11_32 (e : Evidence) (f : String → Fact) :
    ((review check_7035628d2f11_32 e).1 = .recorded ↔
      check_7035628d2f11_32.verbs ≠ [] ∧ e.scope check_7035628d2f11_32.context = .yes ∧
      e.sameSubject check_7035628d2f11_32.subject = .yes ∧
      ∀ v ∈ check_7035628d2f11_32.verbs, e.measure v check_7035628d2f11_32.subject = .yes) ∧
    review check_7035628d2f11_32 {e with outcome := f} = ((review check_7035628d2f11_32 e).1, f check_7035628d2f11_32.subject) :=
  ⟨recorded_iff check_7035628d2f11_32 e, outcome_independent check_7035628d2f11_32 e f⟩
example : tests check_7035628d2f11_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
