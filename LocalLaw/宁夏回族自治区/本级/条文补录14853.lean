import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十五条（节选）　鼓励社会投资兴办农业机械化技术学校或者培训机构。
工作措施与目标分列核对
-/
def check_7e82613b92be_25 : Rule :=
  ⟨"", ["鼓励"], "社会投资兴办农业机械化技术学校或者培训机构"⟩
theorem rule_7e82613b92be_25 (e : Evidence) (f : String → Fact) :
    ((review check_7e82613b92be_25 e).1 = .recorded ↔
      check_7e82613b92be_25.verbs ≠ [] ∧ e.scope check_7e82613b92be_25.context = .yes ∧
      e.sameSubject check_7e82613b92be_25.subject = .yes ∧
      ∀ v ∈ check_7e82613b92be_25.verbs, e.measure v check_7e82613b92be_25.subject = .yes) ∧
    review check_7e82613b92be_25 {e with outcome := f} = ((review check_7e82613b92be_25 e).1, f check_7e82613b92be_25.subject) :=
  ⟨recorded_iff check_7e82613b92be_25 e, outcome_independent check_7e82613b92be_25 e f⟩
example : tests check_7e82613b92be_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十九条（节选）　鼓励农业生产经营者合作经营农业机械。
工作措施与目标分列核对
-/
def check_7e82613b92be_29 : Rule :=
  ⟨"", ["鼓励"], "农业生产经营者合作经营农业机械"⟩
theorem rule_7e82613b92be_29 (e : Evidence) (f : String → Fact) :
    ((review check_7e82613b92be_29 e).1 = .recorded ↔
      check_7e82613b92be_29.verbs ≠ [] ∧ e.scope check_7e82613b92be_29.context = .yes ∧
      e.sameSubject check_7e82613b92be_29.subject = .yes ∧
      ∀ v ∈ check_7e82613b92be_29.verbs, e.measure v check_7e82613b92be_29.subject = .yes) ∧
    review check_7e82613b92be_29 {e with outcome := f} = ((review check_7e82613b92be_29 e).1, f check_7e82613b92be_29.subject) :=
  ⟨recorded_iff check_7e82613b92be_29 e, outcome_independent check_7e82613b92be_29 e f⟩
example : tests check_7e82613b92be_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二条（节选）　自治区依法实行基本农田保护制度，对基本农田划定保护区域，进行特殊保护。
工作措施与目标分列核对
-/
def check_8cc958491582_2 : Rule :=
  ⟨"自治区依法", ["实行"], "基本农田保护制度，对基本农田划定保护区域，进行特殊保护"⟩
theorem rule_8cc958491582_2 (e : Evidence) (f : String → Fact) :
    ((review check_8cc958491582_2 e).1 = .recorded ↔
      check_8cc958491582_2.verbs ≠ [] ∧ e.scope check_8cc958491582_2.context = .yes ∧
      e.sameSubject check_8cc958491582_2.subject = .yes ∧
      ∀ v ∈ check_8cc958491582_2.verbs, e.measure v check_8cc958491582_2.subject = .yes) ∧
    review check_8cc958491582_2 {e with outcome := f} = ((review check_8cc958491582_2 e).1, f check_8cc958491582_2.subject) :=
  ⟨recorded_iff check_8cc958491582_2 e, outcome_independent check_8cc958491582_2 e f⟩
example : tests check_8cc958491582_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十四条（节选）　自治区实行基本农田占补制度。
工作措施与目标分列核对
-/
def check_8cc958491582_24 : Rule :=
  ⟨"自治区", ["实行"], "基本农田占补制度"⟩
theorem rule_8cc958491582_24 (e : Evidence) (f : String → Fact) :
    ((review check_8cc958491582_24 e).1 = .recorded ↔
      check_8cc958491582_24.verbs ≠ [] ∧ e.scope check_8cc958491582_24.context = .yes ∧
      e.sameSubject check_8cc958491582_24.subject = .yes ∧
      ∀ v ∈ check_8cc958491582_24.verbs, e.measure v check_8cc958491582_24.subject = .yes) ∧
    review check_8cc958491582_24 {e with outcome := f} = ((review check_8cc958491582_24 e).1, f check_8cc958491582_24.subject) :=
  ⟨recorded_iff check_8cc958491582_24 e, outcome_independent check_8cc958491582_24 e f⟩
example : tests check_8cc958491582_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第七条（节选）　各级人民政府鼓励和支持供销合作社、农用工业、农产品加工等企业、事业单位以及科学技术协会、有关学会、研究会等社会团体和社会各界的科技人员开展农业技术推广服务。
两项措施逐项核对
-/
def check_70da0b228b39_7 : Rule :=
  ⟨"各级人民政府", ["鼓励", "支持"], "供销合作社、农用工业、农产品加工等企业、事业单位以及科学技术协会、有关学会、研究会等社会团体和社会各界的科技人员开展农业技术推广服务"⟩
