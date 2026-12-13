import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十一条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_008ac7551bd8_31 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_008ac7551bd8_31 (e : Evidence) (f : String → Fact) :
    ((review check_008ac7551bd8_31 e).1 = .recorded ↔
      check_008ac7551bd8_31.verbs ≠ [] ∧ e.scope check_008ac7551bd8_31.context = .yes ∧
      e.sameSubject check_008ac7551bd8_31.subject = .yes ∧
      ∀ v ∈ check_008ac7551bd8_31.verbs, e.measure v check_008ac7551bd8_31.subject = .yes) ∧
    review check_008ac7551bd8_31 {e with outcome := f} = ((review check_008ac7551bd8_31 e).1, f check_008ac7551bd8_31.subject) :=
  ⟨recorded_iff check_008ac7551bd8_31 e, outcome_independent check_008ac7551bd8_31 e f⟩
example : tests check_008ac7551bd8_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十七条（节选）　鼓励社会中介与服务机构为非公有制经济组织提供创业辅导、信息咨询、市场营销、投资融资、贷款担保、产权交易、技术支持、人才引进、人员培训、对外合作、展览展销和法律咨询等服务。
工作措施与目标分列核对
-/
def check_00995239f6f3_27 : Rule :=
  ⟨"", ["鼓励"], "社会中介与服务机构为非公有制经济组织提供创业辅导、信息咨询、市场营销、投资融资、贷款担保、产权交易、技术支持、人才引进、人员培训、对外合作、展览展销和法律咨询等服务"⟩
theorem rule_00995239f6f3_27 (e : Evidence) (f : String → Fact) :
    ((review check_00995239f6f3_27 e).1 = .recorded ↔
      check_00995239f6f3_27.verbs ≠ [] ∧ e.scope check_00995239f6f3_27.context = .yes ∧
      e.sameSubject check_00995239f6f3_27.subject = .yes ∧
      ∀ v ∈ check_00995239f6f3_27.verbs, e.measure v check_00995239f6f3_27.subject = .yes) ∧
    review check_00995239f6f3_27 {e with outcome := f} = ((review check_00995239f6f3_27 e).1, f check_00995239f6f3_27.subject) :=
  ⟨recorded_iff check_00995239f6f3_27 e, outcome_independent check_00995239f6f3_27 e f⟩
example : tests check_00995239f6f3_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十八条（节选）　鼓励和扶持非公有制经济组织创造、培育和发展名牌产品，参加名牌产品和著名、驰名商标的评选。
两项措施逐项核对
-/
def check_00995239f6f3_28 : Rule :=
  ⟨"", ["鼓励", "扶持"], "非公有制经济组织创造、培育和发展名牌产品，参加名牌产品和著名、驰名商标的评选"⟩
theorem rule_00995239f6f3_28 (e : Evidence) (f : String → Fact) :
    ((review check_00995239f6f3_28 e).1 = .recorded ↔
      check_00995239f6f3_28.verbs ≠ [] ∧ e.scope check_00995239f6f3_28.context = .yes ∧
      e.sameSubject check_00995239f6f3_28.subject = .yes ∧
      ∀ v ∈ check_00995239f6f3_28.verbs, e.measure v check_00995239f6f3_28.subject = .yes) ∧
    review check_00995239f6f3_28 {e with outcome := f} = ((review check_00995239f6f3_28 e).1, f check_00995239f6f3_28.subject) :=
  ⟨recorded_iff check_00995239f6f3_28 e, outcome_independent check_00995239f6f3_28 e f⟩
example : tests check_00995239f6f3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十条（节选）　鼓励机关、企业和事业单位、住宅区等的专用停车场在满足本单位、本住宅区停车需求和安全管理需要的情况下向社会开放，实行错时停车。
工作措施与目标分列核对
-/
def check_ed070bb04c60_30 : Rule :=
  ⟨"", ["鼓励"], "机关、企业和事业单位、住宅区等的专用停车场在满足本单位、本住宅区停车需求和安全管理需要的情况下向社会开放，实行错时停车"⟩
theorem rule_ed070bb04c60_30 (e : Evidence) (f : String → Fact) :
    ((review check_ed070bb04c60_30 e).1 = .recorded ↔
      check_ed070bb04c60_30.verbs ≠ [] ∧ e.scope check_ed070bb04c60_30.context = .yes ∧
      e.sameSubject check_ed070bb04c60_30.subject = .yes ∧
      ∀ v ∈ check_ed070bb04c60_30.verbs, e.measure v check_ed070bb04c60_30.subject = .yes) ∧
    review check_ed070bb04c60_30 {e with outcome := f} = ((review check_ed070bb04c60_30 e).1, f check_ed070bb04c60_30.subject) :=
  ⟨recorded_iff check_ed070bb04c60_30 e, outcome_independent check_ed070bb04c60_30 e f⟩
