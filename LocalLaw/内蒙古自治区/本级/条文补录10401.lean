import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第十四条（节选）　支持企业、高等院校、科研院所加大创新发明人才的培养，鼓励发明创造并申请专利。
工作措施与目标分列核对
-/
def check_732d5ae21aba_14 : Rule :=
  ⟨"", ["支持"], "企业、高等院校、科研院所加大创新发明人才的培养，鼓励发明创造并申请专利"⟩
theorem rule_732d5ae21aba_14 (e : Evidence) (f : String → Fact) :
    ((review check_732d5ae21aba_14 e).1 = .recorded ↔
      check_732d5ae21aba_14.verbs ≠ [] ∧ e.scope check_732d5ae21aba_14.context = .yes ∧
      e.sameSubject check_732d5ae21aba_14.subject = .yes ∧
      ∀ v ∈ check_732d5ae21aba_14.verbs, e.measure v check_732d5ae21aba_14.subject = .yes) ∧
    review check_732d5ae21aba_14 {e with outcome := f} = ((review check_732d5ae21aba_14 e).1, f check_732d5ae21aba_14.subject) :=
  ⟨recorded_iff check_732d5ae21aba_14 e, outcome_independent check_732d5ae21aba_14 e f⟩
example : tests check_732d5ae21aba_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十七条（节选）　鼓励银行业金融机构推进普惠金融发展，单列小型微型企业信贷计划，建立适合小型微型企业特点的授信制度和信贷流程，加大对小型微型企业的信贷支持力度。
工作措施与目标分列核对
-/
def check_f5d37619ae8b_17 : Rule :=
  ⟨"", ["鼓励"], "银行业金融机构推进普惠金融发展，单列小型微型企业信贷计划，建立适合小型微型企业特点的授信制度和信贷流程，加大对小型微型企业的信贷支持力度"⟩
theorem rule_f5d37619ae8b_17 (e : Evidence) (f : String → Fact) :
    ((review check_f5d37619ae8b_17 e).1 = .recorded ↔
      check_f5d37619ae8b_17.verbs ≠ [] ∧ e.scope check_f5d37619ae8b_17.context = .yes ∧
      e.sameSubject check_f5d37619ae8b_17.subject = .yes ∧
      ∀ v ∈ check_f5d37619ae8b_17.verbs, e.measure v check_f5d37619ae8b_17.subject = .yes) ∧
    review check_f5d37619ae8b_17 {e with outcome := f} = ((review check_f5d37619ae8b_17 e).1, f check_f5d37619ae8b_17.subject) :=
  ⟨recorded_iff check_f5d37619ae8b_17 e, outcome_independent check_f5d37619ae8b_17 e f⟩
example : tests check_f5d37619ae8b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二十六条（节选）　鼓励大型企业向中小企业开放共享仪器、试验设施等创新资源，开展技术研发与合作，帮助中小企业开发新产品、新技术、新工艺，培养专业人才。
工作措施与目标分列核对
-/
def check_f5d37619ae8b_26 : Rule :=
  ⟨"", ["鼓励"], "大型企业向中小企业开放共享仪器、试验设施等创新资源，开展技术研发与合作，帮助中小企业开发新产品、新技术、新工艺，培养专业人才"⟩
theorem rule_f5d37619ae8b_26 (e : Evidence) (f : String → Fact) :
    ((review check_f5d37619ae8b_26 e).1 = .recorded ↔
      check_f5d37619ae8b_26.verbs ≠ [] ∧ e.scope check_f5d37619ae8b_26.context = .yes ∧
      e.sameSubject check_f5d37619ae8b_26.subject = .yes ∧
      ∀ v ∈ check_f5d37619ae8b_26.verbs, e.measure v check_f5d37619ae8b_26.subject = .yes) ∧
    review check_f5d37619ae8b_26 {e with outcome := f} = ((review check_f5d37619ae8b_26 e).1, f check_f5d37619ae8b_26.subject) :=
  ⟨recorded_iff check_f5d37619ae8b_26 e, outcome_independent check_f5d37619ae8b_26 e f⟩
example : tests check_f5d37619ae8b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第三十六条（节选）　旗县级以上人民政府及其有关部门鼓励中小企业运用互联网等现代信息技术开展电子商务活动，开拓国内外市场，拓宽销售渠道，降低交易成本。
工作措施与目标分列核对
-/
def check_f5d37619ae8b_36 : Rule :=
  ⟨"旗县级以上人民政府及其有关部门", ["鼓励"], "中小企业运用互联网等现代信息技术开展电子商务活动，开拓国内外市场，拓宽销售渠道，降低交易成本"⟩
theorem rule_f5d37619ae8b_36 (e : Evidence) (f : String → Fact) :
    ((review check_f5d37619ae8b_36 e).1 = .recorded ↔
      check_f5d37619ae8b_36.verbs ≠ [] ∧ e.scope check_f5d37619ae8b_36.context = .yes ∧
      e.sameSubject check_f5d37619ae8b_36.subject = .yes ∧
      ∀ v ∈ check_f5d37619ae8b_36.verbs, e.measure v check_f5d37619ae8b_36.subject = .yes) ∧
    review check_f5d37619ae8b_36 {e with outcome := f} = ((review check_f5d37619ae8b_36 e).1, f check_f5d37619ae8b_36.subject) :=
  ⟨recorded_iff check_f5d37619ae8b_36 e, outcome_independent check_f5d37619ae8b_36 e f⟩
example : tests check_f5d37619ae8b_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二条（节选）　自治区人民代表大会及其常务委员会制定地方性法规，适用本条例。
工作措施与目标分列核对
-/
def check_da16ed88b4cb_2 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会", ["制定"], "地方性法规，适用本条例"⟩
theorem rule_da16ed88b4cb_2 (e : Evidence) (f : String → Fact) :
    ((review check_da16ed88b4cb_2 e).1 = .recorded ↔
      check_da16ed88b4cb_2.verbs ≠ [] ∧ e.scope check_da16ed88b4cb_2.context = .yes ∧
      e.sameSubject check_da16ed88b4cb_2.subject = .yes ∧
      ∀ v ∈ check_da16ed88b4cb_2.verbs, e.measure v check_da16ed88b4cb_2.subject = .yes) ∧
    review check_da16ed88b4cb_2 {e with outcome := f} = ((review check_da16ed88b4cb_2 e).1, f check_da16ed88b4cb_2.subject) :=
  ⟨recorded_iff check_da16ed88b4cb_2 e, outcome_independent check_da16ed88b4cb_2 e f⟩
example : tests check_da16ed88b4cb_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十四条（节选）　自治区人民代表大会专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_da16ed88b4cb_84 : Rule :=
  ⟨"自治区人民代表大会专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_da16ed88b4cb_84 (e : Evidence) (f : String → Fact) :
    ((review check_da16ed88b4cb_84 e).1 = .recorded ↔
      check_da16ed88b4cb_84.verbs ≠ [] ∧ e.scope check_da16ed88b4cb_84.context = .yes ∧
      e.sameSubject check_da16ed88b4cb_84.subject = .yes ∧
      ∀ v ∈ check_da16ed88b4cb_84.verbs, e.measure v check_da16ed88b4cb_84.subject = .yes) ∧
    review check_da16ed88b4cb_84 {e with outcome := f} = ((review check_da16ed88b4cb_84 e).1, f check_da16ed88b4cb_84.subject) :=
  ⟨recorded_iff check_da16ed88b4cb_84 e, outcome_independent check_da16ed88b4cb_84 e f⟩
example : tests check_da16ed88b4cb_84 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四条（节选）　常务委员会实行民主集中制的原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_3f6593e7d9cb_4 : Rule :=
  ⟨"常务委员会", ["实行"], "民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_3f6593e7d9cb_4 (e : Evidence) (f : String → Fact) :
    ((review check_3f6593e7d9cb_4 e).1 = .recorded ↔
      check_3f6593e7d9cb_4.verbs ≠ [] ∧ e.scope check_3f6593e7d9cb_4.context = .yes ∧
      e.sameSubject check_3f6593e7d9cb_4.subject = .yes ∧
      ∀ v ∈ check_3f6593e7d9cb_4.verbs, e.measure v check_3f6593e7d9cb_4.subject = .yes) ∧
    review check_3f6593e7d9cb_4 {e with outcome := f} = ((review check_3f6593e7d9cb_4 e).1, f check_3f6593e7d9cb_4.subject) :=
  ⟨recorded_iff check_3f6593e7d9cb_4 e, outcome_independent check_3f6593e7d9cb_4 e f⟩
example : tests check_3f6593e7d9cb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第六条（节选）　盟工作委员会实行民主集中制原则，集体行使职权。
工作措施与目标分列核对
-/
def check_74bbc57e69f8_6 : Rule :=
  ⟨"盟工作委员会", ["实行"], "民主集中制原则，集体行使职权"⟩
theorem rule_74bbc57e69f8_6 (e : Evidence) (f : String → Fact) :
    ((review check_74bbc57e69f8_6 e).1 = .recorded ↔
      check_74bbc57e69f8_6.verbs ≠ [] ∧ e.scope check_74bbc57e69f8_6.context = .yes ∧
      e.sameSubject check_74bbc57e69f8_6.subject = .yes ∧
      ∀ v ∈ check_74bbc57e69f8_6.verbs, e.measure v check_74bbc57e69f8_6.subject = .yes) ∧
    review check_74bbc57e69f8_6 {e with outcome := f} = ((review check_74bbc57e69f8_6 e).1, f check_74bbc57e69f8_6.subject) :=
  ⟨recorded_iff check_74bbc57e69f8_6 e, outcome_independent check_74bbc57e69f8_6 e f⟩
example : tests check_74bbc57e69f8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四条（节选）　自治区人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_f3c0ede61e6b_4 : Rule :=
  ⟨"自治区人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_f3c0ede61e6b_4 (e : Evidence) (f : String → Fact) :
    ((review check_f3c0ede61e6b_4 e).1 = .recorded ↔
      check_f3c0ede61e6b_4.verbs ≠ [] ∧ e.scope check_f3c0ede61e6b_4.context = .yes ∧
      e.sameSubject check_f3c0ede61e6b_4.subject = .yes ∧
      ∀ v ∈ check_f3c0ede61e6b_4.verbs, e.measure v check_f3c0ede61e6b_4.subject = .yes) ∧
    review check_f3c0ede61e6b_4 {e with outcome := f} = ((review check_f3c0ede61e6b_4 e).1, f check_f3c0ede61e6b_4.subject) :=
  ⟨recorded_iff check_f3c0ede61e6b_4 e, outcome_independent check_f3c0ede61e6b_4 e f⟩
example : tests check_f3c0ede61e6b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第八条（节选）　自治区鼓励国内外组织和个人投资兴办体育产业，鼓励和支持体育经营者培育优秀体育人才和开办观赏性强、群众喜闻乐见的体育活动。
工作措施与目标分列核对
-/
def check_89fee36667d9_8 : Rule :=
  ⟨"自治区", ["鼓励"], "国内外组织和个人投资兴办体育产业，鼓励和支持体育经营者培育优秀体育人才和开办观赏性强、群众喜闻乐见的体育活动"⟩
theorem rule_89fee36667d9_8 (e : Evidence) (f : String → Fact) :
    ((review check_89fee36667d9_8 e).1 = .recorded ↔
      check_89fee36667d9_8.verbs ≠ [] ∧ e.scope check_89fee36667d9_8.context = .yes ∧
      e.sameSubject check_89fee36667d9_8.subject = .yes ∧
      ∀ v ∈ check_89fee36667d9_8.verbs, e.measure v check_89fee36667d9_8.subject = .yes) ∧
    review check_89fee36667d9_8 {e with outcome := f} = ((review check_89fee36667d9_8 e).1, f check_89fee36667d9_8.subject) :=
  ⟨recorded_iff check_89fee36667d9_8 e, outcome_independent check_89fee36667d9_8 e f⟩
example : tests check_89fee36667d9_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第六条（节选）　工会依法维护农民工按时足额获得工资的权利，对用人单位工资支付情况和保障农民工工资权益有关事项进行监督。
工作措施与目标分列核对
-/
def check_fc13c1e6f29c_6 : Rule :=
  ⟨"工会依法", ["维护"], "农民工按时足额获得工资的权利，对用人单位工资支付情况和保障农民工工资权益有关事项进行监督"⟩
theorem rule_fc13c1e6f29c_6 (e : Evidence) (f : String → Fact) :
    ((review check_fc13c1e6f29c_6 e).1 = .recorded ↔
      check_fc13c1e6f29c_6.verbs ≠ [] ∧ e.scope check_fc13c1e6f29c_6.context = .yes ∧
      e.sameSubject check_fc13c1e6f29c_6.subject = .yes ∧
      ∀ v ∈ check_fc13c1e6f29c_6.verbs, e.measure v check_fc13c1e6f29c_6.subject = .yes) ∧
    review check_fc13c1e6f29c_6 {e with outcome := f} = ((review check_fc13c1e6f29c_6 e).1, f check_fc13c1e6f29c_6.subject) :=
  ⟨recorded_iff check_fc13c1e6f29c_6 e, outcome_independent check_fc13c1e6f29c_6 e f⟩
