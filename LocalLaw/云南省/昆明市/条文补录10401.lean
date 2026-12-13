import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第九条（节选）　市、县（市、区）人民政府支持和引导经营规范的再生资源回收企业发展连锁经营，开展便民、快捷的回收服务。
两项措施逐项核对
-/
def check_95439ec4bd5f_9 : Rule :=
  ⟨"市、县（市、区）人民政府", ["支持", "引导"], "经营规范的再生资源回收企业发展连锁经营，开展便民、快捷的回收服务"⟩
theorem rule_95439ec4bd5f_9 (e : Evidence) (f : String → Fact) :
    ((review check_95439ec4bd5f_9 e).1 = .recorded ↔
      check_95439ec4bd5f_9.verbs ≠ [] ∧ e.scope check_95439ec4bd5f_9.context = .yes ∧
      e.sameSubject check_95439ec4bd5f_9.subject = .yes ∧
      ∀ v ∈ check_95439ec4bd5f_9.verbs, e.measure v check_95439ec4bd5f_9.subject = .yes) ∧
    review check_95439ec4bd5f_9 {e with outcome := f} = ((review check_95439ec4bd5f_9 e).1, f check_95439ec4bd5f_9.subject) :=
  ⟨recorded_iff check_95439ec4bd5f_9 e, outcome_independent check_95439ec4bd5f_9 e f⟩
example : tests check_95439ec4bd5f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第五条（节选）　各级工会依法维护劳动者的合法权益，对用人单位遵守本条例的情况依法进行监督。
工作措施与目标分列核对
-/
def check_3aa9a383fe68_5 : Rule :=
  ⟨"各级工会依法", ["维护"], "劳动者的合法权益，对用人单位遵守本条例的情况依法进行监督"⟩
theorem rule_3aa9a383fe68_5 (e : Evidence) (f : String → Fact) :
    ((review check_3aa9a383fe68_5 e).1 = .recorded ↔
      check_3aa9a383fe68_5.verbs ≠ [] ∧ e.scope check_3aa9a383fe68_5.context = .yes ∧
      e.sameSubject check_3aa9a383fe68_5.subject = .yes ∧
      ∀ v ∈ check_3aa9a383fe68_5.verbs, e.measure v check_3aa9a383fe68_5.subject = .yes) ∧
    review check_3aa9a383fe68_5 {e with outcome := f} = ((review check_3aa9a383fe68_5 e).1, f check_3aa9a383fe68_5.subject) :=
  ⟨recorded_iff check_3aa9a383fe68_5 e, outcome_independent check_3aa9a383fe68_5 e f⟩
example : tests check_3aa9a383fe68_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十四条（节选）　鼓励低碳、节俭的生活、工作方式，使用有利于环境与资源保护的日用品，鼓励并支持实行无纸化办公，使用清洁能源和新能源运输工具。
工作措施与目标分列核对
-/
def check_7299504fe63b_14 : Rule :=
  ⟨"", ["鼓励"], "低碳、节俭的生活、工作方式，使用有利于环境与资源保护的日用品，鼓励并支持实行无纸化办公，使用清洁能源和新能源运输工具"⟩
theorem rule_7299504fe63b_14 (e : Evidence) (f : String → Fact) :
    ((review check_7299504fe63b_14 e).1 = .recorded ↔
      check_7299504fe63b_14.verbs ≠ [] ∧ e.scope check_7299504fe63b_14.context = .yes ∧
      e.sameSubject check_7299504fe63b_14.subject = .yes ∧
      ∀ v ∈ check_7299504fe63b_14.verbs, e.measure v check_7299504fe63b_14.subject = .yes) ∧
    review check_7299504fe63b_14 {e with outcome := f} = ((review check_7299504fe63b_14 e).1, f check_7299504fe63b_14.subject) :=
  ⟨recorded_iff check_7299504fe63b_14 e, outcome_independent check_7299504fe63b_14 e f⟩
example : tests check_7299504fe63b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第八条（节选）　鼓励和支持在法治框架内积极探索具体可行的优化营商环境新经验、新做法，复制推广促进民营经济发展行之有效的改革措施。
两项措施逐项核对
-/
def check_f4e1f81339bd_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "在法治框架内积极探索具体可行的优化营商环境新经验、新做法，复制推广促进民营经济发展行之有效的改革措施"⟩
theorem rule_f4e1f81339bd_8 (e : Evidence) (f : String → Fact) :
    ((review check_f4e1f81339bd_8 e).1 = .recorded ↔
      check_f4e1f81339bd_8.verbs ≠ [] ∧ e.scope check_f4e1f81339bd_8.context = .yes ∧
      e.sameSubject check_f4e1f81339bd_8.subject = .yes ∧
      ∀ v ∈ check_f4e1f81339bd_8.verbs, e.measure v check_f4e1f81339bd_8.subject = .yes) ∧
    review check_f4e1f81339bd_8 {e with outcome := f} = ((review check_f4e1f81339bd_8 e).1, f check_f4e1f81339bd_8.subject) :=
  ⟨recorded_iff check_f4e1f81339bd_8 e, outcome_independent check_f4e1f81339bd_8 e f⟩
