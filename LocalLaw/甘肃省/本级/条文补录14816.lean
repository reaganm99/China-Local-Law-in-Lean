import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十条（节选）　鼓励发展专利服务业，支持专利代理、法律、信息、咨询、运营等服务向专业化和高水平发展，拓展专利投融资、保险、资产评估等增值服务，促进专利服务业新业态新模式发展。
工作措施与目标分列核对
-/
def check_a8fc664d59d5_20 : Rule :=
  ⟨"", ["鼓励"], "发展专利服务业，支持专利代理、法律、信息、咨询、运营等服务向专业化和高水平发展，拓展专利投融资、保险、资产评估等增值服务，促进专利服务业新业态新模式发展"⟩
theorem rule_a8fc664d59d5_20 (e : Evidence) (f : String → Fact) :
    ((review check_a8fc664d59d5_20 e).1 = .recorded ↔
      check_a8fc664d59d5_20.verbs ≠ [] ∧ e.scope check_a8fc664d59d5_20.context = .yes ∧
      e.sameSubject check_a8fc664d59d5_20.subject = .yes ∧
      ∀ v ∈ check_a8fc664d59d5_20.verbs, e.measure v check_a8fc664d59d5_20.subject = .yes) ∧
    review check_a8fc664d59d5_20 {e with outcome := f} = ((review check_a8fc664d59d5_20 e).1, f check_a8fc664d59d5_20.subject) :=
  ⟨recorded_iff check_a8fc664d59d5_20 e, outcome_independent check_a8fc664d59d5_20 e f⟩
example : tests check_a8fc664d59d5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三十二条（节选）　鼓励和支持有条件的乡村，依托特色文化、特色产业建设村史馆、农耕文化资料馆，编纂乡（镇）志、村志，对传统农耕文化进行真实、全面和系统的反映，增进村民文化自信。
两项措施逐项核对
-/
def check_27fb002d2d23_32 : Rule :=
  ⟨"", ["鼓励", "支持"], "有条件的乡村，依托特色文化、特色产业建设村史馆、农耕文化资料馆，编纂乡（镇）志、村志，对传统农耕文化进行真实、全面和系统的反映，增进村民文化自信"⟩
theorem rule_27fb002d2d23_32 (e : Evidence) (f : String → Fact) :
    ((review check_27fb002d2d23_32 e).1 = .recorded ↔
      check_27fb002d2d23_32.verbs ≠ [] ∧ e.scope check_27fb002d2d23_32.context = .yes ∧
      e.sameSubject check_27fb002d2d23_32.subject = .yes ∧
      ∀ v ∈ check_27fb002d2d23_32.verbs, e.measure v check_27fb002d2d23_32.subject = .yes) ∧
    review check_27fb002d2d23_32 {e with outcome := f} = ((review check_27fb002d2d23_32 e).1, f check_27fb002d2d23_32.subject) :=
  ⟨recorded_iff check_27fb002d2d23_32 e, outcome_independent check_27fb002d2d23_32 e f⟩
example : tests check_27fb002d2d23_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第三十四条（节选）　鼓励研究开发机构、高等学校采取转让、许可或者作价投资等方式，向中小企业转移具有自主知识产权的科技成果。
工作措施与目标分列核对
-/
def check_8feb23118829_34 : Rule :=
  ⟨"", ["鼓励"], "研究开发机构、高等学校采取转让、许可或者作价投资等方式，向中小企业转移具有自主知识产权的科技成果"⟩
theorem rule_8feb23118829_34 (e : Evidence) (f : String → Fact) :
    ((review check_8feb23118829_34 e).1 = .recorded ↔
      check_8feb23118829_34.verbs ≠ [] ∧ e.scope check_8feb23118829_34.context = .yes ∧
      e.sameSubject check_8feb23118829_34.subject = .yes ∧
      ∀ v ∈ check_8feb23118829_34.verbs, e.measure v check_8feb23118829_34.subject = .yes) ∧
    review check_8feb23118829_34 {e with outcome := f} = ((review check_8feb23118829_34 e).1, f check_8feb23118829_34.subject) :=
  ⟨recorded_iff check_8feb23118829_34 e, outcome_independent check_8feb23118829_34 e f⟩