example : tests check_fc13c1e6f29c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第十七条（节选）　自治区全面优化营商环境，深化简政放权、放管结合、优化服务改革，提高政务服务标准化、规范化、便利化水平，营造市场化、法治化、国际化营商环境，使各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护。
工作措施与目标分列核对
-/
def check_930d1af38599_17 : Rule :=
  ⟨"自治区全面", ["优化"], "营商环境，深化简政放权、放管结合、优化服务改革，提高政务服务标准化、规范化、便利化水平，营造市场化、法治化、国际化营商环境，使各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护"⟩
theorem rule_930d1af38599_17 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_17 e).1 = .recorded ↔
      check_930d1af38599_17.verbs ≠ [] ∧ e.scope check_930d1af38599_17.context = .yes ∧
      e.sameSubject check_930d1af38599_17.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_17.verbs, e.measure v check_930d1af38599_17.subject = .yes) ∧
    review check_930d1af38599_17 {e with outcome := f} = ((review check_930d1af38599_17 e).1, f check_930d1af38599_17.subject) :=
  ⟨recorded_iff check_930d1af38599_17 e, outcome_independent check_930d1af38599_17 e f⟩
example : tests check_930d1af38599_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二十三条（节选）　自治区发展全过程人民民主，扩大人民有序政治参与，保证人民依法实行民主选举、民主协商、民主决策、民主管理、民主监督，发挥人民群众建设模范自治区的积极性、主动性、创造性，巩固和发展生动活泼、安定团结的政治局面。
工作措施与目标分列核对
-/
def check_930d1af38599_23 : Rule :=
  ⟨"自治区", ["发展"], "全过程人民民主，扩大人民有序政治参与，保证人民依法实行民主选举、民主协商、民主决策、民主管理、民主监督，发挥人民群众建设模范自治区的积极性、主动性、创造性，巩固和发展生动活泼、安定团结的政治局面"⟩
theorem rule_930d1af38599_23 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_23 e).1 = .recorded ↔
      check_930d1af38599_23.verbs ≠ [] ∧ e.scope check_930d1af38599_23.context = .yes ∧
      e.sameSubject check_930d1af38599_23.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_23.verbs, e.measure v check_930d1af38599_23.subject = .yes) ∧
    review check_930d1af38599_23 {e with outcome := f} = ((review check_930d1af38599_23 e).1, f check_930d1af38599_23.subject) :=
  ⟨recorded_iff check_930d1af38599_23 e, outcome_independent check_930d1af38599_23 e f⟩
example : tests check_930d1af38599_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十七条（节选）　自治区人民政府及有关部门支持和引导金融机构为种子生产经营和收储提供信贷支持。
两项措施逐项核对
-/
def check_f5708e579131_37 : Rule :=
  ⟨"自治区人民政府及有关部门", ["支持", "引导"], "金融机构为种子生产经营和收储提供信贷支持"⟩
theorem rule_f5708e579131_37 (e : Evidence) (f : String → Fact) :
    ((review check_f5708e579131_37 e).1 = .recorded ↔
      check_f5708e579131_37.verbs ≠ [] ∧ e.scope check_f5708e579131_37.context = .yes ∧
      e.sameSubject check_f5708e579131_37.subject = .yes ∧
      ∀ v ∈ check_f5708e579131_37.verbs, e.measure v check_f5708e579131_37.subject = .yes) ∧
    review check_f5708e579131_37 {e with outcome := f} = ((review check_f5708e579131_37 e).1, f check_f5708e579131_37.subject) :=
  ⟨recorded_iff check_f5708e579131_37 e, outcome_independent check_f5708e579131_37 e f⟩
example : tests check_f5708e579131_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十八条（节选）　自治区人民政府及有关部门支持保险机构开展种子生产保险业务，通过政策性保险等措施支持种业发展。
工作措施与目标分列核对
-/
def check_f5708e579131_38 : Rule :=
  ⟨"自治区人民政府及有关部门", ["支持"], "保险机构开展种子生产保险业务，通过政策性保险等措施支持种业发展"⟩
theorem rule_f5708e579131_38 (e : Evidence) (f : String → Fact) :
    ((review check_f5708e579131_38 e).1 = .recorded ↔
      check_f5708e579131_38.verbs ≠ [] ∧ e.scope check_f5708e579131_38.context = .yes ∧
      e.sameSubject check_f5708e579131_38.subject = .yes ∧
      ∀ v ∈ check_f5708e579131_38.verbs, e.measure v check_f5708e579131_38.subject = .yes) ∧
    review check_f5708e579131_38 {e with outcome := f} = ((review check_f5708e579131_38 e).1, f check_f5708e579131_38.subject) :=
  ⟨recorded_iff check_f5708e579131_38 e, outcome_independent check_f5708e579131_38 e f⟩
example : tests check_f5708e579131_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十八条（节选）　鼓励和支持社会力量为临时庇护场所提供志愿服务。
两项措施逐项核对
-/
def check_ac0b4c0a419e_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量为临时庇护场所提供志愿服务"⟩
theorem rule_ac0b4c0a419e_28 (e : Evidence) (f : String → Fact) :
    ((review check_ac0b4c0a419e_28 e).1 = .recorded ↔
      check_ac0b4c0a419e_28.verbs ≠ [] ∧ e.scope check_ac0b4c0a419e_28.context = .yes ∧
      e.sameSubject check_ac0b4c0a419e_28.subject = .yes ∧
      ∀ v ∈ check_ac0b4c0a419e_28.verbs, e.measure v check_ac0b4c0a419e_28.subject = .yes) ∧
    review check_ac0b4c0a419e_28 {e with outcome := f} = ((review check_ac0b4c0a419e_28 e).1, f check_ac0b4c0a419e_28.subject) :=
  ⟨recorded_iff check_ac0b4c0a419e_28 e, outcome_independent check_ac0b4c0a419e_28 e f⟩
example : tests check_ac0b4c0a419e_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_db7642a8880c_2 : Rule :=
  ⟨"自治区各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_db7642a8880c_2 (e : Evidence) (f : String → Fact) :
    ((review check_db7642a8880c_2 e).1 = .recorded ↔
      check_db7642a8880c_2.verbs ≠ [] ∧ e.scope check_db7642a8880c_2.context = .yes ∧
      e.sameSubject check_db7642a8880c_2.subject = .yes ∧
      ∀ v ∈ check_db7642a8880c_2.verbs, e.measure v check_db7642a8880c_2.subject = .yes) ∧
    review check_db7642a8880c_2 {e with outcome := f} = ((review check_db7642a8880c_2 e).1, f check_db7642a8880c_2.subject) :=
  ⟨recorded_iff check_db7642a8880c_2 e, outcome_independent check_db7642a8880c_2 e f⟩
example : tests check_db7642a8880c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第五十四条（节选）　苏木乡镇的人民代表大会和市辖区、不设区的市、旗县人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_db7642a8880c_54 : Rule :=
  ⟨"苏木乡镇的人民代表大会和市辖区、不设区的市、旗县人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_db7642a8880c_54 (e : Evidence) (f : String → Fact) :
    ((review check_db7642a8880c_54 e).1 = .recorded ↔
      check_db7642a8880c_54.verbs ≠ [] ∧ e.scope check_db7642a8880c_54.context = .yes ∧
      e.sameSubject check_db7642a8880c_54.subject = .yes ∧
      ∀ v ∈ check_db7642a8880c_54.verbs, e.measure v check_db7642a8880c_54.subject = .yes) ∧
    review check_db7642a8880c_54 {e with outcome := f} = ((review check_db7642a8880c_54 e).1, f check_db7642a8880c_54.subject) :=
  ⟨recorded_iff check_db7642a8880c_54 e, outcome_independent check_db7642a8880c_54 e f⟩
example : tests check_db7642a8880c_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十条（节选）　鼓励支持噪声防治科学技术的研究开发、成果转化和推广应用，提高声环境保护的科学技术水平，支持噪声污染防治产业的发展。
工作措施与目标分列核对
-/
def check_66d365ca3cf3_10 : Rule :=
  ⟨"", ["鼓励"], "支持噪声防治科学技术的研究开发、成果转化和推广应用，提高声环境保护的科学技术水平，支持噪声污染防治产业的发展"⟩
theorem rule_66d365ca3cf3_10 (e : Evidence) (f : String → Fact) :
    ((review check_66d365ca3cf3_10 e).1 = .recorded ↔
      check_66d365ca3cf3_10.verbs ≠ [] ∧ e.scope check_66d365ca3cf3_10.context = .yes ∧
      e.sameSubject check_66d365ca3cf3_10.subject = .yes ∧
      ∀ v ∈ check_66d365ca3cf3_10.verbs, e.measure v check_66d365ca3cf3_10.subject = .yes) ∧
    review check_66d365ca3cf3_10 {e with outcome := f} = ((review check_66d365ca3cf3_10 e).1, f check_66d365ca3cf3_10.subject) :=
  ⟨recorded_iff check_66d365ca3cf3_10 e, outcome_independent check_66d365ca3cf3_10 e f⟩
example : tests check_66d365ca3cf3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五条（节选）　自治区发展现代能源经济，坚持煤、电、油、气、风、光等多种能源综合利用，构建安全、绿色、集约、循环、高效的清洁低碳能源供应体系，保护和改善大气环境。
工作措施与目标分列核对
-/
def check_d4b55fb3a4a9_5 : Rule :=
  ⟨"自治区", ["发展"], "现代能源经济，坚持煤、电、油、气、风、光等多种能源综合利用，构建安全、绿色、集约、循环、高效的清洁低碳能源供应体系，保护和改善大气环境"⟩
theorem rule_d4b55fb3a4a9_5 (e : Evidence) (f : String → Fact) :
    ((review check_d4b55fb3a4a9_5 e).1 = .recorded ↔
      check_d4b55fb3a4a9_5.verbs ≠ [] ∧ e.scope check_d4b55fb3a4a9_5.context = .yes ∧
      e.sameSubject check_d4b55fb3a4a9_5.subject = .yes ∧
      ∀ v ∈ check_d4b55fb3a4a9_5.verbs, e.measure v check_d4b55fb3a4a9_5.subject = .yes) ∧
    review check_d4b55fb3a4a9_5 {e with outcome := f} = ((review check_d4b55fb3a4a9_5 e).1, f check_d4b55fb3a4a9_5.subject) :=
  ⟨recorded_iff check_d4b55fb3a4a9_5 e, outcome_independent check_d4b55fb3a4a9_5 e f⟩
example : tests check_d4b55fb3a4a9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第六条（节选）　自治区依法保障公民平等参与体育活动的权利，对未成年人、妇女、老年人、残疾人等参加体育活动的权利给予特别保障。
工作措施与目标分列核对
-/
def check_35eaa63dfc74_6 : Rule :=
  ⟨"自治区依法", ["保障"], "公民平等参与体育活动的权利，对未成年人、妇女、老年人、残疾人等参加体育活动的权利给予特别保障"⟩
theorem rule_35eaa63dfc74_6 (e : Evidence) (f : String → Fact) :
    ((review check_35eaa63dfc74_6 e).1 = .recorded ↔
      check_35eaa63dfc74_6.verbs ≠ [] ∧ e.scope check_35eaa63dfc74_6.context = .yes ∧
      e.sameSubject check_35eaa63dfc74_6.subject = .yes ∧
      ∀ v ∈ check_35eaa63dfc74_6.verbs, e.measure v check_35eaa63dfc74_6.subject = .yes) ∧
    review check_35eaa63dfc74_6 {e with outcome := f} = ((review check_35eaa63dfc74_6 e).1, f check_35eaa63dfc74_6.subject) :=
  ⟨recorded_iff check_35eaa63dfc74_6 e, outcome_independent check_35eaa63dfc74_6 e f⟩
example : tests check_35eaa63dfc74_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十四条（节选）　旗县级以上的各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_527de15b9cc5_24 : Rule :=
  ⟨"旗县级以上的各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_527de15b9cc5_24 (e : Evidence) (f : String → Fact) :
    ((review check_527de15b9cc5_24 e).1 = .recorded ↔
      check_527de15b9cc5_24.verbs ≠ [] ∧ e.scope check_527de15b9cc5_24.context = .yes ∧
      e.sameSubject check_527de15b9cc5_24.subject = .yes ∧
      ∀ v ∈ check_527de15b9cc5_24.verbs, e.measure v check_527de15b9cc5_24.subject = .yes) ∧
    review check_527de15b9cc5_24 {e with outcome := f} = ((review check_527de15b9cc5_24 e).1, f check_527de15b9cc5_24.subject) :=
  ⟨recorded_iff check_527de15b9cc5_24 e, outcome_independent check_527de15b9cc5_24 e f⟩
example : tests check_527de15b9cc5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第四条（节选）　自治区全面推广普及国家通用语言文字，深入开展铸牢中华民族共同体意识教育，促进中华文化认同和文化传承，维护国家主权和国家统一，巩固和促进民族团结。
工作措施与目标分列核对
-/
def check_8b478eeaee30_4 : Rule :=
  ⟨"自治区全面", ["推广"], "普及国家通用语言文字，深入开展铸牢中华民族共同体意识教育，促进中华文化认同和文化传承，维护国家主权和国家统一，巩固和促进民族团结"⟩