theorem rule_70da0b228b39_7 (e : Evidence) (f : String → Fact) :
    ((review check_70da0b228b39_7 e).1 = .recorded ↔
      check_70da0b228b39_7.verbs ≠ [] ∧ e.scope check_70da0b228b39_7.context = .yes ∧
      e.sameSubject check_70da0b228b39_7.subject = .yes ∧
      ∀ v ∈ check_70da0b228b39_7.verbs, e.measure v check_70da0b228b39_7.subject = .yes) ∧
    review check_70da0b228b39_7 {e with outcome := f} = ((review check_70da0b228b39_7 e).1, f check_70da0b228b39_7.subject) :=
  ⟨recorded_iff check_70da0b228b39_7 e, outcome_independent check_70da0b228b39_7 e f⟩
example : tests check_70da0b228b39_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第六条（节选）　自治区人民政府鼓励采用国际标准和国外先进标准。
工作措施与目标分列核对
-/
def check_f50ca03f939c_6 : Rule :=
  ⟨"自治区人民政府", ["鼓励"], "采用国际标准和国外先进标准"⟩
theorem rule_f50ca03f939c_6 (e : Evidence) (f : String → Fact) :
    ((review check_f50ca03f939c_6 e).1 = .recorded ↔
      check_f50ca03f939c_6.verbs ≠ [] ∧ e.scope check_f50ca03f939c_6.context = .yes ∧
      e.sameSubject check_f50ca03f939c_6.subject = .yes ∧
      ∀ v ∈ check_f50ca03f939c_6.verbs, e.measure v check_f50ca03f939c_6.subject = .yes) ∧
    review check_f50ca03f939c_6 {e with outcome := f} = ((review check_f50ca03f939c_6 e).1, f check_f50ca03f939c_6.subject) :=
  ⟨recorded_iff check_f50ca03f939c_6 e, outcome_independent check_f50ca03f939c_6 e f⟩
example : tests check_f50ca03f939c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第八条（节选）　鼓励和扶持社会力量兴办残疾人康复机构。
两项措施逐项核对
-/
def check_fba39083c630_8 : Rule :=
  ⟨"", ["鼓励", "扶持"], "社会力量兴办残疾人康复机构"⟩
theorem rule_fba39083c630_8 (e : Evidence) (f : String → Fact) :
    ((review check_fba39083c630_8 e).1 = .recorded ↔
      check_fba39083c630_8.verbs ≠ [] ∧ e.scope check_fba39083c630_8.context = .yes ∧
      e.sameSubject check_fba39083c630_8.subject = .yes ∧
      ∀ v ∈ check_fba39083c630_8.verbs, e.measure v check_fba39083c630_8.subject = .yes) ∧
    review check_fba39083c630_8 {e with outcome := f} = ((review check_fba39083c630_8 e).1, f check_fba39083c630_8.subject) :=
  ⟨recorded_iff check_fba39083c630_8 e, outcome_independent check_fba39083c630_8 e f⟩
example : tests check_fba39083c630_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第六条（节选）　鼓励、支持设计、生产、建设、安装等部门从事市容环境卫生科学技术研究与技术开发。
两项措施逐项核对
-/
def check_788d88d6087e_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "设计、生产、建设、安装等部门从事市容环境卫生科学技术研究与技术开发"⟩
theorem rule_788d88d6087e_6 (e : Evidence) (f : String → Fact) :
    ((review check_788d88d6087e_6 e).1 = .recorded ↔
      check_788d88d6087e_6.verbs ≠ [] ∧ e.scope check_788d88d6087e_6.context = .yes ∧
      e.sameSubject check_788d88d6087e_6.subject = .yes ∧
      ∀ v ∈ check_788d88d6087e_6.verbs, e.measure v check_788d88d6087e_6.subject = .yes) ∧
    review check_788d88d6087e_6 {e with outcome := f} = ((review check_788d88d6087e_6 e).1, f check_788d88d6087e_6.subject) :=
  ⟨recorded_iff check_788d88d6087e_6 e, outcome_independent check_788d88d6087e_6 e f⟩
example : tests check_788d88d6087e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十六条（节选）　水工程管理机构实行计量供水，按用水量收费。
工作措施与目标分列核对
-/
def check_1c7120a31bcb_36 : Rule :=
  ⟨"水工程管理机构", ["实行"], "计量供水，按用水量收费"⟩
theorem rule_1c7120a31bcb_36 (e : Evidence) (f : String → Fact) :
    ((review check_1c7120a31bcb_36 e).1 = .recorded ↔
      check_1c7120a31bcb_36.verbs ≠ [] ∧ e.scope check_1c7120a31bcb_36.context = .yes ∧
      e.sameSubject check_1c7120a31bcb_36.subject = .yes ∧
      ∀ v ∈ check_1c7120a31bcb_36.verbs, e.measure v check_1c7120a31bcb_36.subject = .yes) ∧
    review check_1c7120a31bcb_36 {e with outcome := f} = ((review check_1c7120a31bcb_36 e).1, f check_1c7120a31bcb_36.subject) :=
  ⟨recorded_iff check_1c7120a31bcb_36 e, outcome_independent check_1c7120a31bcb_36 e f⟩