example : tests check_8feb23118829_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第四十条（节选）　县级以上人民政府支持中小企业通过招商引资、扩大出口、境外投资等形式开拓国际市场，开展加工贸易、服务贸易、劳务合作等领域的对外经济技术合作与交流。
工作措施与目标分列核对
-/
def check_8feb23118829_40 : Rule :=
  ⟨"县级以上人民政府", ["支持"], "中小企业通过招商引资、扩大出口、境外投资等形式开拓国际市场，开展加工贸易、服务贸易、劳务合作等领域的对外经济技术合作与交流"⟩
theorem rule_8feb23118829_40 (e : Evidence) (f : String → Fact) :
    ((review check_8feb23118829_40 e).1 = .recorded ↔
      check_8feb23118829_40.verbs ≠ [] ∧ e.scope check_8feb23118829_40.context = .yes ∧
      e.sameSubject check_8feb23118829_40.subject = .yes ∧
      ∀ v ∈ check_8feb23118829_40.verbs, e.measure v check_8feb23118829_40.subject = .yes) ∧
    review check_8feb23118829_40 {e with outcome := f} = ((review check_8feb23118829_40 e).1, f check_8feb23118829_40.subject) :=
  ⟨recorded_iff check_8feb23118829_40 e, outcome_independent check_8feb23118829_40 e f⟩
example : tests check_8feb23118829_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第四十八条（节选）　鼓励中小企业服务机构、行业协会等组织中小企业参加国内外展览展销活动。
工作措施与目标分列核对
-/
def check_8feb23118829_48 : Rule :=
  ⟨"", ["鼓励"], "中小企业服务机构、行业协会等组织中小企业参加国内外展览展销活动"⟩
theorem rule_8feb23118829_48 (e : Evidence) (f : String → Fact) :
    ((review check_8feb23118829_48 e).1 = .recorded ↔
      check_8feb23118829_48.verbs ≠ [] ∧ e.scope check_8feb23118829_48.context = .yes ∧
      e.sameSubject check_8feb23118829_48.subject = .yes ∧
      ∀ v ∈ check_8feb23118829_48.verbs, e.measure v check_8feb23118829_48.subject = .yes) ∧
    review check_8feb23118829_48 {e with outcome := f} = ((review check_8feb23118829_48 e).1, f check_8feb23118829_48.subject) :=
  ⟨recorded_iff check_8feb23118829_48 e, outcome_independent check_8feb23118829_48 e f⟩
example : tests check_8feb23118829_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十一条（节选）　鼓励公共文化跨区域交流与合作，加强公共文化服务资源联通、共享，打造区域公共文化品牌，促进公共文化服务一体化发展。
工作措施与目标分列核对
-/
def check_099eb5788a1e_11 : Rule :=
  ⟨"", ["鼓励"], "公共文化跨区域交流与合作，加强公共文化服务资源联通、共享，打造区域公共文化品牌，促进公共文化服务一体化发展"⟩
theorem rule_099eb5788a1e_11 (e : Evidence) (f : String → Fact) :
    ((review check_099eb5788a1e_11 e).1 = .recorded ↔
      check_099eb5788a1e_11.verbs ≠ [] ∧ e.scope check_099eb5788a1e_11.context = .yes ∧
      e.sameSubject check_099eb5788a1e_11.subject = .yes ∧
      ∀ v ∈ check_099eb5788a1e_11.verbs, e.measure v check_099eb5788a1e_11.subject = .yes) ∧
    review check_099eb5788a1e_11 {e with outcome := f} = ((review check_099eb5788a1e_11 e).1, f check_099eb5788a1e_11.subject) :=
  ⟨recorded_iff check_099eb5788a1e_11 e, outcome_independent check_099eb5788a1e_11 e f⟩