theorem rule_8b478eeaee30_4 (e : Evidence) (f : String → Fact) :
    ((review check_8b478eeaee30_4 e).1 = .recorded ↔
      check_8b478eeaee30_4.verbs ≠ [] ∧ e.scope check_8b478eeaee30_4.context = .yes ∧
      e.sameSubject check_8b478eeaee30_4.subject = .yes ∧
      ∀ v ∈ check_8b478eeaee30_4.verbs, e.measure v check_8b478eeaee30_4.subject = .yes) ∧
    review check_8b478eeaee30_4 {e with outcome := f} = ((review check_8b478eeaee30_4 e).1, f check_8b478eeaee30_4.subject) :=
  ⟨recorded_iff check_8b478eeaee30_4 e, outcome_independent check_8b478eeaee30_4 e f⟩
example : tests check_8b478eeaee30_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第五条（节选）　自治区科学保护各民族语言文字，尊重和保障少数民族语言文字学习和使用。
工作措施与目标分列核对
-/
def check_8b478eeaee30_5 : Rule :=
  ⟨"自治区科学", ["保护"], "各民族语言文字，尊重和保障少数民族语言文字学习和使用"⟩
theorem rule_8b478eeaee30_5 (e : Evidence) (f : String → Fact) :
    ((review check_8b478eeaee30_5 e).1 = .recorded ↔
      check_8b478eeaee30_5.verbs ≠ [] ∧ e.scope check_8b478eeaee30_5.context = .yes ∧
      e.sameSubject check_8b478eeaee30_5.subject = .yes ∧
      ∀ v ∈ check_8b478eeaee30_5.verbs, e.measure v check_8b478eeaee30_5.subject = .yes) ∧
    review check_8b478eeaee30_5 {e with outcome := f} = ((review check_8b478eeaee30_5 e).1, f check_8b478eeaee30_5.subject) :=
  ⟨recorded_iff check_8b478eeaee30_5 e, outcome_independent check_8b478eeaee30_5 e f⟩
example : tests check_8b478eeaee30_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三条（节选）　自治区落实男女平等基本国策。
工作措施与目标分列核对
-/
def check_f4b089e6a679_3 : Rule :=
  ⟨"自治区", ["落实"], "男女平等基本国策"⟩
theorem rule_f4b089e6a679_3 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_3 e).1 = .recorded ↔
      check_f4b089e6a679_3.verbs ≠ [] ∧ e.scope check_f4b089e6a679_3.context = .yes ∧
      e.sameSubject check_f4b089e6a679_3.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_3.verbs, e.measure v check_f4b089e6a679_3.subject = .yes) ∧
    review check_f4b089e6a679_3 {e with outcome := f} = ((review check_f4b089e6a679_3 e).1, f check_f4b089e6a679_3.subject) :=
  ⟨recorded_iff check_f4b089e6a679_3 e, outcome_independent check_f4b089e6a679_3 e f⟩
example : tests check_f4b089e6a679_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十八条（节选）　自治区加强各类女性人才队伍建设，注重女性人才的培养、引进、评价激励、成长发展。
工作措施与目标分列核对
-/
def check_f4b089e6a679_18 : Rule :=
  ⟨"自治区", ["加强"], "各类女性人才队伍建设，注重女性人才的培养、引进、评价激励、成长发展"⟩
theorem rule_f4b089e6a679_18 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_18 e).1 = .recorded ↔
      check_f4b089e6a679_18.verbs ≠ [] ∧ e.scope check_f4b089e6a679_18.context = .yes ∧
      e.sameSubject check_f4b089e6a679_18.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_18.verbs, e.measure v check_f4b089e6a679_18.subject = .yes) ∧
    review check_f4b089e6a679_18 {e with outcome := f} = ((review check_f4b089e6a679_18 e).1, f check_f4b089e6a679_18.subject) :=
  ⟨recorded_iff check_f4b089e6a679_18 e, outcome_independent check_f4b089e6a679_18 e f⟩
example : tests check_f4b089e6a679_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十六条（节选）　鼓励有关部门和社会组织为家庭照顾者提供照护培训、心理疏导等社会支持。
工作措施与目标分列核对
-/
def check_f4b089e6a679_46 : Rule :=
  ⟨"", ["鼓励"], "有关部门和社会组织为家庭照顾者提供照护培训、心理疏导等社会支持"⟩
theorem rule_f4b089e6a679_46 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_46 e).1 = .recorded ↔
      check_f4b089e6a679_46.verbs ≠ [] ∧ e.scope check_f4b089e6a679_46.context = .yes ∧
      e.sameSubject check_f4b089e6a679_46.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_46.verbs, e.measure v check_f4b089e6a679_46.subject = .yes) ∧
    review check_f4b089e6a679_46 {e with outcome := f} = ((review check_f4b089e6a679_46 e).1, f check_f4b089e6a679_46.subject) :=
  ⟨recorded_iff check_f4b089e6a679_46 e, outcome_independent check_f4b089e6a679_46 e f⟩
example : tests check_f4b089e6a679_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三条（节选）　工会组织代表职工的利益，依法维护职工的合法权益。
工作措施与目标分列核对
-/
def check_f543a1a9dfc6_3 : Rule :=
  ⟨"工会", ["组织"], "代表职工的利益，依法维护职工的合法权益"⟩
theorem rule_f543a1a9dfc6_3 (e : Evidence) (f : String → Fact) :
    ((review check_f543a1a9dfc6_3 e).1 = .recorded ↔
      check_f543a1a9dfc6_3.verbs ≠ [] ∧ e.scope check_f543a1a9dfc6_3.context = .yes ∧
      e.sameSubject check_f543a1a9dfc6_3.subject = .yes ∧
      ∀ v ∈ check_f543a1a9dfc6_3.verbs, e.measure v check_f543a1a9dfc6_3.subject = .yes) ∧
    review check_f543a1a9dfc6_3 {e with outcome := f} = ((review check_f543a1a9dfc6_3 e).1, f check_f543a1a9dfc6_3.subject) :=
  ⟨recorded_iff check_f543a1a9dfc6_3 e, outcome_independent check_f543a1a9dfc6_3 e f⟩
example : tests check_f543a1a9dfc6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十四条（节选）　嘎查村民委员会实行差额选举。
工作措施与目标分列核对
-/
def check_701d4899eb57_24 : Rule :=
  ⟨"嘎查村民委员会", ["实行"], "差额选举"⟩
theorem rule_701d4899eb57_24 (e : Evidence) (f : String → Fact) :
    ((review check_701d4899eb57_24 e).1 = .recorded ↔
      check_701d4899eb57_24.verbs ≠ [] ∧ e.scope check_701d4899eb57_24.context = .yes ∧
      e.sameSubject check_701d4899eb57_24.subject = .yes ∧
      ∀ v ∈ check_701d4899eb57_24.verbs, e.measure v check_701d4899eb57_24.subject = .yes) ∧
    review check_701d4899eb57_24 {e with outcome := f} = ((review check_701d4899eb57_24 e).1, f check_701d4899eb57_24.subject) :=
  ⟨recorded_iff check_701d4899eb57_24 e, outcome_independent check_701d4899eb57_24 e f⟩
example : tests check_701d4899eb57_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十七条（节选）　自治区鼓励和引导社会力量参与造林绿化，支持家庭林场等新型林业经营主体发展，提高造林绿化的规模化、专业化水平。
两项措施逐项核对
-/
def check_b5fc6387a56f_27 : Rule :=
  ⟨"自治区", ["鼓励", "引导"], "社会力量参与造林绿化，支持家庭林场等新型林业经营主体发展，提高造林绿化的规模化、专业化水平"⟩
theorem rule_b5fc6387a56f_27 (e : Evidence) (f : String → Fact) :
    ((review check_b5fc6387a56f_27 e).1 = .recorded ↔
      check_b5fc6387a56f_27.verbs ≠ [] ∧ e.scope check_b5fc6387a56f_27.context = .yes ∧
      e.sameSubject check_b5fc6387a56f_27.subject = .yes ∧
      ∀ v ∈ check_b5fc6387a56f_27.verbs, e.measure v check_b5fc6387a56f_27.subject = .yes) ∧
    review check_b5fc6387a56f_27 {e with outcome := f} = ((review check_b5fc6387a56f_27 e).1, f check_b5fc6387a56f_27.subject) :=
  ⟨recorded_iff check_b5fc6387a56f_27 e, outcome_independent check_b5fc6387a56f_27 e f⟩
example : tests check_b5fc6387a56f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第十七条（节选）　自治区加强残疾预防和残疾人康复专业人才的培养。
工作措施与目标分列核对
-/
def check_19b0aed66228_17 : Rule :=
  ⟨"自治区", ["加强"], "残疾预防和残疾人康复专业人才的培养"⟩
theorem rule_19b0aed66228_17 (e : Evidence) (f : String → Fact) :
    ((review check_19b0aed66228_17 e).1 = .recorded ↔
      check_19b0aed66228_17.verbs ≠ [] ∧ e.scope check_19b0aed66228_17.context = .yes ∧
      e.sameSubject check_19b0aed66228_17.subject = .yes ∧
      ∀ v ∈ check_19b0aed66228_17.verbs, e.measure v check_19b0aed66228_17.subject = .yes) ∧
    review check_19b0aed66228_17 {e with outcome := f} = ((review check_19b0aed66228_17 e).1, f check_19b0aed66228_17.subject) :=
  ⟨recorded_iff check_19b0aed66228_17 e, outcome_independent check_19b0aed66228_17 e f⟩
example : tests check_19b0aed66228_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十九条（节选）　旗县级以上人民政府持续推进数字化服务无障碍，鼓励开发适合残疾人特点的涉残事项核验流程，优化线上政务服务，为残疾人获得社会服务提供便利。
工作措施与目标分列核对
-/
def check_19b0aed66228_49 : Rule :=
  ⟨"旗县级以上人民政府持续", ["推进"], "数字化服务无障碍，鼓励开发适合残疾人特点的涉残事项核验流程，优化线上政务服务，为残疾人获得社会服务提供便利"⟩
theorem rule_19b0aed66228_49 (e : Evidence) (f : String → Fact) :
    ((review check_19b0aed66228_49 e).1 = .recorded ↔
      check_19b0aed66228_49.verbs ≠ [] ∧ e.scope check_19b0aed66228_49.context = .yes ∧
      e.sameSubject check_19b0aed66228_49.subject = .yes ∧
      ∀ v ∈ check_19b0aed66228_49.verbs, e.measure v check_19b0aed66228_49.subject = .yes) ∧
    review check_19b0aed66228_49 {e with outcome := f} = ((review check_19b0aed66228_49 e).1, f check_19b0aed66228_49.subject) :=
  ⟨recorded_iff check_19b0aed66228_49 e, outcome_independent check_19b0aed66228_49 e f⟩
example : tests check_19b0aed66228_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第二十三条（节选）　自治区推行合同能源管理模式，发展节能服务产业。
工作措施与目标分列核对
-/
def check_bba3928a378a_23 : Rule :=
  ⟨"自治区", ["推行"], "合同能源管理模式，发展节能服务产业"⟩
theorem rule_bba3928a378a_23 (e : Evidence) (f : String → Fact) :
    ((review check_bba3928a378a_23 e).1 = .recorded ↔
      check_bba3928a378a_23.verbs ≠ [] ∧ e.scope check_bba3928a378a_23.context = .yes ∧
      e.sameSubject check_bba3928a378a_23.subject = .yes ∧
      ∀ v ∈ check_bba3928a378a_23.verbs, e.measure v check_bba3928a378a_23.subject = .yes) ∧
    review check_bba3928a378a_23 {e with outcome := f} = ((review check_bba3928a378a_23 e).1, f check_bba3928a378a_23.subject) :=
  ⟨recorded_iff check_bba3928a378a_23 e, outcome_independent check_bba3928a378a_23 e f⟩
example : tests check_bba3928a378a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十二条（节选）　自治区实行有利于节能和开发利用可再生能源的价格政策，逐步建立和完善能耗超限额加价制度和能源阶梯价格制度，引导用能单位和个人节能。
工作措施与目标分列核对
-/
def check_bba3928a378a_52 : Rule :=
  ⟨"自治区", ["实行"], "有利于节能和开发利用可再生能源的价格政策，逐步建立和完善能耗超限额加价制度和能源阶梯价格制度，引导用能单位和个人节能"⟩
theorem rule_bba3928a378a_52 (e : Evidence) (f : String → Fact) :
    ((review check_bba3928a378a_52 e).1 = .recorded ↔
      check_bba3928a378a_52.verbs ≠ [] ∧ e.scope check_bba3928a378a_52.context = .yes ∧
      e.sameSubject check_bba3928a378a_52.subject = .yes ∧
      ∀ v ∈ check_bba3928a378a_52.verbs, e.measure v check_bba3928a378a_52.subject = .yes) ∧
    review check_bba3928a378a_52 {e with outcome := f} = ((review check_bba3928a378a_52 e).1, f check_bba3928a378a_52.subject) :=
  ⟨recorded_iff check_bba3928a378a_52 e, outcome_independent check_bba3928a378a_52 e f⟩
example : tests check_bba3928a378a_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第八条（节选）　自治区加强产业政策与就业政策协调配合，积极创造新的就业岗位，稳定和扩大就业容量，缓解结构性就业矛盾。
工作措施与目标分列核对
-/
def check_2f69495977ac_8 : Rule :=
  ⟨"自治区", ["加强"], "产业政策与就业政策协调配合，积极创造新的就业岗位，稳定和扩大就业容量，缓解结构性就业矛盾"⟩
