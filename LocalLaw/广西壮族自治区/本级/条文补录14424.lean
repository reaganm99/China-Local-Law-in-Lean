import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十一条（节选）　支持边境贸易创新发展，鼓励发展边境特色加工产业，支持边民向边境地区加工企业销售一定额度的互市贸易进口商品。
工作措施与目标分列核对
-/
def check_c0adb6b0108b_31 : Rule :=
  ⟨"", ["支持"], "边境贸易创新发展，鼓励发展边境特色加工产业，支持边民向边境地区加工企业销售一定额度的互市贸易进口商品"⟩
theorem rule_c0adb6b0108b_31 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_31 e).1 = .recorded ↔
      check_c0adb6b0108b_31.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_31.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_31.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_31.verbs, e.measure v check_c0adb6b0108b_31.subject = .yes) ∧
    review check_c0adb6b0108b_31 {e with outcome := f} = ((review check_c0adb6b0108b_31 e).1, f check_c0adb6b0108b_31.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_31 e, outcome_independent check_c0adb6b0108b_31 e f⟩
example : tests check_c0adb6b0108b_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十二条（节选）　支持跨境电子商务产业创新发展，探索跨境电子商务新模式，支持发展适应市场需求的跨境电子商务经营新业态，建立适应跨境电子商务的通关、税收征管、支付结算、退换货等新机制。
工作措施与目标分列核对
-/
def check_c0adb6b0108b_32 : Rule :=
  ⟨"", ["支持"], "跨境电子商务产业创新发展，探索跨境电子商务新模式，支持发展适应市场需求的跨境电子商务经营新业态，建立适应跨境电子商务的通关、税收征管、支付结算、退换货等新机制"⟩
theorem rule_c0adb6b0108b_32 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_32 e).1 = .recorded ↔
      check_c0adb6b0108b_32.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_32.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_32.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_32.verbs, e.measure v check_c0adb6b0108b_32.subject = .yes) ∧
    review check_c0adb6b0108b_32 {e with outcome := f} = ((review check_c0adb6b0108b_32 e).1, f check_c0adb6b0108b_32.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_32 e, outcome_independent check_c0adb6b0108b_32 e f⟩
example : tests check_c0adb6b0108b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十四条（节选）　特种行业经营者应当建立从业人员名簿，如实登记从业人员姓名、住址、身份证件种类和号码等信息，保存从业人员的身份证件复印件。
工作措施与目标分列核对
-/
def check_a57812cb04a6_14 : Rule :=
  ⟨"特种行业经营者应当", ["建立"], "从业人员名簿，如实登记从业人员姓名、住址、身份证件种类和号码等信息，保存从业人员的身份证件复印件"⟩
theorem rule_a57812cb04a6_14 (e : Evidence) (f : String → Fact) :
    ((review check_a57812cb04a6_14 e).1 = .recorded ↔
      check_a57812cb04a6_14.verbs ≠ [] ∧ e.scope check_a57812cb04a6_14.context = .yes ∧
      e.sameSubject check_a57812cb04a6_14.subject = .yes ∧
      ∀ v ∈ check_a57812cb04a6_14.verbs, e.measure v check_a57812cb04a6_14.subject = .yes) ∧
    review check_a57812cb04a6_14 {e with outcome := f} = ((review check_a57812cb04a6_14 e).1, f check_a57812cb04a6_14.subject) :=
  ⟨recorded_iff check_a57812cb04a6_14 e, outcome_independent check_a57812cb04a6_14 e f⟩
example : tests check_a57812cb04a6_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