example : tests check_f4e1f81339bd_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十三条（节选）　本市实行生活垃圾分类投放管理责任人（以下简称管理责任人）制度。
工作措施与目标分列核对
-/
def check_8e05d4791ce3_23 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下简称管理责任人）制度"⟩
theorem rule_8e05d4791ce3_23 (e : Evidence) (f : String → Fact) :
    ((review check_8e05d4791ce3_23 e).1 = .recorded ↔
      check_8e05d4791ce3_23.verbs ≠ [] ∧ e.scope check_8e05d4791ce3_23.context = .yes ∧
      e.sameSubject check_8e05d4791ce3_23.subject = .yes ∧
      ∀ v ∈ check_8e05d4791ce3_23.verbs, e.measure v check_8e05d4791ce3_23.subject = .yes) ∧
    review check_8e05d4791ce3_23 {e with outcome := f} = ((review check_8e05d4791ce3_23 e).1, f check_8e05d4791ce3_23.subject) :=
  ⟨recorded_iff check_8e05d4791ce3_23 e, outcome_independent check_8e05d4791ce3_23 e f⟩
example : tests check_8e05d4791ce3_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十二条（节选）　鼓励社会力量依法依规设立科学技术奖项，对科学技术进步与创新给予奖励。
工作措施与目标分列核对
-/
def check_9a320f1e1525_12 : Rule :=
  ⟨"", ["鼓励"], "社会力量依法依规设立科学技术奖项，对科学技术进步与创新给予奖励"⟩
theorem rule_9a320f1e1525_12 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_12 e).1 = .recorded ↔
      check_9a320f1e1525_12.verbs ≠ [] ∧ e.scope check_9a320f1e1525_12.context = .yes ∧
      e.sameSubject check_9a320f1e1525_12.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_12.verbs, e.measure v check_9a320f1e1525_12.subject = .yes) ∧
    review check_9a320f1e1525_12 {e with outcome := f} = ((review check_9a320f1e1525_12 e).1, f check_9a320f1e1525_12.subject) :=
  ⟨recorded_iff check_9a320f1e1525_12 e, outcome_independent check_9a320f1e1525_12 e f⟩
example : tests check_9a320f1e1525_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十三条（节选）　鼓励企业增加研究开发和技术创新的投入，研究开发具有自主知识产权的新技术、新工艺、新产品，支持企业对引进技术进行消化、吸收和再创新。
工作措施与目标分列核对
-/
def check_9a320f1e1525_23 : Rule :=
  ⟨"", ["鼓励"], "企业增加研究开发和技术创新的投入，研究开发具有自主知识产权的新技术、新工艺、新产品，支持企业对引进技术进行消化、吸收和再创新"⟩
theorem rule_9a320f1e1525_23 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_23 e).1 = .recorded ↔
      check_9a320f1e1525_23.verbs ≠ [] ∧ e.scope check_9a320f1e1525_23.context = .yes ∧
      e.sameSubject check_9a320f1e1525_23.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_23.verbs, e.measure v check_9a320f1e1525_23.subject = .yes) ∧
    review check_9a320f1e1525_23 {e with outcome := f} = ((review check_9a320f1e1525_23 e).1, f check_9a320f1e1525_23.subject) :=
  ⟨recorded_iff check_9a320f1e1525_23 e, outcome_independent check_9a320f1e1525_23 e f⟩
example : tests check_9a320f1e1525_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十六条（节选）　鼓励设立新型研究开发机构，对高水平新型研究开发机构在建设运营、技术研发、人才培引、成果转化等方面予以支持。
工作措施与目标分列核对
-/
def check_9a320f1e1525_26 : Rule :=
  ⟨"", ["鼓励"], "设立新型研究开发机构，对高水平新型研究开发机构在建设运营、技术研发、人才培引、成果转化等方面予以支持"⟩
theorem rule_9a320f1e1525_26 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_26 e).1 = .recorded ↔
      check_9a320f1e1525_26.verbs ≠ [] ∧ e.scope check_9a320f1e1525_26.context = .yes ∧
      e.sameSubject check_9a320f1e1525_26.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_26.verbs, e.measure v check_9a320f1e1525_26.subject = .yes) ∧
    review check_9a320f1e1525_26 {e with outcome := f} = ((review check_9a320f1e1525_26 e).1, f check_9a320f1e1525_26.subject) :=
  ⟨recorded_iff check_9a320f1e1525_26 e, outcome_independent check_9a320f1e1525_26 e f⟩