theorem rule_2f69495977ac_8 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_8 e).1 = .recorded ↔
      check_2f69495977ac_8.verbs ≠ [] ∧ e.scope check_2f69495977ac_8.context = .yes ∧
      e.sameSubject check_2f69495977ac_8.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_8.verbs, e.measure v check_2f69495977ac_8.subject = .yes) ∧
    review check_2f69495977ac_8 {e with outcome := f} = ((review check_2f69495977ac_8 e).1, f check_2f69495977ac_8.subject) :=
  ⟨recorded_iff check_2f69495977ac_8 e, outcome_independent check_2f69495977ac_8 e f⟩
example : tests check_2f69495977ac_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第十八条（节选）　旗县级以上人民政府组织、引导农牧业富余劳动力异地转移就业、就近就地就业和返乡创业，逐步完善进城就业农村牧区劳动者户籍迁移、子女入学、公共卫生、住房租购和社会保障等政策措施，推进跨区域劳务协作，鼓励、引导欠发达的少数民族聚居地区与发达地区开展劳务对接。
两项措施逐项核对
-/
def check_2f69495977ac_18 : Rule :=
  ⟨"旗县级以上人民政府", ["组织", "引导"], "农牧业富余劳动力异地转移就业、就近就地就业和返乡创业，逐步完善进城就业农村牧区劳动者户籍迁移、子女入学、公共卫生、住房租购和社会保障等政策措施，推进跨区域劳务协作，鼓励、引导欠发达的少数民族聚居地区与发达地区开展劳务对接"⟩
theorem rule_2f69495977ac_18 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_18 e).1 = .recorded ↔
      check_2f69495977ac_18.verbs ≠ [] ∧ e.scope check_2f69495977ac_18.context = .yes ∧
      e.sameSubject check_2f69495977ac_18.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_18.verbs, e.measure v check_2f69495977ac_18.subject = .yes) ∧
    review check_2f69495977ac_18 {e with outcome := f} = ((review check_2f69495977ac_18 e).1, f check_2f69495977ac_18.subject) :=
  ⟨recorded_iff check_2f69495977ac_18 e, outcome_independent check_2f69495977ac_18 e f⟩
example : tests check_2f69495977ac_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十四条（节选）　各级人民政府优化公平就业环境，消除就业歧视，向劳动者提供平等的就业机会。
工作措施与目标分列核对
-/
def check_2f69495977ac_24 : Rule :=
  ⟨"各级人民政府", ["优化"], "公平就业环境，消除就业歧视，向劳动者提供平等的就业机会"⟩
theorem rule_2f69495977ac_24 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_24 e).1 = .recorded ↔
      check_2f69495977ac_24.verbs ≠ [] ∧ e.scope check_2f69495977ac_24.context = .yes ∧
      e.sameSubject check_2f69495977ac_24.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_24.verbs, e.measure v check_2f69495977ac_24.subject = .yes) ∧
    review check_2f69495977ac_24 {e with outcome := f} = ((review check_2f69495977ac_24 e).1, f check_2f69495977ac_24.subject) :=
  ⟨recorded_iff check_2f69495977ac_24 e, outcome_independent check_2f69495977ac_24 e f⟩
example : tests check_2f69495977ac_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十九条（节选）　人力资源和社会保障行政部门建立完善人力资源市场信息网络以及相关设施，实现网络和数据资源的集中和共享。
工作措施与目标分列核对
-/
def check_2f69495977ac_29 : Rule :=
  ⟨"人力资源和社会保障行政部门", ["建立"], "完善人力资源市场信息网络以及相关设施，实现网络和数据资源的集中和共享"⟩
theorem rule_2f69495977ac_29 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_29 e).1 = .recorded ↔
      check_2f69495977ac_29.verbs ≠ [] ∧ e.scope check_2f69495977ac_29.context = .yes ∧
      e.sameSubject check_2f69495977ac_29.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_29.verbs, e.measure v check_2f69495977ac_29.subject = .yes) ∧
    review check_2f69495977ac_29 {e with outcome := f} = ((review check_2f69495977ac_29 e).1, f check_2f69495977ac_29.subject) :=
  ⟨recorded_iff check_2f69495977ac_29 e, outcome_independent check_2f69495977ac_29 e f⟩
example : tests check_2f69495977ac_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十四条（节选）　自治区人民政府及相关部门支持中欧班列基础设施建设，优化班列开行布局，加强与沿线省份合作，推进中欧班列扩容提质，提升本地参与度。
工作措施与目标分列核对
-/
def check_2f8fc2b24433_14 : Rule :=
  ⟨"自治区人民政府及相关部门", ["支持"], "中欧班列基础设施建设，优化班列开行布局，加强与沿线省份合作，推进中欧班列扩容提质，提升本地参与度"⟩
theorem rule_2f8fc2b24433_14 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_14 e).1 = .recorded ↔
      check_2f8fc2b24433_14.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_14.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_14.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_14.verbs, e.measure v check_2f8fc2b24433_14.subject = .yes) ∧
    review check_2f8fc2b24433_14 {e with outcome := f} = ((review check_2f8fc2b24433_14 e).1, f check_2f8fc2b24433_14.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_14 e, outcome_independent check_2f8fc2b24433_14 e f⟩
example : tests check_2f8fc2b24433_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十八条（节选）　自治区发挥黄河流域生态保护和高质量发展合作机制作用，深化同沿黄各省区交流合作，在产业互补、人员互动、重大工程项目建设、科技创新合作、优化市场环境、提升公共服务、扩大对外开放等领域加强沟通合作。
工作措施与目标分列核对
-/
def check_2f8fc2b24433_38 : Rule :=
  ⟨"自治区", ["发挥"], "黄河流域生态保护和高质量发展合作机制作用，深化同沿黄各省区交流合作，在产业互补、人员互动、重大工程项目建设、科技创新合作、优化市场环境、提升公共服务、扩大对外开放等领域加强沟通合作"⟩
theorem rule_2f8fc2b24433_38 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_38 e).1 = .recorded ↔
      check_2f8fc2b24433_38.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_38.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_38.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_38.verbs, e.measure v check_2f8fc2b24433_38.subject = .yes) ∧
    review check_2f8fc2b24433_38 {e with outcome := f} = ((review check_2f8fc2b24433_38 e).1, f check_2f8fc2b24433_38.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_38 e, outcome_independent check_2f8fc2b24433_38 e f⟩
example : tests check_2f8fc2b24433_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四十一条（节选）　自治区深化商品和要素流动型开放，稳步扩大规则、规制、管理、标准等制度型开放，营造市场化、法治化、国际化营商环境。
工作措施与目标分列核对
-/
def check_2f8fc2b24433_41 : Rule :=
  ⟨"自治区", ["深化"], "商品和要素流动型开放，稳步扩大规则、规制、管理、标准等制度型开放，营造市场化、法治化、国际化营商环境"⟩
theorem rule_2f8fc2b24433_41 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_41 e).1 = .recorded ↔
      check_2f8fc2b24433_41.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_41.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_41.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_41.verbs, e.measure v check_2f8fc2b24433_41.subject = .yes) ∧
    review check_2f8fc2b24433_41 {e with outcome := f} = ((review check_2f8fc2b24433_41 e).1, f check_2f8fc2b24433_41.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_41 e, outcome_independent check_2f8fc2b24433_41 e f⟩
example : tests check_2f8fc2b24433_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十一条（节选）　自治区积极开展国际国内标准转化，鼓励企业事业单位、社会组织、行业协会积极参与制定国际、国家、行业标准及有关政策法规。
工作措施与目标分列核对
-/
def check_2f8fc2b24433_71 : Rule :=
  ⟨"自治区积极", ["开展"], "国际国内标准转化，鼓励企业事业单位、社会组织、行业协会积极参与制定国际、国家、行业标准及有关政策法规"⟩
theorem rule_2f8fc2b24433_71 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_71 e).1 = .recorded ↔
      check_2f8fc2b24433_71.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_71.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_71.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_71.verbs, e.measure v check_2f8fc2b24433_71.subject = .yes) ∧
    review check_2f8fc2b24433_71 {e with outcome := f} = ((review check_2f8fc2b24433_71 e).1, f check_2f8fc2b24433_71.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_71 e, outcome_independent check_2f8fc2b24433_71 e f⟩
example : tests check_2f8fc2b24433_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十四条（节选）　自治区制定完善煤矸石、矿井水、煤矿井下抽采瓦斯等资源综合利用以及矿区生态治理与修复支持政策，鼓励利用采煤沉陷区、露天排土场等开展新能源以及储能项目开发建设。
工作措施与目标分列核对
-/
def check_ef5c8663406c_14 : Rule :=
  ⟨"自治区", ["制定"], "完善煤矸石、矿井水、煤矿井下抽采瓦斯等资源综合利用以及矿区生态治理与修复支持政策，鼓励利用采煤沉陷区、露天排土场等开展新能源以及储能项目开发建设"⟩
theorem rule_ef5c8663406c_14 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_14 e).1 = .recorded ↔
      check_ef5c8663406c_14.verbs ≠ [] ∧ e.scope check_ef5c8663406c_14.context = .yes ∧
      e.sameSubject check_ef5c8663406c_14.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_14.verbs, e.measure v check_ef5c8663406c_14.subject = .yes) ∧
    review check_ef5c8663406c_14 {e with outcome := f} = ((review check_ef5c8663406c_14 e).1, f check_ef5c8663406c_14.subject) :=
  ⟨recorded_iff check_ef5c8663406c_14 e, outcome_independent check_ef5c8663406c_14 e f⟩
example : tests check_ef5c8663406c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十一条（节选）　自治区采取措施加大油气资源勘查开发力度，推进油气田控递减、提高采收率、稳产上产等工程，实现油气增储上产，提升油气供给能力。
工作措施与目标分列核对
-/
def check_ef5c8663406c_21 : Rule :=
  ⟨"自治区", ["采取"], "措施加大油气资源勘查开发力度，推进油气田控递减、提高采收率、稳产上产等工程，实现油气增储上产，提升油气供给能力"⟩
theorem rule_ef5c8663406c_21 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_21 e).1 = .recorded ↔
      check_ef5c8663406c_21.verbs ≠ [] ∧ e.scope check_ef5c8663406c_21.context = .yes ∧
      e.sameSubject check_ef5c8663406c_21.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_21.verbs, e.measure v check_ef5c8663406c_21.subject = .yes) ∧
    review check_ef5c8663406c_21 {e with outcome := f} = ((review check_ef5c8663406c_21 e).1, f check_ef5c8663406c_21.subject) :=
  ⟨recorded_iff check_ef5c8663406c_21 e, outcome_independent check_ef5c8663406c_21 e f⟩
example : tests check_ef5c8663406c_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十二条（节选）　自治区采取措施加快推动页岩气、煤层气等非常规油气资源勘查与开发利用，推进煤制油气、天然气提取氦气等项目建设。
工作措施与目标分列核对
-/
def check_ef5c8663406c_22 : Rule :=
  ⟨"自治区", ["采取"], "措施加快推动页岩气、煤层气等非常规油气资源勘查与开发利用，推进煤制油气、天然气提取氦气等项目建设"⟩
theorem rule_ef5c8663406c_22 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_22 e).1 = .recorded ↔
      check_ef5c8663406c_22.verbs ≠ [] ∧ e.scope check_ef5c8663406c_22.context = .yes ∧
      e.sameSubject check_ef5c8663406c_22.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_22.verbs, e.measure v check_ef5c8663406c_22.subject = .yes) ∧
    review check_ef5c8663406c_22 {e with outcome := f} = ((review check_ef5c8663406c_22 e).1, f check_ef5c8663406c_22.subject) :=
  ⟨recorded_iff check_ef5c8663406c_22 e, outcome_independent check_ef5c8663406c_22 e f⟩
example : tests check_ef5c8663406c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十三条（节选）　自治区采取措施提升油气田清洁高效开采能力，推动炼化行业转型升级，加大减污降碳协同力度。
工作措施与目标分列核对
-/
def check_ef5c8663406c_23 : Rule :=
  ⟨"自治区", ["采取"], "措施提升油气田清洁高效开采能力，推动炼化行业转型升级，加大减污降碳协同力度"⟩
theorem rule_ef5c8663406c_23 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_23 e).1 = .recorded ↔
      check_ef5c8663406c_23.verbs ≠ [] ∧ e.scope check_ef5c8663406c_23.context = .yes ∧
      e.sameSubject check_ef5c8663406c_23.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_23.verbs, e.measure v check_ef5c8663406c_23.subject = .yes) ∧
    review check_ef5c8663406c_23 {e with outcome := f} = ((review check_ef5c8663406c_23 e).1, f check_ef5c8663406c_23.subject) :=
  ⟨recorded_iff check_ef5c8663406c_23 e, outcome_independent check_ef5c8663406c_23 e f⟩
example : tests check_ef5c8663406c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十六条（节选）　自治区采取措施完善油气管网设施，推进有关管道互联互通，推动区内天然气管道纳入全国一张网，提高管网系统的保障能力。
工作措施与目标分列核对
-/
def check_ef5c8663406c_26 : Rule :=
  ⟨"自治区", ["采取"], "措施完善油气管网设施，推进有关管道互联互通，推动区内天然气管道纳入全国一张网，提高管网系统的保障能力"⟩