example : tests check_1c7120a31bcb_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十一条（节选）　鼓励互联网电动自行车租赁企业通过租金优惠等激励措施，促使驾驶人佩戴安全头盔。
工作措施与目标分列核对
-/
def check_780393bb079a_21 : Rule :=
  ⟨"", ["鼓励"], "互联网电动自行车租赁企业通过租金优惠等激励措施，促使驾驶人佩戴安全头盔"⟩
theorem rule_780393bb079a_21 (e : Evidence) (f : String → Fact) :
    ((review check_780393bb079a_21 e).1 = .recorded ↔
      check_780393bb079a_21.verbs ≠ [] ∧ e.scope check_780393bb079a_21.context = .yes ∧
      e.sameSubject check_780393bb079a_21.subject = .yes ∧
      ∀ v ∈ check_780393bb079a_21.verbs, e.measure v check_780393bb079a_21.subject = .yes) ∧
    review check_780393bb079a_21 {e with outcome := f} = ((review check_780393bb079a_21 e).1, f check_780393bb079a_21.subject) :=
  ⟨recorded_iff check_780393bb079a_21 e, outcome_independent check_780393bb079a_21 e f⟩
example : tests check_780393bb079a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六条（节选）　县级以上人民政府民政部门统筹本行政区域内的社会救助体系建设。
工作措施与目标分列核对
-/
def check_719fa6e5c2d3_6 : Rule :=
  ⟨"县级以上人民政府民政部门", ["统筹"], "本行政区域内的社会救助体系建设"⟩
theorem rule_719fa6e5c2d3_6 (e : Evidence) (f : String → Fact) :
    ((review check_719fa6e5c2d3_6 e).1 = .recorded ↔
      check_719fa6e5c2d3_6.verbs ≠ [] ∧ e.scope check_719fa6e5c2d3_6.context = .yes ∧
      e.sameSubject check_719fa6e5c2d3_6.subject = .yes ∧
      ∀ v ∈ check_719fa6e5c2d3_6.verbs, e.measure v check_719fa6e5c2d3_6.subject = .yes) ∧
    review check_719fa6e5c2d3_6 {e with outcome := f} = ((review check_719fa6e5c2d3_6 e).1, f check_719fa6e5c2d3_6.subject) :=
  ⟨recorded_iff check_719fa6e5c2d3_6 e, outcome_independent check_719fa6e5c2d3_6 e f⟩
example : tests check_719fa6e5c2d3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十条（节选）　自治区建立结核病流行病学抽样调查制度。
工作措施与目标分列核对
-/
def check_2e395d601de4_20 : Rule :=
  ⟨"自治区", ["建立"], "结核病流行病学抽样调查制度"⟩
theorem rule_2e395d601de4_20 (e : Evidence) (f : String → Fact) :
    ((review check_2e395d601de4_20 e).1 = .recorded ↔
      check_2e395d601de4_20.verbs ≠ [] ∧ e.scope check_2e395d601de4_20.context = .yes ∧
      e.sameSubject check_2e395d601de4_20.subject = .yes ∧
      ∀ v ∈ check_2e395d601de4_20.verbs, e.measure v check_2e395d601de4_20.subject = .yes) ∧
    review check_2e395d601de4_20 {e with outcome := f} = ((review check_2e395d601de4_20 e).1, f check_2e395d601de4_20.subject) :=
  ⟨recorded_iff check_2e395d601de4_20 e, outcome_independent check_2e395d601de4_20 e f⟩
example : tests check_2e395d601de4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十三条（节选）　鼓励老年人进入旅游景区购买相关保险。
工作措施与目标分列核对
-/
def check_3a8c87355fcf_33 : Rule :=
  ⟨"", ["鼓励"], "老年人进入旅游景区购买相关保险"⟩
theorem rule_3a8c87355fcf_33 (e : Evidence) (f : String → Fact) :
    ((review check_3a8c87355fcf_33 e).1 = .recorded ↔
      check_3a8c87355fcf_33.verbs ≠ [] ∧ e.scope check_3a8c87355fcf_33.context = .yes ∧
      e.sameSubject check_3a8c87355fcf_33.subject = .yes ∧
      ∀ v ∈ check_3a8c87355fcf_33.verbs, e.measure v check_3a8c87355fcf_33.subject = .yes) ∧
    review check_3a8c87355fcf_33 {e with outcome := f} = ((review check_3a8c87355fcf_33 e).1, f check_3a8c87355fcf_33.subject) :=
  ⟨recorded_iff check_3a8c87355fcf_33 e, outcome_independent check_3a8c87355fcf_33 e f⟩
example : tests check_3a8c87355fcf_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
