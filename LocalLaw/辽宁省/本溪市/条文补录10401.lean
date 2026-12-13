import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十条（节选）　鼓励和引导小额贷款公司、融资担保公司和村镇银行等新型金融机构，为中小企业创业发展、技术改造、科技成果转化等提供金融支持。
两项措施逐项核对
-/
def check_3f46e00aabba_10 : Rule :=
  ⟨"", ["鼓励", "引导"], "小额贷款公司、融资担保公司和村镇银行等新型金融机构，为中小企业创业发展、技术改造、科技成果转化等提供金融支持"⟩
theorem rule_3f46e00aabba_10 (e : Evidence) (f : String → Fact) :
    ((review check_3f46e00aabba_10 e).1 = .recorded ↔
      check_3f46e00aabba_10.verbs ≠ [] ∧ e.scope check_3f46e00aabba_10.context = .yes ∧
      e.sameSubject check_3f46e00aabba_10.subject = .yes ∧
      ∀ v ∈ check_3f46e00aabba_10.verbs, e.measure v check_3f46e00aabba_10.subject = .yes) ∧
    review check_3f46e00aabba_10 {e with outcome := f} = ((review check_3f46e00aabba_10 e).1, f check_3f46e00aabba_10.subject) :=
  ⟨recorded_iff check_3f46e00aabba_10 e, outcome_independent check_3f46e00aabba_10 e f⟩
example : tests check_3f46e00aabba_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第四条（节选）　鼓励和扶持利用工业余热、清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备。
两项措施逐项核对
-/
def check_d01c37a854c2_4 : Rule :=
  ⟨"", ["鼓励", "扶持"], "利用工业余热、清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备"⟩
theorem rule_d01c37a854c2_4 (e : Evidence) (f : String → Fact) :
    ((review check_d01c37a854c2_4 e).1 = .recorded ↔
      check_d01c37a854c2_4.verbs ≠ [] ∧ e.scope check_d01c37a854c2_4.context = .yes ∧
      e.sameSubject check_d01c37a854c2_4.subject = .yes ∧
      ∀ v ∈ check_d01c37a854c2_4.verbs, e.measure v check_d01c37a854c2_4.subject = .yes) ∧
    review check_d01c37a854c2_4 {e with outcome := f} = ((review check_d01c37a854c2_4 e).1, f check_d01c37a854c2_4.subject) :=
  ⟨recorded_iff check_d01c37a854c2_4 e, outcome_independent check_d01c37a854c2_4 e f⟩
example : tests check_d01c37a854c2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三条（节选）　倡导劳动者树立正确的择业观念，增强就业能力和创业能力，鼓励劳动者自主创业、自谋职业。
工作措施与目标分列核对
-/
def check_95bc22e31300_3 : Rule :=
  ⟨"", ["倡导"], "劳动者树立正确的择业观念，增强就业能力和创业能力，鼓励劳动者自主创业、自谋职业"⟩
theorem rule_95bc22e31300_3 (e : Evidence) (f : String → Fact) :
    ((review check_95bc22e31300_3 e).1 = .recorded ↔
      check_95bc22e31300_3.verbs ≠ [] ∧ e.scope check_95bc22e31300_3.context = .yes ∧
      e.sameSubject check_95bc22e31300_3.subject = .yes ∧
      ∀ v ∈ check_95bc22e31300_3.verbs, e.measure v check_95bc22e31300_3.subject = .yes) ∧
    review check_95bc22e31300_3 {e with outcome := f} = ((review check_95bc22e31300_3 e).1, f check_95bc22e31300_3.subject) :=
  ⟨recorded_iff check_95bc22e31300_3 e, outcome_independent check_95bc22e31300_3 e f⟩
example : tests check_95bc22e31300_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十六条（节选）　政府鼓励社会资本投入、参与枫树的保护和开发利用，推动枫树资源与旅游文化产业融合发展，提高枫树资源的生态价值和经济效益。
工作措施与目标分列核对
-/
def check_3a9ad7149e42_16 : Rule :=
  ⟨"政府", ["鼓励"], "社会资本投入、参与枫树的保护和开发利用，推动枫树资源与旅游文化产业融合发展，提高枫树资源的生态价值和经济效益"⟩
theorem rule_3a9ad7149e42_16 (e : Evidence) (f : String → Fact) :
    ((review check_3a9ad7149e42_16 e).1 = .recorded ↔
      check_3a9ad7149e42_16.verbs ≠ [] ∧ e.scope check_3a9ad7149e42_16.context = .yes ∧
      e.sameSubject check_3a9ad7149e42_16.subject = .yes ∧
      ∀ v ∈ check_3a9ad7149e42_16.verbs, e.measure v check_3a9ad7149e42_16.subject = .yes) ∧
    review check_3a9ad7149e42_16 {e with outcome := f} = ((review check_3a9ad7149e42_16 e).1, f check_3a9ad7149e42_16.subject) :=
  ⟨recorded_iff check_3a9ad7149e42_16 e, outcome_independent check_3a9ad7149e42_16 e f⟩
example : tests check_3a9ad7149e42_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第九条（节选）　政府支持科学技术协会及其他科学技术组织开展决策论证、科学普及、学术交流、技术服务等活动，通过他们联系和团结广大科学技术人员，促进科学技术事业发展。
工作措施与目标分列核对
-/
def check_01507dc4aa16_9 : Rule :=
  ⟨"政府", ["支持"], "科学技术协会及其他科学技术组织开展决策论证、科学普及、学术交流、技术服务等活动，通过他们联系和团结广大科学技术人员，促进科学技术事业发展"⟩
theorem rule_01507dc4aa16_9 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_9 e).1 = .recorded ↔
      check_01507dc4aa16_9.verbs ≠ [] ∧ e.scope check_01507dc4aa16_9.context = .yes ∧
      e.sameSubject check_01507dc4aa16_9.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_9.verbs, e.measure v check_01507dc4aa16_9.subject = .yes) ∧
    review check_01507dc4aa16_9 {e with outcome := f} = ((review check_01507dc4aa16_9 e).1, f check_01507dc4aa16_9.subject) :=
  ⟨recorded_iff check_01507dc4aa16_9 e, outcome_independent check_01507dc4aa16_9 e f⟩
example : tests check_01507dc4aa16_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第六条（节选）　鼓励开展野生鱼类科学研究，增强全民保护野生鱼类的意识，积极倡导自然人、法人和其他社会组织参与野生鱼类保护。
工作措施与目标分列核对
-/
def check_cb6c914ff5f0_6 : Rule :=
  ⟨"", ["鼓励"], "开展野生鱼类科学研究，增强全民保护野生鱼类的意识，积极倡导自然人、法人和其他社会组织参与野生鱼类保护"⟩
theorem rule_cb6c914ff5f0_6 (e : Evidence) (f : String → Fact) :
    ((review check_cb6c914ff5f0_6 e).1 = .recorded ↔
      check_cb6c914ff5f0_6.verbs ≠ [] ∧ e.scope check_cb6c914ff5f0_6.context = .yes ∧
      e.sameSubject check_cb6c914ff5f0_6.subject = .yes ∧
      ∀ v ∈ check_cb6c914ff5f0_6.verbs, e.measure v check_cb6c914ff5f0_6.subject = .yes) ∧
    review check_cb6c914ff5f0_6 {e with outcome := f} = ((review check_cb6c914ff5f0_6 e).1, f check_cb6c914ff5f0_6.subject) :=
  ⟨recorded_iff check_cb6c914ff5f0_6 e, outcome_independent check_cb6c914ff5f0_6 e f⟩
example : tests check_cb6c914ff5f0_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