theorem rule_ef5c8663406c_26 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_26 e).1 = .recorded ↔
      check_ef5c8663406c_26.verbs ≠ [] ∧ e.scope check_ef5c8663406c_26.context = .yes ∧
      e.sameSubject check_ef5c8663406c_26.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_26.verbs, e.measure v check_ef5c8663406c_26.subject = .yes) ∧
    review check_ef5c8663406c_26 {e with outcome := f} = ((review check_ef5c8663406c_26 e).1, f check_ef5c8663406c_26.subject) :=
  ⟨recorded_iff check_ef5c8663406c_26 e, outcome_independent check_ef5c8663406c_26 e f⟩
example : tests check_ef5c8663406c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十五条（节选）　自治区采取措施推动氢能产业技术、产品、应用创新，集中突破技术瓶颈，增强产业链供应链稳定性和竞争力，强化全产业链重大风险的预防和管控。
工作措施与目标分列核对
-/
def check_ef5c8663406c_35 : Rule :=
  ⟨"自治区", ["采取"], "措施推动氢能产业技术、产品、应用创新，集中突破技术瓶颈，增强产业链供应链稳定性和竞争力，强化全产业链重大风险的预防和管控"⟩
theorem rule_ef5c8663406c_35 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_35 e).1 = .recorded ↔
      check_ef5c8663406c_35.verbs ≠ [] ∧ e.scope check_ef5c8663406c_35.context = .yes ∧
      e.sameSubject check_ef5c8663406c_35.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_35.verbs, e.measure v check_ef5c8663406c_35.subject = .yes) ∧
    review check_ef5c8663406c_35 {e with outcome := f} = ((review check_ef5c8663406c_35 e).1, f check_ef5c8663406c_35.subject) :=
  ⟨recorded_iff check_ef5c8663406c_35 e, outcome_independent check_ef5c8663406c_35 e f⟩
example : tests check_ef5c8663406c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十六条（节选）　自治区采取措施推动构建清洁化、低碳化、低成本的多元制氢体系，重点发展可再生能源制氢，严格控制化石能源制氢。
工作措施与目标分列核对
-/
def check_ef5c8663406c_36 : Rule :=
  ⟨"自治区", ["采取"], "措施推动构建清洁化、低碳化、低成本的多元制氢体系，重点发展可再生能源制氢，严格控制化石能源制氢"⟩
theorem rule_ef5c8663406c_36 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_36 e).1 = .recorded ↔
      check_ef5c8663406c_36.verbs ≠ [] ∧ e.scope check_ef5c8663406c_36.context = .yes ∧
      e.sameSubject check_ef5c8663406c_36.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_36.verbs, e.measure v check_ef5c8663406c_36.subject = .yes) ∧
    review check_ef5c8663406c_36 {e with outcome := f} = ((review check_ef5c8663406c_36 e).1, f check_ef5c8663406c_36.subject) :=
  ⟨recorded_iff check_ef5c8663406c_36 e, outcome_independent check_ef5c8663406c_36 e f⟩
example : tests check_ef5c8663406c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十九条（节选）　自治区采取措施发挥战略资源优势，推动战略资源合理有序开发，统筹开发与保护，实现生态保护红线等控制线与战略资源区域充分衔接。
工作措施与目标分列核对
-/
def check_ef5c8663406c_39 : Rule :=
  ⟨"自治区", ["采取"], "措施发挥战略资源优势，推动战略资源合理有序开发，统筹开发与保护，实现生态保护红线等控制线与战略资源区域充分衔接"⟩
theorem rule_ef5c8663406c_39 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_39 e).1 = .recorded ↔
      check_ef5c8663406c_39.verbs ≠ [] ∧ e.scope check_ef5c8663406c_39.context = .yes ∧
      e.sameSubject check_ef5c8663406c_39.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_39.verbs, e.measure v check_ef5c8663406c_39.subject = .yes) ∧
    review check_ef5c8663406c_39 {e with outcome := f} = ((review check_ef5c8663406c_39 e).1, f check_ef5c8663406c_39.subject) :=
  ⟨recorded_iff check_ef5c8663406c_39 e, outcome_independent check_ef5c8663406c_39 e f⟩
example : tests check_ef5c8663406c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十条（节选）　自治区采取措施推动战略资源绿色集约利用，加快战略资源采选冶加一体化发展，形成合理采、集中选、定点冶、就近加工转化的开发建设模式，促进战略资源向总量管理、科学配置、全面节约、高值利用方向发展。
工作措施与目标分列核对
-/
def check_ef5c8663406c_40 : Rule :=
  ⟨"自治区", ["采取"], "措施推动战略资源绿色集约利用，加快战略资源采选冶加一体化发展，形成合理采、集中选、定点冶、就近加工转化的开发建设模式，促进战略资源向总量管理、科学配置、全面节约、高值利用方向发展"⟩
theorem rule_ef5c8663406c_40 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_40 e).1 = .recorded ↔
      check_ef5c8663406c_40.verbs ≠ [] ∧ e.scope check_ef5c8663406c_40.context = .yes ∧
      e.sameSubject check_ef5c8663406c_40.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_40.verbs, e.measure v check_ef5c8663406c_40.subject = .yes) ∧
    review check_ef5c8663406c_40 {e with outcome := f} = ((review check_ef5c8663406c_40 e).1, f check_ef5c8663406c_40.subject) :=
  ⟨recorded_iff check_ef5c8663406c_40 e, outcome_independent check_ef5c8663406c_40 e f⟩
example : tests check_ef5c8663406c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十一条（节选）　自治区采取措施加大战略资源勘查力度，重点勘查铁、锂、铜、金、铌、钽以及稀土、稀有金属、稀散金属等国家紧缺和新兴的战略性矿产。
工作措施与目标分列核对
-/
def check_ef5c8663406c_41 : Rule :=
  ⟨"自治区", ["采取"], "措施加大战略资源勘查力度，重点勘查铁、锂、铜、金、铌、钽以及稀土、稀有金属、稀散金属等国家紧缺和新兴的战略性矿产"⟩
theorem rule_ef5c8663406c_41 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_41 e).1 = .recorded ↔
      check_ef5c8663406c_41.verbs ≠ [] ∧ e.scope check_ef5c8663406c_41.context = .yes ∧
      e.sameSubject check_ef5c8663406c_41.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_41.verbs, e.measure v check_ef5c8663406c_41.subject = .yes) ∧
    review check_ef5c8663406c_41 {e with outcome := f} = ((review check_ef5c8663406c_41 e).1, f check_ef5c8663406c_41.subject) :=
  ⟨recorded_iff check_ef5c8663406c_41 e, outcome_independent check_ef5c8663406c_41 e f⟩
example : tests check_ef5c8663406c_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十七条（节选）　自治区采取措施加大稀土利用科技攻关力度，支持科研院所、高等院校和企业围绕稀土绿色冶炼分离与稀土新材料及应用等重点领域，开展关键核心技术攻关，推进重大科技成果转化应用，突破工艺、设备、材料等方面关键技术瓶颈。
工作措施与目标分列核对
-/
def check_ef5c8663406c_47 : Rule :=
  ⟨"自治区", ["采取"], "措施加大稀土利用科技攻关力度，支持科研院所、高等院校和企业围绕稀土绿色冶炼分离与稀土新材料及应用等重点领域，开展关键核心技术攻关，推进重大科技成果转化应用，突破工艺、设备、材料等方面关键技术瓶颈"⟩
theorem rule_ef5c8663406c_47 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_47 e).1 = .recorded ↔
      check_ef5c8663406c_47.verbs ≠ [] ∧ e.scope check_ef5c8663406c_47.context = .yes ∧
      e.sameSubject check_ef5c8663406c_47.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_47.verbs, e.measure v check_ef5c8663406c_47.subject = .yes) ∧
    review check_ef5c8663406c_47 {e with outcome := f} = ((review check_ef5c8663406c_47 e).1, f check_ef5c8663406c_47.subject) :=
  ⟨recorded_iff check_ef5c8663406c_47 e, outcome_independent check_ef5c8663406c_47 e f⟩
example : tests check_ef5c8663406c_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十八条（节选）　自治区采取措施推动延伸稀土产业链条，开展稀土材料的产业化应用，鼓励发展稀土深加工应用产业、稀土高端应用和智能化、绿色化项目，提升稀土新材料产品质量和智能制造水平，做强稀土产业链。
工作措施与目标分列核对
-/
def check_ef5c8663406c_48 : Rule :=
  ⟨"自治区", ["采取"], "措施推动延伸稀土产业链条，开展稀土材料的产业化应用，鼓励发展稀土深加工应用产业、稀土高端应用和智能化、绿色化项目，提升稀土新材料产品质量和智能制造水平，做强稀土产业链"⟩
theorem rule_ef5c8663406c_48 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_48 e).1 = .recorded ↔
      check_ef5c8663406c_48.verbs ≠ [] ∧ e.scope check_ef5c8663406c_48.context = .yes ∧
      e.sameSubject check_ef5c8663406c_48.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_48.verbs, e.measure v check_ef5c8663406c_48.subject = .yes) ∧
    review check_ef5c8663406c_48 {e with outcome := f} = ((review check_ef5c8663406c_48 e).1, f check_ef5c8663406c_48.subject) :=
  ⟨recorded_iff check_ef5c8663406c_48 e, outcome_independent check_ef5c8663406c_48 e f⟩
example : tests check_ef5c8663406c_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十九条（节选）　自治区采取措施推进稀土产业全面转型，开展稀土行业碳达峰碳中和、节能降耗减排行动，实施生产环节智能技术改造，推进稀土产业大数据平台、工业互联网、产品交易平台建设。
工作措施与目标分列核对
-/
def check_ef5c8663406c_49 : Rule :=
  ⟨"自治区", ["采取"], "措施推进稀土产业全面转型，开展稀土行业碳达峰碳中和、节能降耗减排行动，实施生产环节智能技术改造，推进稀土产业大数据平台、工业互联网、产品交易平台建设"⟩
theorem rule_ef5c8663406c_49 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_49 e).1 = .recorded ↔
      check_ef5c8663406c_49.verbs ≠ [] ∧ e.scope check_ef5c8663406c_49.context = .yes ∧
      e.sameSubject check_ef5c8663406c_49.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_49.verbs, e.measure v check_ef5c8663406c_49.subject = .yes) ∧
    review check_ef5c8663406c_49 {e with outcome := f} = ((review check_ef5c8663406c_49 e).1, f check_ef5c8663406c_49.subject) :=
  ⟨recorded_iff check_ef5c8663406c_49 e, outcome_independent check_ef5c8663406c_49 e f⟩
example : tests check_ef5c8663406c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十条（节选）　自治区采取措施发挥稀土龙头企业带动作用，提升稀土就地加工转化率，提高稀土产业产值。
工作措施与目标分列核对
-/
def check_ef5c8663406c_50 : Rule :=
  ⟨"自治区", ["采取"], "措施发挥稀土龙头企业带动作用，提升稀土就地加工转化率，提高稀土产业产值"⟩
theorem rule_ef5c8663406c_50 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_50 e).1 = .recorded ↔
      check_ef5c8663406c_50.verbs ≠ [] ∧ e.scope check_ef5c8663406c_50.context = .yes ∧
      e.sameSubject check_ef5c8663406c_50.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_50.verbs, e.measure v check_ef5c8663406c_50.subject = .yes) ∧
    review check_ef5c8663406c_50 {e with outcome := f} = ((review check_ef5c8663406c_50 e).1, f check_ef5c8663406c_50.subject) :=
  ⟨recorded_iff check_ef5c8663406c_50 e, outcome_independent check_ef5c8663406c_50 e f⟩
example : tests check_ef5c8663406c_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十四条（节选）　自治区采取措施推动构建安全可靠的能源供应保障体系，强化能源兜底保障能力，提升能源供给质量，稳定能源外送能力，保障煤电油气安全稳定供应。
工作措施与目标分列核对
-/
def check_ef5c8663406c_54 : Rule :=
  ⟨"自治区", ["采取"], "措施推动构建安全可靠的能源供应保障体系，强化能源兜底保障能力，提升能源供给质量，稳定能源外送能力，保障煤电油气安全稳定供应"⟩
theorem rule_ef5c8663406c_54 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_54 e).1 = .recorded ↔
      check_ef5c8663406c_54.verbs ≠ [] ∧ e.scope check_ef5c8663406c_54.context = .yes ∧
      e.sameSubject check_ef5c8663406c_54.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_54.verbs, e.measure v check_ef5c8663406c_54.subject = .yes) ∧
    review check_ef5c8663406c_54 {e with outcome := f} = ((review check_ef5c8663406c_54 e).1, f check_ef5c8663406c_54.subject) :=
  ⟨recorded_iff check_ef5c8663406c_54 e, outcome_independent check_ef5c8663406c_54 e f⟩
example : tests check_ef5c8663406c_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十六条（节选）　自治区统筹电力系统安全、新能源发展、民生供热保障等需要，科学安排保障电力供应安全的支撑性电源和促进新能源消纳的调节性电源项目，推动煤电由主体性电源向基础保障性和系统调节性电源转型。
工作措施与目标分列核对
-/
def check_ef5c8663406c_56 : Rule :=
  ⟨"自治区", ["统筹"], "电力系统安全、新能源发展、民生供热保障等需要，科学安排保障电力供应安全的支撑性电源和促进新能源消纳的调节性电源项目，推动煤电由主体性电源向基础保障性和系统调节性电源转型"⟩