example : tests check_099eb5788a1e_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第五十五条（节选）　鼓励社会资本参与发展养老服务产业，扶持企业开发、生产、经营安全有效的老年产品，促进老年消费市场健康发展。
工作措施与目标分列核对
-/
def check_cc23b9ca1c1b_55 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与发展养老服务产业，扶持企业开发、生产、经营安全有效的老年产品，促进老年消费市场健康发展"⟩
theorem rule_cc23b9ca1c1b_55 (e : Evidence) (f : String → Fact) :
    ((review check_cc23b9ca1c1b_55 e).1 = .recorded ↔
      check_cc23b9ca1c1b_55.verbs ≠ [] ∧ e.scope check_cc23b9ca1c1b_55.context = .yes ∧
      e.sameSubject check_cc23b9ca1c1b_55.subject = .yes ∧
      ∀ v ∈ check_cc23b9ca1c1b_55.verbs, e.measure v check_cc23b9ca1c1b_55.subject = .yes) ∧
    review check_cc23b9ca1c1b_55 {e with outcome := f} = ((review check_cc23b9ca1c1b_55 e).1, f check_cc23b9ca1c1b_55.subject) :=
  ⟨recorded_iff check_cc23b9ca1c1b_55 e, outcome_independent check_cc23b9ca1c1b_55 e f⟩
example : tests check_cc23b9ca1c1b_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十二条（节选）　鼓励取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准。
工作措施与目标分列核对
-/
def check_b3cc62ac21d0_22 : Rule :=
  ⟨"", ["鼓励"], "取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准"⟩
theorem rule_b3cc62ac21d0_22 (e : Evidence) (f : String → Fact) :
    ((review check_b3cc62ac21d0_22 e).1 = .recorded ↔
      check_b3cc62ac21d0_22.verbs ≠ [] ∧ e.scope check_b3cc62ac21d0_22.context = .yes ∧
      e.sameSubject check_b3cc62ac21d0_22.subject = .yes ∧
      ∀ v ∈ check_b3cc62ac21d0_22.verbs, e.measure v check_b3cc62ac21d0_22.subject = .yes) ∧
    review check_b3cc62ac21d0_22 {e with outcome := f} = ((review check_b3cc62ac21d0_22 e).1, f check_b3cc62ac21d0_22.subject) :=
  ⟨recorded_iff check_b3cc62ac21d0_22 e, outcome_independent check_b3cc62ac21d0_22 e f⟩
example : tests check_b3cc62ac21d0_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第八条（节选）　鼓励道路运输企业实行规模化、集约化经营。
工作措施与目标分列核对
-/
def check_1e792596ecdc_8 : Rule :=
  ⟨"", ["鼓励"], "道路运输企业实行规模化、集约化经营"⟩
theorem rule_1e792596ecdc_8 (e : Evidence) (f : String → Fact) :
    ((review check_1e792596ecdc_8 e).1 = .recorded ↔
      check_1e792596ecdc_8.verbs ≠ [] ∧ e.scope check_1e792596ecdc_8.context = .yes ∧
      e.sameSubject check_1e792596ecdc_8.subject = .yes ∧
      ∀ v ∈ check_1e792596ecdc_8.verbs, e.measure v check_1e792596ecdc_8.subject = .yes) ∧
    review check_1e792596ecdc_8 {e with outcome := f} = ((review check_1e792596ecdc_8 e).1, f check_1e792596ecdc_8.subject) :=
  ⟨recorded_iff check_1e792596ecdc_8 e, outcome_independent check_1e792596ecdc_8 e f⟩
example : tests check_1e792596ecdc_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三十八条（节选）　鼓励非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动，创新合作模式，联合打造特色文化交流品牌。
工作措施与目标分列核对
-/
def check_3ff8b573fae6_38 : Rule :=
  ⟨"", ["鼓励"], "非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动，创新合作模式，联合打造特色文化交流品牌"⟩
theorem rule_3ff8b573fae6_38 (e : Evidence) (f : String → Fact) :
    ((review check_3ff8b573fae6_38 e).1 = .recorded ↔
      check_3ff8b573fae6_38.verbs ≠ [] ∧ e.scope check_3ff8b573fae6_38.context = .yes ∧
      e.sameSubject check_3ff8b573fae6_38.subject = .yes ∧
      ∀ v ∈ check_3ff8b573fae6_38.verbs, e.measure v check_3ff8b573fae6_38.subject = .yes) ∧
    review check_3ff8b573fae6_38 {e with outcome := f} = ((review check_3ff8b573fae6_38 e).1, f check_3ff8b573fae6_38.subject) :=
  ⟨recorded_iff check_3ff8b573fae6_38 e, outcome_independent check_3ff8b573fae6_38 e f⟩
example : tests check_3ff8b573fae6_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