example : tests check_ed070bb04c60_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十三条（节选）　鼓励收费公园节假日免费开放。
工作措施与目标分列核对
-/
def check_136b1c01fea5_23 : Rule :=
  ⟨"", ["鼓励"], "收费公园节假日免费开放"⟩
theorem rule_136b1c01fea5_23 (e : Evidence) (f : String → Fact) :
    ((review check_136b1c01fea5_23 e).1 = .recorded ↔
      check_136b1c01fea5_23.verbs ≠ [] ∧ e.scope check_136b1c01fea5_23.context = .yes ∧
      e.sameSubject check_136b1c01fea5_23.subject = .yes ∧
      ∀ v ∈ check_136b1c01fea5_23.verbs, e.measure v check_136b1c01fea5_23.subject = .yes) ∧
    review check_136b1c01fea5_23 {e with outcome := f} = ((review check_136b1c01fea5_23 e).1, f check_136b1c01fea5_23.subject) :=
  ⟨recorded_iff check_136b1c01fea5_23 e, outcome_independent check_136b1c01fea5_23 e f⟩
example : tests check_136b1c01fea5_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十二条（节选）　鼓励和支持国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、智力成果、媒介资源等形式对文明行为促进活动提供支持。
两项措施逐项核对
-/
def check_c8cd96b0ebe2_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、智力成果、媒介资源等形式对文明行为促进活动提供支持"⟩
theorem rule_c8cd96b0ebe2_12 (e : Evidence) (f : String → Fact) :
    ((review check_c8cd96b0ebe2_12 e).1 = .recorded ↔
      check_c8cd96b0ebe2_12.verbs ≠ [] ∧ e.scope check_c8cd96b0ebe2_12.context = .yes ∧
      e.sameSubject check_c8cd96b0ebe2_12.subject = .yes ∧
      ∀ v ∈ check_c8cd96b0ebe2_12.verbs, e.measure v check_c8cd96b0ebe2_12.subject = .yes) ∧
    review check_c8cd96b0ebe2_12 {e with outcome := f} = ((review check_c8cd96b0ebe2_12 e).1, f check_c8cd96b0ebe2_12.subject) :=
  ⟨recorded_iff check_c8cd96b0ebe2_12 e, outcome_independent check_c8cd96b0ebe2_12 e f⟩
example : tests check_c8cd96b0ebe2_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十三条（节选）　鼓励和扶持旅游企业上市融资，引导和鼓励金融机构对符合本市产业政策的旅游企业给予信贷支持。
两项措施逐项核对
-/
def check_1f28022bcdd8_13 : Rule :=
  ⟨"", ["鼓励", "扶持"], "旅游企业上市融资，引导和鼓励金融机构对符合本市产业政策的旅游企业给予信贷支持"⟩
theorem rule_1f28022bcdd8_13 (e : Evidence) (f : String → Fact) :
    ((review check_1f28022bcdd8_13 e).1 = .recorded ↔
      check_1f28022bcdd8_13.verbs ≠ [] ∧ e.scope check_1f28022bcdd8_13.context = .yes ∧
      e.sameSubject check_1f28022bcdd8_13.subject = .yes ∧
      ∀ v ∈ check_1f28022bcdd8_13.verbs, e.measure v check_1f28022bcdd8_13.subject = .yes) ∧
    review check_1f28022bcdd8_13 {e with outcome := f} = ((review check_1f28022bcdd8_13 e).1, f check_1f28022bcdd8_13.subject) :=
  ⟨recorded_iff check_1f28022bcdd8_13 e, outcome_independent check_1f28022bcdd8_13 e f⟩
example : tests check_1f28022bcdd8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十三条（节选）　鼓励其他重点单位、公共场所配备自动体外除颤器。
工作措施与目标分列核对
-/
def check_ce036b029e1f_13 : Rule :=
  ⟨"", ["鼓励"], "其他重点单位、公共场所配备自动体外除颤器"⟩
theorem rule_ce036b029e1f_13 (e : Evidence) (f : String → Fact) :
    ((review check_ce036b029e1f_13 e).1 = .recorded ↔
      check_ce036b029e1f_13.verbs ≠ [] ∧ e.scope check_ce036b029e1f_13.context = .yes ∧
      e.sameSubject check_ce036b029e1f_13.subject = .yes ∧
      ∀ v ∈ check_ce036b029e1f_13.verbs, e.measure v check_ce036b029e1f_13.subject = .yes) ∧
    review check_ce036b029e1f_13 {e with outcome := f} = ((review check_ce036b029e1f_13 e).1, f check_ce036b029e1f_13.subject) :=
  ⟨recorded_iff check_ce036b029e1f_13 e, outcome_independent check_ce036b029e1f_13 e f⟩
example : tests check_ce036b029e1f_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