theorem rule_ef5c8663406c_56 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_56 e).1 = .recorded ↔
      check_ef5c8663406c_56.verbs ≠ [] ∧ e.scope check_ef5c8663406c_56.context = .yes ∧
      e.sameSubject check_ef5c8663406c_56.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_56.verbs, e.measure v check_ef5c8663406c_56.subject = .yes) ∧
    review check_ef5c8663406c_56 {e with outcome := f} = ((review check_ef5c8663406c_56 e).1, f check_ef5c8663406c_56.subject) :=
  ⟨recorded_iff check_ef5c8663406c_56 e, outcome_independent check_ef5c8663406c_56 e f⟩
example : tests check_ef5c8663406c_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十八条（节选）　自治区采取措施推进高比例新能源输电通道建设，提升存量通道新能源外送规模，推动交流特高压、点对网等输电通道进行风光火储一体化改造，提升直流特高压、交流特高压输电通道新能源电量占比。
工作措施与目标分列核对
-/
def check_ef5c8663406c_58 : Rule :=
  ⟨"自治区", ["采取"], "措施推进高比例新能源输电通道建设，提升存量通道新能源外送规模，推动交流特高压、点对网等输电通道进行风光火储一体化改造，提升直流特高压、交流特高压输电通道新能源电量占比"⟩
theorem rule_ef5c8663406c_58 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_58 e).1 = .recorded ↔
      check_ef5c8663406c_58.verbs ≠ [] ∧ e.scope check_ef5c8663406c_58.context = .yes ∧
      e.sameSubject check_ef5c8663406c_58.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_58.verbs, e.measure v check_ef5c8663406c_58.subject = .yes) ∧
    review check_ef5c8663406c_58 {e with outcome := f} = ((review check_ef5c8663406c_58 e).1, f check_ef5c8663406c_58.subject) :=
  ⟨recorded_iff check_ef5c8663406c_58 e, outcome_independent check_ef5c8663406c_58 e f⟩
example : tests check_ef5c8663406c_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十二条（节选）　自治区采取措施提升电力系统调节能力，有序推进燃煤机组灵活性改造，推进抽水蓄能等储能电站建设。
工作措施与目标分列核对
-/
def check_ef5c8663406c_62 : Rule :=
  ⟨"自治区", ["采取"], "措施提升电力系统调节能力，有序推进燃煤机组灵活性改造，推进抽水蓄能等储能电站建设"⟩
theorem rule_ef5c8663406c_62 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_62 e).1 = .recorded ↔
      check_ef5c8663406c_62.verbs ≠ [] ∧ e.scope check_ef5c8663406c_62.context = .yes ∧
      e.sameSubject check_ef5c8663406c_62.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_62.verbs, e.measure v check_ef5c8663406c_62.subject = .yes) ∧
    review check_ef5c8663406c_62 {e with outcome := f} = ((review check_ef5c8663406c_62 e).1, f check_ef5c8663406c_62.subject) :=
  ⟨recorded_iff check_ef5c8663406c_62 e, outcome_independent check_ef5c8663406c_62 e f⟩
example : tests check_ef5c8663406c_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十四条（节选）　自治区采取措施加强能源领域合作交流，深化与俄蒙、周边省份煤电油气全方位合作。
工作措施与目标分列核对
-/
def check_ef5c8663406c_64 : Rule :=
  ⟨"自治区", ["采取"], "措施加强能源领域合作交流，深化与俄蒙、周边省份煤电油气全方位合作"⟩
theorem rule_ef5c8663406c_64 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_64 e).1 = .recorded ↔
      check_ef5c8663406c_64.verbs ≠ [] ∧ e.scope check_ef5c8663406c_64.context = .yes ∧
      e.sameSubject check_ef5c8663406c_64.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_64.verbs, e.measure v check_ef5c8663406c_64.subject = .yes) ∧
    review check_ef5c8663406c_64 {e with outcome := f} = ((review check_ef5c8663406c_64 e).1, f check_ef5c8663406c_64.subject) :=
  ⟨recorded_iff check_ef5c8663406c_64 e, outcome_independent check_ef5c8663406c_64 e f⟩
example : tests check_ef5c8663406c_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十九条（节选）　自治区采取措施加强科技创新能力建设，完善科技创新激励机制，鼓励和支持能源和战略资源领域科技创新，推动建立企业为主体、市场为导向、产学研相结合的科技创新体系，采取措施促进能源和战略资源领域新技术、新产品和新设备的研发、示范、推广和应用。
工作措施与目标分列核对
-/
def check_ef5c8663406c_69 : Rule :=
  ⟨"自治区", ["采取"], "措施加强科技创新能力建设，完善科技创新激励机制，鼓励和支持能源和战略资源领域科技创新，推动建立企业为主体、市场为导向、产学研相结合的科技创新体系，采取措施促进能源和战略资源领域新技术、新产品和新设备的研发、示范、推广和应用"⟩
theorem rule_ef5c8663406c_69 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_69 e).1 = .recorded ↔
      check_ef5c8663406c_69.verbs ≠ [] ∧ e.scope check_ef5c8663406c_69.context = .yes ∧
      e.sameSubject check_ef5c8663406c_69.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_69.verbs, e.measure v check_ef5c8663406c_69.subject = .yes) ∧
    review check_ef5c8663406c_69 {e with outcome := f} = ((review check_ef5c8663406c_69 e).1, f check_ef5c8663406c_69.subject) :=
  ⟨recorded_iff check_ef5c8663406c_69 e, outcome_independent check_ef5c8663406c_69 e f⟩
example : tests check_ef5c8663406c_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第六十一条（节选）　自治区实施全面节约战略，推进资源总量管理、科学配置、全面节约、循环利用，提高能源、水、粮食、土地、矿产、原材料等资源利用效率，加快资源利用方式的根本转变，促进经济社会发展全面绿色转型。
工作措施与目标分列核对
-/
def check_32c322bcd58d_61 : Rule :=
  ⟨"自治区", ["实施"], "全面节约战略，推进资源总量管理、科学配置、全面节约、循环利用，提高能源、水、粮食、土地、矿产、原材料等资源利用效率，加快资源利用方式的根本转变，促进经济社会发展全面绿色转型"⟩
theorem rule_32c322bcd58d_61 (e : Evidence) (f : String → Fact) :
    ((review check_32c322bcd58d_61 e).1 = .recorded ↔
      check_32c322bcd58d_61.verbs ≠ [] ∧ e.scope check_32c322bcd58d_61.context = .yes ∧
      e.sameSubject check_32c322bcd58d_61.subject = .yes ∧
      ∀ v ∈ check_32c322bcd58d_61.verbs, e.measure v check_32c322bcd58d_61.subject = .yes) ∧
    review check_32c322bcd58d_61 {e with outcome := f} = ((review check_32c322bcd58d_61 e).1, f check_32c322bcd58d_61.subject) :=
  ⟨recorded_iff check_32c322bcd58d_61 e, outcome_independent check_32c322bcd58d_61 e f⟩
example : tests check_32c322bcd58d_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第七十六条（节选）　自治区倡导文明、绿色的生活方式和消费模式，引导居民参与节能减排、垃圾分类等活动，鼓励和支持消费者购买和使用节能、节水、再生产品，减少一次性产品和不可降解材料使用，加快推广简约适度、绿色低碳、文明健康的生活和消费模式。
工作措施与目标分列核对
-/
def check_32c322bcd58d_76 : Rule :=
  ⟨"自治区", ["倡导"], "文明、绿色的生活方式和消费模式，引导居民参与节能减排、垃圾分类等活动，鼓励和支持消费者购买和使用节能、节水、再生产品，减少一次性产品和不可降解材料使用，加快推广简约适度、绿色低碳、文明健康的生活和消费模式"⟩
theorem rule_32c322bcd58d_76 (e : Evidence) (f : String → Fact) :
    ((review check_32c322bcd58d_76 e).1 = .recorded ↔
      check_32c322bcd58d_76.verbs ≠ [] ∧ e.scope check_32c322bcd58d_76.context = .yes ∧
      e.sameSubject check_32c322bcd58d_76.subject = .yes ∧
      ∀ v ∈ check_32c322bcd58d_76.verbs, e.measure v check_32c322bcd58d_76.subject = .yes) ∧
    review check_32c322bcd58d_76 {e with outcome := f} = ((review check_32c322bcd58d_76 e).1, f check_32c322bcd58d_76.subject) :=
  ⟨recorded_iff check_32c322bcd58d_76 e, outcome_independent check_32c322bcd58d_76 e f⟩
example : tests check_32c322bcd58d_76 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第九条（节选）　鼓励和支持将践行志愿服务精神体现到村规民约、居民公约、行业规范、学生日常行为规范之中，倡导将志愿服务精神融入社会文化建设。
两项措施逐项核对
-/
def check_14c79919037a_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "将践行志愿服务精神体现到村规民约、居民公约、行业规范、学生日常行为规范之中，倡导将志愿服务精神融入社会文化建设"⟩
theorem rule_14c79919037a_9 (e : Evidence) (f : String → Fact) :
    ((review check_14c79919037a_9 e).1 = .recorded ↔
      check_14c79919037a_9.verbs ≠ [] ∧ e.scope check_14c79919037a_9.context = .yes ∧
      e.sameSubject check_14c79919037a_9.subject = .yes ∧
      ∀ v ∈ check_14c79919037a_9.verbs, e.measure v check_14c79919037a_9.subject = .yes) ∧
    review check_14c79919037a_9 {e with outcome := f} = ((review check_14c79919037a_9 e).1, f check_14c79919037a_9.subject) :=
  ⟨recorded_iff check_14c79919037a_9 e, outcome_independent check_14c79919037a_9 e f⟩
example : tests check_14c79919037a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五十三条（节选）　鼓励社会力量依法举办高等学校，参与和支持高等教育事业的改革和发展。
工作措施与目标分列核对
-/
def check_b3f9693070ff_53 : Rule :=
  ⟨"", ["鼓励"], "社会力量依法举办高等学校，参与和支持高等教育事业的改革和发展"⟩
theorem rule_b3f9693070ff_53 (e : Evidence) (f : String → Fact) :
    ((review check_b3f9693070ff_53 e).1 = .recorded ↔
      check_b3f9693070ff_53.verbs ≠ [] ∧ e.scope check_b3f9693070ff_53.context = .yes ∧
      e.sameSubject check_b3f9693070ff_53.subject = .yes ∧
      ∀ v ∈ check_b3f9693070ff_53.verbs, e.measure v check_b3f9693070ff_53.subject = .yes) ∧
    review check_b3f9693070ff_53 {e with outcome := f} = ((review check_b3f9693070ff_53 e).1, f check_b3f9693070ff_53.subject) :=
  ⟨recorded_iff check_b3f9693070ff_53 e, outcome_independent check_b3f9693070ff_53 e f⟩
example : tests check_b3f9693070ff_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第五条（节选）　自治区推进建设绿色智慧的数字生态文明，推动生态环境智慧治理，加快数字化绿色化协同发展，倡导绿色智慧生活方式。
工作措施与目标分列核对
-/
def check_dcd531c30732_5 : Rule :=
  ⟨"自治区", ["推进"], "建设绿色智慧的数字生态文明，推动生态环境智慧治理，加快数字化绿色化协同发展，倡导绿色智慧生活方式"⟩
theorem rule_dcd531c30732_5 (e : Evidence) (f : String → Fact) :
    ((review check_dcd531c30732_5 e).1 = .recorded ↔
      check_dcd531c30732_5.verbs ≠ [] ∧ e.scope check_dcd531c30732_5.context = .yes ∧
      e.sameSubject check_dcd531c30732_5.subject = .yes ∧
      ∀ v ∈ check_dcd531c30732_5.verbs, e.measure v check_dcd531c30732_5.subject = .yes) ∧
    review check_dcd531c30732_5 {e with outcome := f} = ((review check_dcd531c30732_5 e).1, f check_dcd531c30732_5.subject) :=
  ⟨recorded_iff check_dcd531c30732_5 e, outcome_independent check_dcd531c30732_5 e f⟩
example : tests check_dcd531c30732_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第七条（节选）　自治区发展文物保护事业，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
工作措施与目标分列核对
-/
def check_7a8372014cb8_7 : Rule :=
  ⟨"自治区", ["发展"], "文物保护事业，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求"⟩
theorem rule_7a8372014cb8_7 (e : Evidence) (f : String → Fact) :
    ((review check_7a8372014cb8_7 e).1 = .recorded ↔
      check_7a8372014cb8_7.verbs ≠ [] ∧ e.scope check_7a8372014cb8_7.context = .yes ∧
      e.sameSubject check_7a8372014cb8_7.subject = .yes ∧
      ∀ v ∈ check_7a8372014cb8_7.verbs, e.measure v check_7a8372014cb8_7.subject = .yes) ∧
    review check_7a8372014cb8_7 {e with outcome := f} = ((review check_7a8372014cb8_7 e).1, f check_7a8372014cb8_7.subject) :=
  ⟨recorded_iff check_7a8372014cb8_7 e, outcome_independent check_7a8372014cb8_7 e f⟩
example : tests check_7a8372014cb8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四条（节选）　常务委员会实行民主集中制原则，集体行使职权，充分发扬民主，严格依法办事。
工作措施与目标分列核对
-/
def check_af4a7468d5b3_4 : Rule :=
  ⟨"常务委员会", ["实行"], "民主集中制原则，集体行使职权，充分发扬民主，严格依法办事"⟩