example : tests check_9a320f1e1525_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第四条（节选）　市、县（市、区）人民政府实施节约与开发并举、把节约放在首位的能源发展战略，实行节能降耗的产业政策，调整优化产业、产品和能源消费结构，淘汰落后的生产工艺、设施和设备，降低单位产值能耗、单位产品能耗。
工作措施与目标分列核对
-/
def check_961704906fb9_4 : Rule :=
  ⟨"市、县（市、区）人民政府", ["实施"], "节约与开发并举、把节约放在首位的能源发展战略，实行节能降耗的产业政策，调整优化产业、产品和能源消费结构，淘汰落后的生产工艺、设施和设备，降低单位产值能耗、单位产品能耗"⟩
theorem rule_961704906fb9_4 (e : Evidence) (f : String → Fact) :
    ((review check_961704906fb9_4 e).1 = .recorded ↔
      check_961704906fb9_4.verbs ≠ [] ∧ e.scope check_961704906fb9_4.context = .yes ∧
      e.sameSubject check_961704906fb9_4.subject = .yes ∧
      ∀ v ∈ check_961704906fb9_4.verbs, e.measure v check_961704906fb9_4.subject = .yes) ∧
    review check_961704906fb9_4 {e with outcome := f} = ((review check_961704906fb9_4 e).1, f check_961704906fb9_4.subject) :=
  ⟨recorded_iff check_961704906fb9_4 e, outcome_independent check_961704906fb9_4 e f⟩
example : tests check_961704906fb9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十条（节选）　管委会依法维护投资者和劳动者的合法权益。
工作措施与目标分列核对
-/
def check_757eb7f43d28_10 : Rule :=
  ⟨"管委会依法", ["维护"], "投资者和劳动者的合法权益"⟩
theorem rule_757eb7f43d28_10 (e : Evidence) (f : String → Fact) :
    ((review check_757eb7f43d28_10 e).1 = .recorded ↔
      check_757eb7f43d28_10.verbs ≠ [] ∧ e.scope check_757eb7f43d28_10.context = .yes ∧
      e.sameSubject check_757eb7f43d28_10.subject = .yes ∧
      ∀ v ∈ check_757eb7f43d28_10.verbs, e.measure v check_757eb7f43d28_10.subject = .yes) ∧
    review check_757eb7f43d28_10 {e with outcome := f} = ((review check_757eb7f43d28_10 e).1, f check_757eb7f43d28_10.subject) :=
  ⟨recorded_iff check_757eb7f43d28_10 e, outcome_independent check_757eb7f43d28_10 e f⟩
example : tests check_757eb7f43d28_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十四条（节选）　鼓励国内外组织和个人参与经开区的投资促进工作，对成功引进项目的组织和个人给予奖励。
工作措施与目标分列核对
-/
def check_757eb7f43d28_24 : Rule :=
  ⟨"", ["鼓励"], "国内外组织和个人参与经开区的投资促进工作，对成功引进项目的组织和个人给予奖励"⟩
theorem rule_757eb7f43d28_24 (e : Evidence) (f : String → Fact) :
    ((review check_757eb7f43d28_24 e).1 = .recorded ↔
      check_757eb7f43d28_24.verbs ≠ [] ∧ e.scope check_757eb7f43d28_24.context = .yes ∧
      e.sameSubject check_757eb7f43d28_24.subject = .yes ∧
      ∀ v ∈ check_757eb7f43d28_24.verbs, e.measure v check_757eb7f43d28_24.subject = .yes) ∧
    review check_757eb7f43d28_24 {e with outcome := f} = ((review check_757eb7f43d28_24 e).1, f check_757eb7f43d28_24.subject) :=
  ⟨recorded_iff check_757eb7f43d28_24 e, outcome_independent check_757eb7f43d28_24 e f⟩
example : tests check_757eb7f43d28_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十六条（节选）　引导高新区内产业技术联盟建设，支持产业技术联盟开展行业关键技术的研发、推广及应用，组织申报国家和地方人民政府重大科技项目、各类科技计划项目和重大高新技术产业化项目，承担科技基础设施建设。
工作措施与目标分列核对
-/
def check_6603e1f86389_26 : Rule :=
  ⟨"", ["引导"], "高新区内产业技术联盟建设，支持产业技术联盟开展行业关键技术的研发、推广及应用，组织申报国家和地方人民政府重大科技项目、各类科技计划项目和重大高新技术产业化项目，承担科技基础设施建设"⟩
theorem rule_6603e1f86389_26 (e : Evidence) (f : String → Fact) :
    ((review check_6603e1f86389_26 e).1 = .recorded ↔
      check_6603e1f86389_26.verbs ≠ [] ∧ e.scope check_6603e1f86389_26.context = .yes ∧
      e.sameSubject check_6603e1f86389_26.subject = .yes ∧
      ∀ v ∈ check_6603e1f86389_26.verbs, e.measure v check_6603e1f86389_26.subject = .yes) ∧
    review check_6603e1f86389_26 {e with outcome := f} = ((review check_6603e1f86389_26 e).1, f check_6603e1f86389_26.subject) :=
  ⟨recorded_iff check_6603e1f86389_26 e, outcome_independent check_6603e1f86389_26 e f⟩
example : tests check_6603e1f86389_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