theorem rule_af4a7468d5b3_4 (e : Evidence) (f : String → Fact) :
    ((review check_af4a7468d5b3_4 e).1 = .recorded ↔
      check_af4a7468d5b3_4.verbs ≠ [] ∧ e.scope check_af4a7468d5b3_4.context = .yes ∧
      e.sameSubject check_af4a7468d5b3_4.subject = .yes ∧
      ∀ v ∈ check_af4a7468d5b3_4.verbs, e.measure v check_af4a7468d5b3_4.subject = .yes) ∧
    review check_af4a7468d5b3_4 {e with outcome := f} = ((review check_af4a7468d5b3_4 e).1, f check_af4a7468d5b3_4.subject) :=
  ⟨recorded_iff check_af4a7468d5b3_4 e, outcome_independent check_af4a7468d5b3_4 e f⟩
example : tests check_af4a7468d5b3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十四条（节选）　鼓励、引导社会力量为未成年人提供照料服务，支持并帮助未成年人的监护人履行看护职责。
两项措施逐项核对
-/
def check_061993441a02_34 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会力量为未成年人提供照料服务，支持并帮助未成年人的监护人履行看护职责"⟩
theorem rule_061993441a02_34 (e : Evidence) (f : String → Fact) :
    ((review check_061993441a02_34 e).1 = .recorded ↔
      check_061993441a02_34.verbs ≠ [] ∧ e.scope check_061993441a02_34.context = .yes ∧
      e.sameSubject check_061993441a02_34.subject = .yes ∧
      ∀ v ∈ check_061993441a02_34.verbs, e.measure v check_061993441a02_34.subject = .yes) ∧
    review check_061993441a02_34 {e with outcome := f} = ((review check_061993441a02_34 e).1, f check_061993441a02_34.subject) :=
  ⟨recorded_iff check_061993441a02_34 e, outcome_independent check_061993441a02_34 e f⟩
example : tests check_061993441a02_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十条（节选）　鼓励有条件的未成年人救助保护机构、儿童福利机构拓展社会服务功能，开展留守未成年人、困境未成年人、散居孤儿、残疾未成年人等的临时照料、康复训练、特殊教育等服务。
工作措施与目标分列核对
-/
def check_061993441a02_70 : Rule :=
  ⟨"", ["鼓励"], "有条件的未成年人救助保护机构、儿童福利机构拓展社会服务功能，开展留守未成年人、困境未成年人、散居孤儿、残疾未成年人等的临时照料、康复训练、特殊教育等服务"⟩
theorem rule_061993441a02_70 (e : Evidence) (f : String → Fact) :
    ((review check_061993441a02_70 e).1 = .recorded ↔
      check_061993441a02_70.verbs ≠ [] ∧ e.scope check_061993441a02_70.context = .yes ∧
      e.sameSubject check_061993441a02_70.subject = .yes ∧
      ∀ v ∈ check_061993441a02_70.verbs, e.measure v check_061993441a02_70.subject = .yes) ∧
    review check_061993441a02_70 {e with outcome := f} = ((review check_061993441a02_70 e).1, f check_061993441a02_70.subject) :=
  ⟨recorded_iff check_061993441a02_70 e, outcome_independent check_061993441a02_70 e f⟩
example : tests check_061993441a02_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十八条（节选）　旗县级以上人民政府鼓励绿色建材产业发展，推动绿色建材标识评价工作，落实绿色建材生产应用各项目标，推进绿色建材应用。
工作措施与目标分列核对
-/
def check_10b765ff0dd5_38 : Rule :=
  ⟨"旗县级以上人民政府", ["鼓励"], "绿色建材产业发展，推动绿色建材标识评价工作，落实绿色建材生产应用各项目标，推进绿色建材应用"⟩
theorem rule_10b765ff0dd5_38 (e : Evidence) (f : String → Fact) :
    ((review check_10b765ff0dd5_38 e).1 = .recorded ↔
      check_10b765ff0dd5_38.verbs ≠ [] ∧ e.scope check_10b765ff0dd5_38.context = .yes ∧
      e.sameSubject check_10b765ff0dd5_38.subject = .yes ∧
      ∀ v ∈ check_10b765ff0dd5_38.verbs, e.measure v check_10b765ff0dd5_38.subject = .yes) ∧
    review check_10b765ff0dd5_38 {e with outcome := f} = ((review check_10b765ff0dd5_38 e).1, f check_10b765ff0dd5_38.subject) :=
  ⟨recorded_iff check_10b765ff0dd5_38 e, outcome_independent check_10b765ff0dd5_38 e f⟩
example : tests check_10b765ff0dd5_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十二条（节选）　旗县级以上人民政府支持建立国有企业与民营经济组织协同合作机制，引导国有企业向民营经济组织开放仪器设备、试验场地等资源，促进民营经济组织提升科技创新能力。
工作措施与目标分列核对
-/
def check_0905180b55ea_32 : Rule :=
  ⟨"旗县级以上人民政府", ["支持"], "建立国有企业与民营经济组织协同合作机制，引导国有企业向民营经济组织开放仪器设备、试验场地等资源，促进民营经济组织提升科技创新能力"⟩
theorem rule_0905180b55ea_32 (e : Evidence) (f : String → Fact) :
    ((review check_0905180b55ea_32 e).1 = .recorded ↔
      check_0905180b55ea_32.verbs ≠ [] ∧ e.scope check_0905180b55ea_32.context = .yes ∧
      e.sameSubject check_0905180b55ea_32.subject = .yes ∧
      ∀ v ∈ check_0905180b55ea_32.verbs, e.measure v check_0905180b55ea_32.subject = .yes) ∧
    review check_0905180b55ea_32 {e with outcome := f} = ((review check_0905180b55ea_32 e).1, f check_0905180b55ea_32.subject) :=
  ⟨recorded_iff check_0905180b55ea_32 e, outcome_independent check_0905180b55ea_32 e f⟩
example : tests check_0905180b55ea_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第八条（节选）　鼓励和支持社会资本参与水污染防治，引导金融机构增加对水污染防治项目的信贷支持，推进水污染防治产业发展。
两项措施逐项核对
-/
def check_1e405dbf05f4_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本参与水污染防治，引导金融机构增加对水污染防治项目的信贷支持，推进水污染防治产业发展"⟩
theorem rule_1e405dbf05f4_8 (e : Evidence) (f : String → Fact) :
    ((review check_1e405dbf05f4_8 e).1 = .recorded ↔
      check_1e405dbf05f4_8.verbs ≠ [] ∧ e.scope check_1e405dbf05f4_8.context = .yes ∧
      e.sameSubject check_1e405dbf05f4_8.subject = .yes ∧
      ∀ v ∈ check_1e405dbf05f4_8.verbs, e.measure v check_1e405dbf05f4_8.subject = .yes) ∧
    review check_1e405dbf05f4_8 {e with outcome := f} = ((review check_1e405dbf05f4_8 e).1, f check_1e405dbf05f4_8.subject) :=
  ⟨recorded_iff check_1e405dbf05f4_8 e, outcome_independent check_1e405dbf05f4_8 e f⟩
example : tests check_1e405dbf05f4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十九条（节选）　旗县级以上人民政府鼓励、支持污水处理单位进行出水深度处理，促进循环利用，提高再生水回用率。
两项措施逐项核对
-/
def check_1e405dbf05f4_29 : Rule :=
  ⟨"旗县级以上人民政府", ["鼓励", "支持"], "污水处理单位进行出水深度处理，促进循环利用，提高再生水回用率"⟩
theorem rule_1e405dbf05f4_29 (e : Evidence) (f : String → Fact) :
    ((review check_1e405dbf05f4_29 e).1 = .recorded ↔
      check_1e405dbf05f4_29.verbs ≠ [] ∧ e.scope check_1e405dbf05f4_29.context = .yes ∧
      e.sameSubject check_1e405dbf05f4_29.subject = .yes ∧
      ∀ v ∈ check_1e405dbf05f4_29.verbs, e.measure v check_1e405dbf05f4_29.subject = .yes) ∧
    review check_1e405dbf05f4_29 {e with outcome := f} = ((review check_1e405dbf05f4_29 e).1, f check_1e405dbf05f4_29.subject) :=
  ⟨recorded_iff check_1e405dbf05f4_29 e, outcome_independent check_1e405dbf05f4_29 e f⟩
example : tests check_1e405dbf05f4_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第三十三条（节选）　泥炭沼泽湿地所在地旗县级以上人民政府应当加强泥炭沼泽湿地的保护，采取有效措施保护泥炭沼泽湿地。
工作措施与目标分列核对
-/
def check_a1bf5b9fc344_33 : Rule :=
  ⟨"泥炭沼泽湿地所在地旗县级以上人民政府应当", ["加强"], "泥炭沼泽湿地的保护，采取有效措施保护泥炭沼泽湿地"⟩
theorem rule_a1bf5b9fc344_33 (e : Evidence) (f : String → Fact) :
    ((review check_a1bf5b9fc344_33 e).1 = .recorded ↔
      check_a1bf5b9fc344_33.verbs ≠ [] ∧ e.scope check_a1bf5b9fc344_33.context = .yes ∧
      e.sameSubject check_a1bf5b9fc344_33.subject = .yes ∧
      ∀ v ∈ check_a1bf5b9fc344_33.verbs, e.measure v check_a1bf5b9fc344_33.subject = .yes) ∧
    review check_a1bf5b9fc344_33 {e with outcome := f} = ((review check_a1bf5b9fc344_33 e).1, f check_a1bf5b9fc344_33.subject) :=
  ⟨recorded_iff check_a1bf5b9fc344_33 e, outcome_independent check_a1bf5b9fc344_33 e f⟩
example : tests check_a1bf5b9fc344_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十八条（节选）　旗县级以上人民政府鼓励排放污染物的企业事业单位和其他生产经营者持续削减污染物排放总量。
工作措施与目标分列核对
-/
def check_9dc84a2dd00b_38 : Rule :=
  ⟨"旗县级以上人民政府", ["鼓励"], "排放污染物的企业事业单位和其他生产经营者持续削减污染物排放总量"⟩
theorem rule_9dc84a2dd00b_38 (e : Evidence) (f : String → Fact) :
    ((review check_9dc84a2dd00b_38 e).1 = .recorded ↔
      check_9dc84a2dd00b_38.verbs ≠ [] ∧ e.scope check_9dc84a2dd00b_38.context = .yes ∧
      e.sameSubject check_9dc84a2dd00b_38.subject = .yes ∧
      ∀ v ∈ check_9dc84a2dd00b_38.verbs, e.measure v check_9dc84a2dd00b_38.subject = .yes) ∧
    review check_9dc84a2dd00b_38 {e with outcome := f} = ((review check_9dc84a2dd00b_38 e).1, f check_9dc84a2dd00b_38.subject) :=
  ⟨recorded_iff check_9dc84a2dd00b_38 e, outcome_independent check_9dc84a2dd00b_38 e f⟩
example : tests check_9dc84a2dd00b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十条（节选）　自治区鼓励和支持社会组织和个人设立科普基金，用于资助科普事业，择优支持科普项目。
两项措施逐项核对
-/
def check_f6e0eb5eba3b_20 : Rule :=
  ⟨"自治区", ["鼓励", "支持"], "社会组织和个人设立科普基金，用于资助科普事业，择优支持科普项目"⟩
theorem rule_f6e0eb5eba3b_20 (e : Evidence) (f : String → Fact) :
    ((review check_f6e0eb5eba3b_20 e).1 = .recorded ↔
      check_f6e0eb5eba3b_20.verbs ≠ [] ∧ e.scope check_f6e0eb5eba3b_20.context = .yes ∧
      e.sameSubject check_f6e0eb5eba3b_20.subject = .yes ∧
      ∀ v ∈ check_f6e0eb5eba3b_20.verbs, e.measure v check_f6e0eb5eba3b_20.subject = .yes) ∧
    review check_f6e0eb5eba3b_20 {e with outcome := f} = ((review check_f6e0eb5eba3b_20 e).1, f check_f6e0eb5eba3b_20.subject) :=
  ⟨recorded_iff check_f6e0eb5eba3b_20 e, outcome_independent check_f6e0eb5eba3b_20 e f⟩
example : tests check_f6e0eb5eba3b_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十三条（节选）　自治区人民政府科学技术行政部门建立科学技术计划项目储备库，实行动态管理。
工作措施与目标分列核对
-/
def check_455e1f8db19a_13 : Rule :=
  ⟨"自治区人民政府科学技术行政部门", ["建立"], "科学技术计划项目储备库，实行动态管理"⟩
theorem rule_455e1f8db19a_13 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_13 e).1 = .recorded ↔
      check_455e1f8db19a_13.verbs ≠ [] ∧ e.scope check_455e1f8db19a_13.context = .yes ∧
      e.sameSubject check_455e1f8db19a_13.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_13.verbs, e.measure v check_455e1f8db19a_13.subject = .yes) ∧
    review check_455e1f8db19a_13 {e with outcome := f} = ((review check_455e1f8db19a_13 e).1, f check_455e1f8db19a_13.subject) :=
  ⟨recorded_iff check_455e1f8db19a_13 e, outcome_independent check_455e1f8db19a_13 e f⟩
example : tests check_455e1f8db19a_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十九条（节选）　自治区人民政府科学技术行政部门建立覆盖项目申报、评审、立项、专家选用、项目实施、综合绩效评价的全过程监督检查机制。
工作措施与目标分列核对
-/
def check_455e1f8db19a_19 : Rule :=
  ⟨"自治区人民政府科学技术行政部门", ["建立"], "覆盖项目申报、评审、立项、专家选用、项目实施、综合绩效评价的全过程监督检查机制"⟩
theorem rule_455e1f8db19a_19 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_19 e).1 = .recorded ↔
      check_455e1f8db19a_19.verbs ≠ [] ∧ e.scope check_455e1f8db19a_19.context = .yes ∧
      e.sameSubject check_455e1f8db19a_19.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_19.verbs, e.measure v check_455e1f8db19a_19.subject = .yes) ∧
    review check_455e1f8db19a_19 {e with outcome := f} = ((review check_455e1f8db19a_19 e).1, f check_455e1f8db19a_19.subject) :=
  ⟨recorded_iff check_455e1f8db19a_19 e, outcome_independent check_455e1f8db19a_19 e f⟩
example : tests check_455e1f8db19a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四十三条（节选）　自治区采取多种措施，提高科学技术人员的社会地位，培养和造就专门的科学技术人才，保障科学技术人员投入科技创新和研究开发活动，充分发挥科学技术人员的作用。
工作措施与目标分列核对
-/
def check_455e1f8db19a_43 : Rule :=
  ⟨"自治区", ["采取"], "多种措施，提高科学技术人员的社会地位，培养和造就专门的科学技术人才，保障科学技术人员投入科技创新和研究开发活动，充分发挥科学技术人员的作用"⟩
theorem rule_455e1f8db19a_43 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_43 e).1 = .recorded ↔
      check_455e1f8db19a_43.verbs ≠ [] ∧ e.scope check_455e1f8db19a_43.context = .yes ∧
      e.sameSubject check_455e1f8db19a_43.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_43.verbs, e.measure v check_455e1f8db19a_43.subject = .yes) ∧
    review check_455e1f8db19a_43 {e with outcome := f} = ((review check_455e1f8db19a_43 e).1, f check_455e1f8db19a_43.subject) :=
  ⟨recorded_iff check_455e1f8db19a_43 e, outcome_independent check_455e1f8db19a_43 e f⟩
example : tests check_455e1f8db19a_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第四条（节选）　自治区落实粮食安全责任制，实行粮食安全党政同责。
工作措施与目标分列核对
-/
def check_feef28811da8_4 : Rule :=
  ⟨"自治区", ["落实"], "粮食安全责任制，实行粮食安全党政同责"⟩
theorem rule_feef28811da8_4 (e : Evidence) (f : String → Fact) :
    ((review check_feef28811da8_4 e).1 = .recorded ↔
      check_feef28811da8_4.verbs ≠ [] ∧ e.scope check_feef28811da8_4.context = .yes ∧
      e.sameSubject check_feef28811da8_4.subject = .yes ∧
      ∀ v ∈ check_feef28811da8_4.verbs, e.measure v check_feef28811da8_4.subject = .yes) ∧
    review check_feef28811da8_4 {e with outcome := f} = ((review check_feef28811da8_4 e).1, f check_feef28811da8_4.subject) :=
  ⟨recorded_iff check_feef28811da8_4 e, outcome_independent check_feef28811da8_4 e f⟩
example : tests check_feef28811da8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第三十五条（节选）　旗县级以上人民政府支持粮食加工新技术、新工艺、新设备的推广应用，提升粮食加工效率和品质，增加优质、营养粮食加工产品供给。
工作措施与目标分列核对
-/
def check_feef28811da8_35 : Rule :=
  ⟨"旗县级以上人民政府", ["支持"], "粮食加工新技术、新工艺、新设备的推广应用，提升粮食加工效率和品质，增加优质、营养粮食加工产品供给"⟩
theorem rule_feef28811da8_35 (e : Evidence) (f : String → Fact) :
    ((review check_feef28811da8_35 e).1 = .recorded ↔
      check_feef28811da8_35.verbs ≠ [] ∧ e.scope check_feef28811da8_35.context = .yes ∧
      e.sameSubject check_feef28811da8_35.subject = .yes ∧
      ∀ v ∈ check_feef28811da8_35.verbs, e.measure v check_feef28811da8_35.subject = .yes) ∧
    review check_feef28811da8_35 {e with outcome := f} = ((review check_feef28811da8_35 e).1, f check_feef28811da8_35.subject) :=
  ⟨recorded_iff check_feef28811da8_35 e, outcome_independent check_feef28811da8_35 e f⟩
example : tests check_feef28811da8_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十一条（节选）　旗县级以上人民政府应当发展基本公共养老服务，鼓励互助式养老和志愿服务，发挥社会力量在养老服务中的重要作用，满足老年人多样化的养老服务需求。
工作措施与目标分列核对
-/
def check_bbafc62abd6b_11 : Rule :=
  ⟨"旗县级以上人民政府应当", ["发展"], "基本公共养老服务，鼓励互助式养老和志愿服务，发挥社会力量在养老服务中的重要作用，满足老年人多样化的养老服务需求"⟩
theorem rule_bbafc62abd6b_11 (e : Evidence) (f : String → Fact) :
    ((review check_bbafc62abd6b_11 e).1 = .recorded ↔
      check_bbafc62abd6b_11.verbs ≠ [] ∧ e.scope check_bbafc62abd6b_11.context = .yes ∧
      e.sameSubject check_bbafc62abd6b_11.subject = .yes ∧
      ∀ v ∈ check_bbafc62abd6b_11.verbs, e.measure v check_bbafc62abd6b_11.subject = .yes) ∧
    review check_bbafc62abd6b_11 {e with outcome := f} = ((review check_bbafc62abd6b_11 e).1, f check_bbafc62abd6b_11.subject) :=
  ⟨recorded_iff check_bbafc62abd6b_11 e, outcome_independent check_bbafc62abd6b_11 e f⟩
example : tests check_bbafc62abd6b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十六条（节选）　鼓励和扶持专业服务机构和社会组织依托社区老年人日间照料中心、托老所、老年人活动站等资源，就近为有需求的居家老年人提供生活照料、陪伴护理、文体娱乐等服务。
两项措施逐项核对
-/
def check_bbafc62abd6b_16 : Rule :=
  ⟨"", ["鼓励", "扶持"], "专业服务机构和社会组织依托社区老年人日间照料中心、托老所、老年人活动站等资源，就近为有需求的居家老年人提供生活照料、陪伴护理、文体娱乐等服务"⟩
theorem rule_bbafc62abd6b_16 (e : Evidence) (f : String → Fact) :
    ((review check_bbafc62abd6b_16 e).1 = .recorded ↔
      check_bbafc62abd6b_16.verbs ≠ [] ∧ e.scope check_bbafc62abd6b_16.context = .yes ∧
      e.sameSubject check_bbafc62abd6b_16.subject = .yes ∧
      ∀ v ∈ check_bbafc62abd6b_16.verbs, e.measure v check_bbafc62abd6b_16.subject = .yes) ∧
    review check_bbafc62abd6b_16 {e with outcome := f} = ((review check_bbafc62abd6b_16 e).1, f check_bbafc62abd6b_16.subject) :=
  ⟨recorded_iff check_bbafc62abd6b_16 e, outcome_independent check_bbafc62abd6b_16 e f⟩
example : tests check_bbafc62abd6b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第四十条（节选）　自治区鼓励发展社会化、专业化、规范化的节水服务产业，支持节水服务机构开展节水咨询、设计、检测、审计、技术改造、运行管理等服务，引导和推动节水服务机构与用水单位或者个人签订节水管理合同，创新节水管理模式，拓宽节水服务市场。
工作措施与目标分列核对
-/
def check_ca4ab8dafed7_40 : Rule :=
  ⟨"自治区", ["鼓励"], "发展社会化、专业化、规范化的节水服务产业，支持节水服务机构开展节水咨询、设计、检测、审计、技术改造、运行管理等服务，引导和推动节水服务机构与用水单位或者个人签订节水管理合同，创新节水管理模式，拓宽节水服务市场"⟩
theorem rule_ca4ab8dafed7_40 (e : Evidence) (f : String → Fact) :
    ((review check_ca4ab8dafed7_40 e).1 = .recorded ↔
      check_ca4ab8dafed7_40.verbs ≠ [] ∧ e.scope check_ca4ab8dafed7_40.context = .yes ∧
      e.sameSubject check_ca4ab8dafed7_40.subject = .yes ∧
      ∀ v ∈ check_ca4ab8dafed7_40.verbs, e.measure v check_ca4ab8dafed7_40.subject = .yes) ∧
    review check_ca4ab8dafed7_40 {e with outcome := f} = ((review check_ca4ab8dafed7_40 e).1, f check_ca4ab8dafed7_40.subject) :=
  ⟨recorded_iff check_ca4ab8dafed7_40 e, outcome_independent check_ca4ab8dafed7_40 e f⟩
example : tests check_ca4ab8dafed7_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第二条（节选）　苏木、乡、民族乡、镇人民代表大会实行民主集中制的原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_5f6b287f57d4_2 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会", ["实行"], "民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_5f6b287f57d4_2 (e : Evidence) (f : String → Fact) :
    ((review check_5f6b287f57d4_2 e).1 = .recorded ↔
      check_5f6b287f57d4_2.verbs ≠ [] ∧ e.scope check_5f6b287f57d4_2.context = .yes ∧
      e.sameSubject check_5f6b287f57d4_2.subject = .yes ∧
      ∀ v ∈ check_5f6b287f57d4_2.verbs, e.measure v check_5f6b287f57d4_2.subject = .yes) ∧
    review check_5f6b287f57d4_2 {e with outcome := f} = ((review check_5f6b287f57d4_2 e).1, f check_5f6b287f57d4_2.subject) :=
  ⟨recorded_iff check_5f6b287f57d4_2 e, outcome_independent check_5f6b287f57d4_2 e f⟩
example : tests check_5f6b287f57d4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十条（节选）　自治区加强陆地国界宣传教育，铸牢中华民族共同体意识，弘扬中华民族捍卫祖国统一和领土完整的精神，增强公民的国家观念和国土安全意识，构筑中华民族共有精神家园。
工作措施与目标分列核对
-/
def check_bb974b80623e_10 : Rule :=
  ⟨"自治区", ["加强"], "陆地国界宣传教育，铸牢中华民族共同体意识，弘扬中华民族捍卫祖国统一和领土完整的精神，增强公民的国家观念和国土安全意识，构筑中华民族共有精神家园"⟩
theorem rule_bb974b80623e_10 (e : Evidence) (f : String → Fact) :
    ((review check_bb974b80623e_10 e).1 = .recorded ↔
      check_bb974b80623e_10.verbs ≠ [] ∧ e.scope check_bb974b80623e_10.context = .yes ∧
      e.sameSubject check_bb974b80623e_10.subject = .yes ∧
      ∀ v ∈ check_bb974b80623e_10.verbs, e.measure v check_bb974b80623e_10.subject = .yes) ∧
    review check_bb974b80623e_10 {e with outcome := f} = ((review check_bb974b80623e_10 e).1, f check_bb974b80623e_10.subject) :=
  ⟨recorded_iff check_bb974b80623e_10 e, outcome_independent check_bb974b80623e_10 e f⟩
example : tests check_bb974b80623e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十六条（节选）　鼓励金融机构创新金融产品，为防沙治沙提供金融支持。
工作措施与目标分列核对
-/
def check_25760ed43daa_56 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新金融产品，为防沙治沙提供金融支持"⟩
theorem rule_25760ed43daa_56 (e : Evidence) (f : String → Fact) :
    ((review check_25760ed43daa_56 e).1 = .recorded ↔
      check_25760ed43daa_56.verbs ≠ [] ∧ e.scope check_25760ed43daa_56.context = .yes ∧
      e.sameSubject check_25760ed43daa_56.subject = .yes ∧
      ∀ v ∈ check_25760ed43daa_56.verbs, e.measure v check_25760ed43daa_56.subject = .yes) ∧
    review check_25760ed43daa_56 {e with outcome := f} = ((review check_25760ed43daa_56 e).1, f check_25760ed43daa_56.subject) :=
  ⟨recorded_iff check_25760ed43daa_56 e, outcome_independent check_25760ed43daa_56 e f⟩
example : tests check_25760ed43daa_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第十五条（节选）　自治区人民政府标准化主管部门和农牧、自然资源、生态环境、水行政等部门加强黑土地保护地方标准建设，构建黑土地保护地方标准体系。
工作措施与目标分列核对
-/
def check_25dcaf5699e7_15 : Rule :=
  ⟨"自治区人民政府标准化主管部门和农牧、自然资源、生态环境、水行政等部门", ["加强"], "黑土地保护地方标准建设，构建黑土地保护地方标准体系"⟩
theorem rule_25dcaf5699e7_15 (e : Evidence) (f : String → Fact) :
    ((review check_25dcaf5699e7_15 e).1 = .recorded ↔
      check_25dcaf5699e7_15.verbs ≠ [] ∧ e.scope check_25dcaf5699e7_15.context = .yes ∧
      e.sameSubject check_25dcaf5699e7_15.subject = .yes ∧
      ∀ v ∈ check_25dcaf5699e7_15.verbs, e.measure v check_25dcaf5699e7_15.subject = .yes) ∧
    review check_25dcaf5699e7_15 {e with outcome := f} = ((review check_25dcaf5699e7_15 e).1, f check_25dcaf5699e7_15.subject) :=
  ⟨recorded_iff check_25dcaf5699e7_15 e, outcome_independent check_25dcaf5699e7_15 e f⟩
example : tests check_25dcaf5699e7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
