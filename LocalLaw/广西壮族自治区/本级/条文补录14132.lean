import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十九条（节选）　流动票箱的投票必须在本选区计票前完成。
适用语境与履行义务
-/
def check_d618a471594d_39 : Rule :=
  ⟨"流动票箱的投票", "流动票箱的投票", "", "在本选区计票前完成", .duty⟩
theorem rule_d618a471594d_39 (e : Evidence) :
    review check_d618a471594d_39 e = outcome check_d618a471594d_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_39.context = .yes ∧ e.party check_d618a471594d_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_39.action = .yes ∧ qualification check_d618a471594d_39 e = .yes :=
  review_iff check_d618a471594d_39 e
example : tests check_d618a471594d_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十条（节选）　选举大会或者投票站的选举工作，应当由选举委员会派人或者委托选区选举工作组主持。
适用语境与履行义务
-/
def check_d618a471594d_40 : Rule :=
  ⟨"选举大会或者投票站的选举工作", "选举大会或者投票站的选举工作", "", "由选举委员会派人或者委托选区选举工作组主持", .duty⟩
theorem rule_d618a471594d_40 (e : Evidence) :
    review check_d618a471594d_40 e = outcome check_d618a471594d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_40.context = .yes ∧ e.party check_d618a471594d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_40.action = .yes ∧ qualification check_d618a471594d_40 e = .yes :=
  review_iff check_d618a471594d_40 e
example : tests check_d618a471594d_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第七条（节选）　合同提供方应当在其经营、服务场所或者网站公示含有格式条款的合同文本，供消费者查阅、复制。
适用语境与履行义务
-/
def check_27510068e21b_7 : Rule :=
  ⟨"合同提供方", "合同提供方", "", "在其经营、服务场所或者网站公示含有格式条款的合同文本，供消费者查阅、复制", .duty⟩
theorem rule_27510068e21b_7 (e : Evidence) :
    review check_27510068e21b_7 e = outcome check_27510068e21b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_27510068e21b_7.context = .yes ∧ e.party check_27510068e21b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27510068e21b_7.action = .yes ∧ qualification check_27510068e21b_7 e = .yes :=
  review_iff check_27510068e21b_7 e
example : tests check_27510068e21b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十九条（节选）　合同提供方应当将其制定或者使用的含有格式条款的合同文本在其经营所在地的市场监督管理部门网站进行公示，征求公众意见，接受社会监督。
适用语境与履行义务
-/
def check_27510068e21b_19 : Rule :=
  ⟨"合同提供方", "合同提供方", "", "将其制定或者使用的含有格式条款的合同文本在其经营所在地的市场监督管理部门网站进行公示，征求公众意见，接受社会监督", .duty⟩
theorem rule_27510068e21b_19 (e : Evidence) :
    review check_27510068e21b_19 e = outcome check_27510068e21b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_27510068e21b_19.context = .yes ∧ e.party check_27510068e21b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27510068e21b_19.action = .yes ∧ qualification check_27510068e21b_19 e = .yes :=
  review_iff check_27510068e21b_19 e
example : tests check_27510068e21b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十二条（节选）　市场监督管理部门对合同格式条款的制定和使用进行监督检查时，有关部门、行业组织和消费者权益保护组织应当予以协助。
适用语境与履行义务
-/
def check_27510068e21b_22 : Rule :=
  ⟨"市场监督管理部门对合同格式条款的制定和使用进行监督检查时", "有关部门、行业组织和消费者权益保护组织", "", "予以协助", .duty⟩
theorem rule_27510068e21b_22 (e : Evidence) :
    review check_27510068e21b_22 e = outcome check_27510068e21b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_27510068e21b_22.context = .yes ∧ e.party check_27510068e21b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27510068e21b_22.action = .yes ∧ qualification check_27510068e21b_22 e = .yes :=
  review_iff check_27510068e21b_22 e
example : tests check_27510068e21b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四条（节选）　各级人民政府对本行政区域固体废物污染环境防治负责，应当加强对固体废物污染环境防治工作的领导，组织、协调、督促有关部门依法履行固体废物污染环境防治监督管理职责，研究解决固体废物污染环境防治工作中的重大问题。
适用语境与履行义务
-/
def check_1bb91f5e4999_4 : Rule :=
  ⟨"各级人民政府对本行政区域固体废物污染环境防治负责", "各级人民政府对本行政区域固体废物污染环境防治负责", "", "加强对固体废物污染环境防治工作的领导，组织、协调、督促有关部门依法履行固体废物污染环境防治监督管理职责，研究解决固体废物污染环境防治工作中的重大问题", .duty⟩
theorem rule_1bb91f5e4999_4 (e : Evidence) :
    review check_1bb91f5e4999_4 e = outcome check_1bb91f5e4999_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_4.context = .yes ∧ e.party check_1bb91f5e4999_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_4.action = .yes ∧ qualification check_1bb91f5e4999_4 e = .yes :=
  review_iff check_1bb91f5e4999_4 e
example : tests check_1bb91f5e4999_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十二条（节选）　企业事业单位和其他生产经营者产生、收集、贮存、运输、利用、处置固体废物的，应当按照国家和自治区有关规定，通过自治区固体废物信息管理系统定期上报固体废物的种类、产生量、流向、贮存、利用、处置等有关资料，并依法及时公开固体废物污染环境防治信息，主动接受社会监督。
适用语境与履行义务
-/
def check_1bb91f5e4999_12 : Rule :=
  ⟨"企业事业单位和其他生产经营者产生、收集、贮存、运输、利用、处置固体废物的", "企业事业单位和其他生产经营者产生、收集、贮存、运输、利用、处置固体废物的", "", "按照国家和自治区有关规定，通过自治区固体废物信息管理系统定期上报固体废物的种类、产生量、流向、贮存、利用、处置等有关资料，并依法及时公开固体废物污染环境防治信息，主动接受社会监督", .duty⟩
theorem rule_1bb91f5e4999_12 (e : Evidence) :
    review check_1bb91f5e4999_12 e = outcome check_1bb91f5e4999_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_12.context = .yes ∧ e.party check_1bb91f5e4999_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_12.action = .yes ∧ qualification check_1bb91f5e4999_12 e = .yes :=
  review_iff check_1bb91f5e4999_12 e
example : tests check_1bb91f5e4999_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十四条（节选）　任何单位和个人应当增强固体废物污染环境防治意识，积极参与固体废物污染环境防治。
适用语境与履行义务
-/
def check_1bb91f5e4999_14 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "增强固体废物污染环境防治意识，积极参与固体废物污染环境防治", .duty⟩
theorem rule_1bb91f5e4999_14 (e : Evidence) :
    review check_1bb91f5e4999_14 e = outcome check_1bb91f5e4999_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_14.context = .yes ∧ e.party check_1bb91f5e4999_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_14.action = .yes ∧ qualification check_1bb91f5e4999_14 e = .yes :=
  review_iff check_1bb91f5e4999_14 e
example : tests check_1bb91f5e4999_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十六条（节选）　产生工业固体废物的产业园区应当建设工业固体废物收集、贮存和转运体系以及集中贮存设施。
适用语境与履行义务
-/
def check_1bb91f5e4999_16 : Rule :=
  ⟨"产生工业固体废物的产业园区", "产生工业固体废物的产业园区", "", "建设工业固体废物收集、贮存和转运体系以及集中贮存设施", .duty⟩
theorem rule_1bb91f5e4999_16 (e : Evidence) :
    review check_1bb91f5e4999_16 e = outcome check_1bb91f5e4999_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_16.context = .yes ∧ e.party check_1bb91f5e4999_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_16.action = .yes ∧ qualification check_1bb91f5e4999_16 e = .yes :=
  review_iff check_1bb91f5e4999_16 e
example : tests check_1bb91f5e4999_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十七条（节选）　监测结果有超标情况的，应当制定整改方案，立即采取有效措施处理，并报告生态环境主管部门和有关部门，防止造成环境污染和生态破坏。
适用语境与履行义务
-/
def check_1bb91f5e4999_17 : Rule :=
  ⟨"监测结果有超标情况的", "监测结果有超标情况的", "", "制定整改方案，立即采取有效措施处理，并报告生态环境主管部门和有关部门，防止造成环境污染和生态破坏", .duty⟩
theorem rule_1bb91f5e4999_17 (e : Evidence) :
    review check_1bb91f5e4999_17 e = outcome check_1bb91f5e4999_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_17.context = .yes ∧ e.party check_1bb91f5e4999_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_17.action = .yes ∧ qualification check_1bb91f5e4999_17 e = .yes :=
  review_iff check_1bb91f5e4999_17 e
example : tests check_1bb91f5e4999_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十五条（节选）　厨余垃圾的运输应当采用密闭的专用车辆。
适用语境与履行义务
-/
def check_1bb91f5e4999_25 : Rule :=
  ⟨"厨余垃圾的运输", "厨余垃圾的运输", "", "采用密闭的专用车辆", .duty⟩
theorem rule_1bb91f5e4999_25 (e : Evidence) :
    review check_1bb91f5e4999_25 e = outcome check_1bb91f5e4999_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_25.context = .yes ∧ e.party check_1bb91f5e4999_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_25.action = .yes ∧ qualification check_1bb91f5e4999_25 e = .yes :=
  review_iff check_1bb91f5e4999_25 e
example : tests check_1bb91f5e4999_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十条（节选）　家庭装饰装修产生的建筑垃圾应当集中收集、定点堆放，并按照有关规定及时清运或者利用、处置。
适用语境与履行义务
-/
def check_1bb91f5e4999_30 : Rule :=
  ⟨"家庭装饰装修产生的建筑垃圾", "家庭装饰装修产生的建筑垃圾", "", "集中收集、定点堆放，并按照有关规定及时清运或者利用、处置", .duty⟩
theorem rule_1bb91f5e4999_30 (e : Evidence) :
    review check_1bb91f5e4999_30 e = outcome check_1bb91f5e4999_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_30.context = .yes ∧ e.party check_1bb91f5e4999_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_30.action = .yes ∧ qualification check_1bb91f5e4999_30 e = .yes :=
  review_iff check_1bb91f5e4999_30 e
example : tests check_1bb91f5e4999_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十八条（节选）　权属纠纷当事人可以委托一至二名代理人参加确权处理活动。
适用语境与选择办理
-/
def check_edea94233596_28 : Rule :=
  ⟨"权属纠纷当事人", "权属纠纷当事人", "", "委托一至二名代理人参加确权处理活动", .choice⟩
theorem rule_edea94233596_28 (e : Evidence) :
    review check_edea94233596_28 e = outcome check_edea94233596_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_edea94233596_28.context = .yes ∧ e.party check_edea94233596_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edea94233596_28.action = .yes ∧ qualification check_edea94233596_28 e = .yes :=
  review_iff check_edea94233596_28 e
example : tests check_edea94233596_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第八条（节选）　土地监察人员应当通晓土地监察业务，熟悉土地法律、法规和政策，忠于职守，秉公执法，清正廉洁。
适用语境与履行义务
-/
def check_0955e979829f_8 : Rule :=
  ⟨"土地监察人员", "土地监察人员", "", "通晓土地监察业务，熟悉土地法律、法规和政策，忠于职守，秉公执法，清正廉洁", .duty⟩
theorem rule_0955e979829f_8 (e : Evidence) :
    review check_0955e979829f_8 e = outcome check_0955e979829f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_8.context = .yes ∧ e.party check_0955e979829f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_8.action = .yes ∧ qualification check_0955e979829f_8 e = .yes :=
  review_iff check_0955e979829f_8 e
example : tests check_0955e979829f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十一条（节选）　自然资源行政主管部门及其土地监察人员依法进行的行政执法活动受国家法律保护，任何单位和个人不得非法干预。
适用语境与禁止行为
-/
def check_0955e979829f_11 : Rule :=
  ⟨"自然资源行政主管部门及其土地监察人员依法进行的行政执法活动受国家法律保护", "任何单位和个人", "", "非法干预", .ban⟩
theorem rule_0955e979829f_11 (e : Evidence) :
    review check_0955e979829f_11 e = outcome check_0955e979829f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_11.context = .yes ∧ e.party check_0955e979829f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_11.action = .yes ∧ qualification check_0955e979829f_11 e = .yes :=
  review_iff check_0955e979829f_11 e
example : tests check_0955e979829f_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十条（节选）　自然资源行政主管部门应当建立土地违法案件立案、调查取证、处理结案和报备案等办案制度。
适用语境与履行义务
-/
def check_0955e979829f_20 : Rule :=
  ⟨"自然资源行政主管部门", "自然资源行政主管部门", "", "建立土地违法案件立案、调查取证、处理结案和报备案等办案制度", .duty⟩
theorem rule_0955e979829f_20 (e : Evidence) :
    review check_0955e979829f_20 e = outcome check_0955e979829f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_20.context = .yes ∧ e.party check_0955e979829f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_20.action = .yes ∧ qualification check_0955e979829f_20 e = .yes :=
  review_iff check_0955e979829f_20 e
example : tests check_0955e979829f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十四条（节选）　农村居民非法占地建住宅的案件可以由乡级人民政府管辖。
适用语境与选择办理
-/
def check_0955e979829f_24 : Rule :=
  ⟨"农村居民非法占地建住宅的案件", "农村居民非法占地建住宅的案件", "", "由乡级人民政府管辖", .choice⟩
theorem rule_0955e979829f_24 (e : Evidence) :
    review check_0955e979829f_24 e = outcome check_0955e979829f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_24.context = .yes ∧ e.party check_0955e979829f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_24.action = .yes ∧ qualification check_0955e979829f_24 e = .yes :=
  review_iff check_0955e979829f_24 e
example : tests check_0955e979829f_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十条（节选）　其他部门移送的土地违法案件结案后，自然资源行政主管部门应当将处理结果抄送有关部门。
适用语境与履行义务
-/
def check_0955e979829f_30 : Rule :=
  ⟨"其他部门移送的土地违法案件结案后", "自然资源行政主管部门", "", "将处理结果抄送有关部门", .duty⟩
theorem rule_0955e979829f_30 (e : Evidence) :
    review check_0955e979829f_30 e = outcome check_0955e979829f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_30.context = .yes ∧ e.party check_0955e979829f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_30.action = .yes ∧ qualification check_0955e979829f_30 e = .yes :=
  review_iff check_0955e979829f_30 e
example : tests check_0955e979829f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十三条（节选）　土地违法案件罚没收入必须全部上交国库。
适用语境与履行义务
-/
def check_0955e979829f_33 : Rule :=
  ⟨"土地违法案件罚没收入", "土地违法案件罚没收入", "", "全部上交国库", .duty⟩
theorem rule_0955e979829f_33 (e : Evidence) :
    review check_0955e979829f_33 e = outcome check_0955e979829f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_33.context = .yes ∧ e.party check_0955e979829f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_33.action = .yes ∧ qualification check_0955e979829f_33 e = .yes :=
  review_iff check_0955e979829f_33 e
example : tests check_0955e979829f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三条（节选）　土地管理应当贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，严格控制建设用地总量，落实土地用途管制制度，依法实行土地有偿使用，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展。
适用语境与履行义务
-/
def check_0cca74435909_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，严格控制建设用地总量，落实土地用途管制制度，依法实行土地有偿使用，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展", .duty⟩
theorem rule_0cca74435909_3 (e : Evidence) :
    review check_0cca74435909_3 e = outcome check_0cca74435909_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_3.context = .yes ∧ e.party check_0cca74435909_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_3.action = .yes ∧ qualification check_0cca74435909_3 e = .yes :=
  review_iff check_0cca74435909_3 e
example : tests check_0cca74435909_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十五条（节选）　土地调查成果应当作为编制国民经济和社会发展规划、国土空间规划以及实施自然资源管理、保护和利用的重要依据。
适用语境与履行义务
-/
def check_0cca74435909_15 : Rule :=
  ⟨"土地调查成果", "土地调查成果", "", "作为编制国民经济和社会发展规划、国土空间规划以及实施自然资源管理、保护和利用的重要依据", .duty⟩
theorem rule_0cca74435909_15 (e : Evidence) :
    review check_0cca74435909_15 e = outcome check_0cca74435909_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_15.context = .yes ∧ e.party check_0cca74435909_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_15.action = .yes ∧ qualification check_0cca74435909_15 e = .yes :=
  review_iff check_0cca74435909_15 e
example : tests check_0cca74435909_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十四条（节选）　非农业建设项目的用地单位和个人应当在用地合同约定或者划拨决定书规定的期限内动工。
适用语境与履行义务
-/
def check_0cca74435909_44 : Rule :=
  ⟨"非农业建设项目的用地单位和个人", "非农业建设项目的用地单位和个人", "", "在用地合同约定或者划拨决定书规定的期限内动工", .duty⟩
theorem rule_0cca74435909_44 (e : Evidence) :
    review check_0cca74435909_44 e = outcome check_0cca74435909_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_44.context = .yes ∧ e.party check_0cca74435909_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_44.action = .yes ∧ qualification check_0cca74435909_44 e = .yes :=
  review_iff check_0cca74435909_44 e
example : tests check_0cca74435909_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十九条（节选）　自治区人民政府自然资源主管部门可以约谈被督察的人民政府有关负责人，对发现的违法问题依法移交有关机关处理。
适用语境与选择办理
-/
def check_0cca74435909_59 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "", "约谈被督察的人民政府有关负责人，对发现的违法问题依法移交有关机关处理", .choice⟩
theorem rule_0cca74435909_59 (e : Evidence) :
    review check_0cca74435909_59 e = outcome check_0cca74435909_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_59.context = .yes ∧ e.party check_0cca74435909_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_59.action = .yes ∧ qualification check_0cca74435909_59 e = .yes :=
  review_iff check_0cca74435909_59 e
example : tests check_0cca74435909_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十条（节选）　县级以上人民政府自然资源主管部门应当将经有权机关批准的土地统计资料、土地调查成果、耕地保护情况、土地审批情况、土地等级评定结果、国土空间规划的图形数据等基础资料依法向社会公开，接受社会监督。
适用语境与履行义务
-/
def check_0cca74435909_60 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "县级以上人民政府自然资源主管部门", "", "将经有权机关批准的土地统计资料、土地调查成果、耕地保护情况、土地审批情况、土地等级评定结果、国土空间规划的图形数据等基础资料依法向社会公开，接受社会监督", .duty⟩
theorem rule_0cca74435909_60 (e : Evidence) :
    review check_0cca74435909_60 e = outcome check_0cca74435909_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_60.context = .yes ∧ e.party check_0cca74435909_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_60.action = .yes ∧ qualification check_0cca74435909_60 e = .yes :=
  review_iff check_0cca74435909_60 e
example : tests check_0cca74435909_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
适用语境与履行义务
-/
def check_47c7ed41ecfb_3 : Rule :=
  ⟨"土壤污染防治", "土壤污染防治", "", "坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", .duty⟩
theorem rule_47c7ed41ecfb_3 (e : Evidence) :
    review check_47c7ed41ecfb_3 e = outcome check_47c7ed41ecfb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_3.context = .yes ∧ e.party check_47c7ed41ecfb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_3.action = .yes ∧ qualification check_47c7ed41ecfb_3 e = .yes :=
  review_iff check_47c7ed41ecfb_3 e
example : tests check_47c7ed41ecfb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十二条（节选）　自治区土壤污染风险管控标准应当报国务院生态环境主管部门备案。
适用语境与履行义务
-/
def check_47c7ed41ecfb_12 : Rule :=
  ⟨"自治区土壤污染风险管控标准", "自治区土壤污染风险管控标准", "", "报国务院生态环境主管部门备案", .duty⟩
theorem rule_47c7ed41ecfb_12 (e : Evidence) :
    review check_47c7ed41ecfb_12 e = outcome check_47c7ed41ecfb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_12.context = .yes ∧ e.party check_47c7ed41ecfb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_12.action = .yes ∧ qualification check_47c7ed41ecfb_12 e = .yes :=
  review_iff check_47c7ed41ecfb_12 e
example : tests check_47c7ed41ecfb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十三条（节选）　自治区、设区的市人民政府可以根据本行政区域实际情况，组织生态环境、农业农村、自然资源、林业以及其他有关主管部门以农用地、重点行业企业用地等为重点，开展土壤污染状况详查。
适用语境与选择办理
-/
def check_47c7ed41ecfb_13 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "根据本行政区域实际情况，组织生态环境、农业农村、自然资源、林业以及其他有关主管部门以农用地、重点行业企业用地等为重点，开展土壤污染状况详查", .choice⟩
theorem rule_47c7ed41ecfb_13 (e : Evidence) :
    review check_47c7ed41ecfb_13 e = outcome check_47c7ed41ecfb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_13.context = .yes ∧ e.party check_47c7ed41ecfb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_13.action = .yes ∧ qualification check_47c7ed41ecfb_13 e = .yes :=
  review_iff check_47c7ed41ecfb_13 e
example : tests check_47c7ed41ecfb_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十六条（节选）　建设项目配套建设的土壤污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用。
适用语境与履行义务
-/
def check_47c7ed41ecfb_16 : Rule :=
  ⟨"建设项目配套建设的土壤污染防治设施", "建设项目配套建设的土壤污染防治设施", "", "与主体工程同时设计、同时施工、同时投产使用", .duty⟩
theorem rule_47c7ed41ecfb_16 (e : Evidence) :
    review check_47c7ed41ecfb_16 e = outcome check_47c7ed41ecfb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_16.context = .yes ∧ e.party check_47c7ed41ecfb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_16.action = .yes ∧ qualification check_47c7ed41ecfb_16 e = .yes :=
  review_iff check_47c7ed41ecfb_16 e
example : tests check_47c7ed41ecfb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十九条（节选）　生态环境主管部门发现土壤污染重点监管单位监测数据异常的，应当及时进行调查处理，对涉及农用地的监测数据应及时向同级农业农村、林业等主管部门通报。
适用语境与履行义务
-/
def check_47c7ed41ecfb_19 : Rule :=
  ⟨"生态环境主管部门发现土壤污染重点监管单位监测数据异常的", "生态环境主管部门发现土壤污染重点监管单位监测数据异常的", "", "及时进行调查处理，对涉及农用地的监测数据应及时向同级农业农村、林业等主管部门通报", .duty⟩
theorem rule_47c7ed41ecfb_19 (e : Evidence) :
    review check_47c7ed41ecfb_19 e = outcome check_47c7ed41ecfb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_19.context = .yes ∧ e.party check_47c7ed41ecfb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_19.action = .yes ∧ qualification check_47c7ed41ecfb_19 e = .yes :=
  review_iff check_47c7ed41ecfb_19 e
example : tests check_47c7ed41ecfb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十二条（节选）　自治区人民政府可以根据土壤环境质量改善目标的需要，对环境容量小、生态环境脆弱、环境风险高的地区或者特定行业，执行重点污染物排放标准的特别排放限值。
适用语境与选择办理
-/
def check_47c7ed41ecfb_22 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "根据土壤环境质量改善目标的需要，对环境容量小、生态环境脆弱、环境风险高的地区或者特定行业，执行重点污染物排放标准的特别排放限值", .choice⟩
theorem rule_47c7ed41ecfb_22 (e : Evidence) :
    review check_47c7ed41ecfb_22 e = outcome check_47c7ed41ecfb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_22.context = .yes ∧ e.party check_47c7ed41ecfb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_22.action = .yes ∧ qualification check_47c7ed41ecfb_22 e = .yes :=
  review_iff check_47c7ed41ecfb_22 e
example : tests check_47c7ed41ecfb_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十一条（节选）　土壤污染责任人或者土地使用权人可以委托具备相应专业能力的单位开展土壤污染风险管控、修复、后期管理等活动。
适用语境与选择办理
-/
def check_47c7ed41ecfb_31 : Rule :=
  ⟨"土壤污染责任人或者土地使用权人", "土壤污染责任人或者土地使用权人", "", "委托具备相应专业能力的单位开展土壤污染风险管控、修复、后期管理等活动", .choice⟩
theorem rule_47c7ed41ecfb_31 (e : Evidence) :
    review check_47c7ed41ecfb_31 e = outcome check_47c7ed41ecfb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_31.context = .yes ∧ e.party check_47c7ed41ecfb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_31.action = .yes ∧ qualification check_47c7ed41ecfb_31 e = .yes :=
  review_iff check_47c7ed41ecfb_31 e
example : tests check_47c7ed41ecfb_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十二条（节选）　确需异地转运、处置污染土壤的，修复施工单位应当建立管理台账和转运联单制度，制定转运计划，并在转运前将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等提前报污染土壤所在地和接收地设区的市人民政府生态环境主管部门备案。
适用语境与履行义务
-/
def check_47c7ed41ecfb_32 : Rule :=
  ⟨"确需异地转运、处置污染土壤的", "修复施工单位", "", "建立管理台账和转运联单制度，制定转运计划，并在转运前将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等提前报污染土壤所在地和接收地设区的市人民政府生态环境主管部门备案", .duty⟩
theorem rule_47c7ed41ecfb_32 (e : Evidence) :
    review check_47c7ed41ecfb_32 e = outcome check_47c7ed41ecfb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_32.context = .yes ∧ e.party check_47c7ed41ecfb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_32.action = .yes ∧ qualification check_47c7ed41ecfb_32 e = .yes :=
  review_iff check_47c7ed41ecfb_32 e
example : tests check_47c7ed41ecfb_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十八条（节选）　对安全利用类农用地地块，县级以上人民政府农业农村、林业主管部门应当会同生态环境、自然资源等主管部门结合主要作物品种、水资源条件、种植习惯、农产品质量安全等情况，制定并实施安全利用方案。
适用语境与履行义务
-/
def check_47c7ed41ecfb_38 : Rule :=
  ⟨"对安全利用类农用地地块", "县级以上人民政府农业农村、林业主管部门", "", "会同生态环境、自然资源等主管部门结合主要作物品种、水资源条件、种植习惯、农产品质量安全等情况，制定并实施安全利用方案", .duty⟩
theorem rule_47c7ed41ecfb_38 (e : Evidence) :
    review check_47c7ed41ecfb_38 e = outcome check_47c7ed41ecfb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_38.context = .yes ∧ e.party check_47c7ed41ecfb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_38.action = .yes ∧ qualification check_47c7ed41ecfb_38 e = .yes :=
  review_iff check_47c7ed41ecfb_38 e
example : tests check_47c7ed41ecfb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门应当会同农业农村、水利、自然资源、林业等主管部门制定防治污染的方案，并采取水质监测、径流控制、污染治理等相应措施。
适用语境与履行义务
-/
def check_47c7ed41ecfb_40 : Rule :=
  ⟨"安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的", "生态环境主管部门", "", "会同农业农村、水利、自然资源、林业等主管部门制定防治污染的方案，并采取水质监测、径流控制、污染治理等相应措施", .duty⟩
theorem rule_47c7ed41ecfb_40 (e : Evidence) :
    review check_47c7ed41ecfb_40 e = outcome check_47c7ed41ecfb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_40.context = .yes ∧ e.party check_47c7ed41ecfb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_40.action = .yes ∧ qualification check_47c7ed41ecfb_40 e = .yes :=
  review_iff check_47c7ed41ecfb_40 e
example : tests check_47c7ed41ecfb_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十二条（节选）　对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人应当编制修复方案，报所在地县级人民政府农业农村、林业主管部门备案并实施。
适用语境与履行义务
-/
def check_47c7ed41ecfb_42 : Rule :=
  ⟨"对产出的农产品污染物含量超标，需要实施修复的农用地地块", "土壤污染责任人", "", "编制修复方案，报所在地县级人民政府农业农村、林业主管部门备案并实施", .duty⟩
theorem rule_47c7ed41ecfb_42 (e : Evidence) :
    review check_47c7ed41ecfb_42 e = outcome check_47c7ed41ecfb_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_42.context = .yes ∧ e.party check_47c7ed41ecfb_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_42.action = .yes ∧ qualification check_47c7ed41ecfb_42 e = .yes :=
  review_iff check_47c7ed41ecfb_42 e
example : tests check_47c7ed41ecfb_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十八条（节选）　对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人应当结合国土空间规划编制修复方案，报设区的市人民政府生态环境主管部门备案并组织实施。
适用语境与履行义务
-/
def check_47c7ed41ecfb_48 : Rule :=
  ⟨"对建设用地土壤污染风险管控和修复名录中需要实施修复的地块", "土壤污染责任人", "", "结合国土空间规划编制修复方案，报设区的市人民政府生态环境主管部门备案并组织实施", .duty⟩
theorem rule_47c7ed41ecfb_48 (e : Evidence) :
    review check_47c7ed41ecfb_48 e = outcome check_47c7ed41ecfb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_48.context = .yes ∧ e.party check_47c7ed41ecfb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_48.action = .yes ∧ qualification check_47c7ed41ecfb_48 e = .yes :=
  review_iff check_47c7ed41ecfb_48 e
example : tests check_47c7ed41ecfb_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十条（节选）　对达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块，土壤污染责任人、土地使用权人可以向自治区人民政府生态环境主管部门申请移出建设用地土壤污染风险管控和修复名录。
适用语境与选择办理
-/
def check_47c7ed41ecfb_50 : Rule :=
  ⟨"对达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块", "土壤污染责任人、土地使用权人", "", "向自治区人民政府生态环境主管部门申请移出建设用地土壤污染风险管控和修复名录", .choice⟩
theorem rule_47c7ed41ecfb_50 (e : Evidence) :
    review check_47c7ed41ecfb_50 e = outcome check_47c7ed41ecfb_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_50.context = .yes ∧ e.party check_47c7ed41ecfb_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_50.action = .yes ∧ qualification check_47c7ed41ecfb_50 e = .yes :=
  review_iff check_47c7ed41ecfb_50 e
example : tests check_47c7ed41ecfb_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十四条（节选）　生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门，有权对从事可能造成土壤污染活动的企业事业单位和其他生产经营者进行现场检查。
适用语境与行使权利
-/
def check_47c7ed41ecfb_54 : Rule :=
  ⟨"生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门", "生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门", "", "对从事可能造成土壤污染活动的企业事业单位和其他生产经营者进行现场检查", .right⟩
theorem rule_47c7ed41ecfb_54 (e : Evidence) :
    review check_47c7ed41ecfb_54 e = outcome check_47c7ed41ecfb_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_54.context = .yes ∧ e.party check_47c7ed41ecfb_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_54.action = .yes ∧ qualification check_47c7ed41ecfb_54 e = .yes :=
  review_iff check_47c7ed41ecfb_54 e
example : tests check_47c7ed41ecfb_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十九条（节选）　生态环境主管部门和其他负有土壤污染防治监督管理职责的部门应当公布举报方式，方便公众举报。
适用语境与履行义务
-/
def check_47c7ed41ecfb_59 : Rule :=
  ⟨"生态环境主管部门和其他负有土壤污染防治监督管理职责的部门", "生态环境主管部门和其他负有土壤污染防治监督管理职责的部门", "", "公布举报方式，方便公众举报", .duty⟩
theorem rule_47c7ed41ecfb_59 (e : Evidence) :
    review check_47c7ed41ecfb_59 e = outcome check_47c7ed41ecfb_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_59.context = .yes ∧ e.party check_47c7ed41ecfb_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_59.action = .yes ∧ qualification check_47c7ed41ecfb_59 e = .yes :=
  review_iff check_47c7ed41ecfb_59 e
example : tests check_47c7ed41ecfb_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十九条（节选）　自治区人民政府应当依托自治区毗邻东盟国家的区位优势和经贸合作基础，完善跨境金融合作交流机制和金融风险防控机制，加强面向东盟的人民币跨境结算、货币交易和跨境投融资服务，推动面向东盟的金融开放门户建设。
适用语境与履行义务
-/
def check_5d3eb1b531dd_29 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "依托自治区毗邻东盟国家的区位优势和经贸合作基础，完善跨境金融合作交流机制和金融风险防控机制，加强面向东盟的人民币跨境结算、货币交易和跨境投融资服务，推动面向东盟的金融开放门户建设", .duty⟩
theorem rule_5d3eb1b531dd_29 (e : Evidence) :
    review check_5d3eb1b531dd_29 e = outcome check_5d3eb1b531dd_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d3eb1b531dd_29.context = .yes ∧ e.party check_5d3eb1b531dd_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d3eb1b531dd_29.action = .yes ∧ qualification check_5d3eb1b531dd_29 e = .yes :=
  review_iff check_5d3eb1b531dd_29 e
example : tests check_5d3eb1b531dd_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十七条（节选）　地方金融监督管理部门应当与所在地中央金融管理部门派出机构建立信息共享和金融风险防范与处置工作协调机制，提高金融风险防范与处置能力。
适用语境与履行义务
-/
def check_5d3eb1b531dd_37 : Rule :=
  ⟨"地方金融监督管理部门", "地方金融监督管理部门", "", "与所在地中央金融管理部门派出机构建立信息共享和金融风险防范与处置工作协调机制，提高金融风险防范与处置能力", .duty⟩
theorem rule_5d3eb1b531dd_37 (e : Evidence) :
    review check_5d3eb1b531dd_37 e = outcome check_5d3eb1b531dd_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d3eb1b531dd_37.context = .yes ∧ e.party check_5d3eb1b531dd_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d3eb1b531dd_37.action = .yes ∧ qualification check_5d3eb1b531dd_37 e = .yes :=
  review_iff check_5d3eb1b531dd_37 e
example : tests check_5d3eb1b531dd_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十八条（节选）　任何单位和个人不得未经有关部门依法批准或者借用合法经营的形式，通过媒体、推介会、传单、手机短信等向社会公开宣传，并承诺在一定期限内以货币、实物、股权等方式还本付息或者给付回报，向社会不特定对象吸收资金。
适用语境与禁止行为
-/
def check_5d3eb1b531dd_38 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "未经有关部门依法批准或者借用合法经营的形式，通过媒体、推介会、传单、手机短信等向社会公开宣传，并承诺在一定期限内以货币、实物、股权等方式还本付息或者给付回报，向社会不特定对象吸收资金", .ban⟩
theorem rule_5d3eb1b531dd_38 (e : Evidence) :
    review check_5d3eb1b531dd_38 e = outcome check_5d3eb1b531dd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d3eb1b531dd_38.context = .yes ∧ e.party check_5d3eb1b531dd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d3eb1b531dd_38.action = .yes ∧ qualification check_5d3eb1b531dd_38 e = .yes :=
  review_iff check_5d3eb1b531dd_38 e
example : tests check_5d3eb1b531dd_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第四条（节选）　编制城市、村镇规划，土地利用总体规划，矿产资源规划以及水利、铁路、交通、旅游、能源等建设规划，应当符合地质环境保护要求。
适用语境与履行义务
-/
def check_092116ffa523_4 : Rule :=
  ⟨"编制城市、村镇规划，土地利用总体规划，矿产资源规划以及水利、铁路、交通、旅游、能源等建设规划", "编制城市、村镇规划，土地利用总体规划，矿产资源规划以及水利、铁路、交通、旅游、能源等建设规划", "", "符合地质环境保护要求", .duty⟩
theorem rule_092116ffa523_4 (e : Evidence) :
    review check_092116ffa523_4 e = outcome check_092116ffa523_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_4.context = .yes ∧ e.party check_092116ffa523_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_4.action = .yes ∧ qualification check_092116ffa523_4 e = .yes :=
  review_iff check_092116ffa523_4 e
example : tests check_092116ffa523_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第五条（节选）　县级以上人民政府应当加强对地质环境保护工作的领导，制定本行政区域内的地质环境保护规划以及地质灾害防治规划，将地质环境保护工作纳入国民经济和社会发展总体规划。
适用语境与履行义务
-/
def check_092116ffa523_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对地质环境保护工作的领导，制定本行政区域内的地质环境保护规划以及地质灾害防治规划，将地质环境保护工作纳入国民经济和社会发展总体规划", .duty⟩
theorem rule_092116ffa523_5 (e : Evidence) :
    review check_092116ffa523_5 e = outcome check_092116ffa523_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_5.context = .yes ∧ e.party check_092116ffa523_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_5.action = .yes ∧ qualification check_092116ffa523_5 e = .yes :=
  review_iff check_092116ffa523_5 e
example : tests check_092116ffa523_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第八条（节选）　依法设置的地质环境监测和地质环境保护标志、设施，任何单位和个人不得侵占、损毁和擅自移动。
适用语境与禁止行为
-/
def check_092116ffa523_8 : Rule :=
  ⟨"依法设置的地质环境监测和地质环境保护标志、设施", "任何单位和个人", "", "侵占、损毁和擅自移动", .ban⟩
theorem rule_092116ffa523_8 (e : Evidence) :
    review check_092116ffa523_8 e = outcome check_092116ffa523_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_8.context = .yes ∧ e.party check_092116ffa523_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_8.action = .yes ∧ qualification check_092116ffa523_8 e = .yes :=
  review_iff check_092116ffa523_8 e
example : tests check_092116ffa523_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第九条（节选）　在地下水超采区内，以机井抽取地下水的单位，应当做好水位、水量、水温的监测，并将监测资料定期报送所在地县级人民政府自然资源行政主管部门和水行政主管部门。
适用语境与履行义务
-/
def check_092116ffa523_9 : Rule :=
  ⟨"在地下水超采区内，以机井抽取地下水的单位", "在地下水超采区内，以机井抽取地下水的单位", "", "做好水位、水量、水温的监测，并将监测资料定期报送所在地县级人民政府自然资源行政主管部门和水行政主管部门", .duty⟩
theorem rule_092116ffa523_9 (e : Evidence) :
    review check_092116ffa523_9 e = outcome check_092116ffa523_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_9.context = .yes ∧ e.party check_092116ffa523_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_9.action = .yes ∧ qualification check_092116ffa523_9 e = .yes :=
  review_iff check_092116ffa523_9 e
example : tests check_092116ffa523_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十四条（节选）　勘查、开采矿产资源引发地质灾害的，探矿权人、采矿权人应当立即停止勘查、开采活动，及时向矿山所在地县级人民政府自然资源行政主管部门报告，并采取有效措施，防止灾情扩大。
适用语境与履行义务
-/
def check_092116ffa523_14 : Rule :=
  ⟨"勘查、开采矿产资源引发地质灾害的", "探矿权人、采矿权人", "", "立即停止勘查、开采活动，及时向矿山所在地县级人民政府自然资源行政主管部门报告，并采取有效措施，防止灾情扩大", .duty⟩
theorem rule_092116ffa523_14 (e : Evidence) :
    review check_092116ffa523_14 e = outcome check_092116ffa523_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_14.context = .yes ∧ e.party check_092116ffa523_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_14.action = .yes ∧ qualification check_092116ffa523_14 e = .yes :=
  review_iff check_092116ffa523_14 e
example : tests check_092116ffa523_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十八条（节选）　遇有重要发现的，发现地县级人民政府自然资源行政主管部门应当及时报告上一级人民政府自然资源行政主管部门，并采取措施加以保护。
适用语境与履行义务
-/
def check_092116ffa523_18 : Rule :=
  ⟨"遇有重要发现的", "发现地县级人民政府自然资源行政主管部门", "", "及时报告上一级人民政府自然资源行政主管部门，并采取措施加以保护", .duty⟩
theorem rule_092116ffa523_18 (e : Evidence) :
    review check_092116ffa523_18 e = outcome check_092116ffa523_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_18.context = .yes ∧ e.party check_092116ffa523_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_18.action = .yes ∧ qualification check_092116ffa523_18 e = .yes :=
  review_iff check_092116ffa523_18 e
example : tests check_092116ffa523_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二条（节选）　在本自治区城市规划区内，从事房地产开发经营和实施房地产开发经营管理，应当遵守本条例。
适用语境与履行义务
-/
def check_9dd09d1d19e5_2 : Rule :=
  ⟨"在本自治区城市规划区内，从事房地产开发经营和实施房地产开发经营管理", "在本自治区城市规划区内，从事房地产开发经营和实施房地产开发经营管理", "", "遵守本条例", .duty⟩
theorem rule_9dd09d1d19e5_2 (e : Evidence) :
    review check_9dd09d1d19e5_2 e = outcome check_9dd09d1d19e5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_2.context = .yes ∧ e.party check_9dd09d1d19e5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_2.action = .yes ∧ qualification check_9dd09d1d19e5_2 e = .yes :=
  review_iff check_9dd09d1d19e5_2 e
example : tests check_9dd09d1d19e5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第六条（节选）　房地产开发应当执行文物保护和风景名胜区管理等法律、法规，切实保护文物古迹、风景名胜。
适用语境与履行义务
-/
def check_9dd09d1d19e5_6 : Rule :=
  ⟨"房地产开发", "房地产开发", "", "执行文物保护和风景名胜区管理等法律、法规，切实保护文物古迹、风景名胜", .duty⟩
theorem rule_9dd09d1d19e5_6 (e : Evidence) :
    review check_9dd09d1d19e5_6 e = outcome check_9dd09d1d19e5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_6.context = .yes ∧ e.party check_9dd09d1d19e5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_6.action = .yes ∧ qualification check_9dd09d1d19e5_6 e = .yes :=
  review_iff check_9dd09d1d19e5_6 e
example : tests check_9dd09d1d19e5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十四条（节选）　土地使用权出让或者划拨前，开发主管部门应当会同有关部门对项目的用地方式、规划设计、开发期限、基础设施和配套公用设施建设、拆迁补偿安置等提出要求，并签发《房地产开发项目建设条件意见书》。
适用语境与履行义务
-/
def check_9dd09d1d19e5_14 : Rule :=
  ⟨"土地使用权出让或者划拨前", "开发主管部门", "", "会同有关部门对项目的用地方式、规划设计、开发期限、基础设施和配套公用设施建设、拆迁补偿安置等提出要求，并签发《房地产开发项目建设条件意见书》", .duty⟩
theorem rule_9dd09d1d19e5_14 (e : Evidence) :
    review check_9dd09d1d19e5_14 e = outcome check_9dd09d1d19e5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_14.context = .yes ∧ e.party check_9dd09d1d19e5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_14.action = .yes ∧ qualification check_9dd09d1d19e5_14 e = .yes :=
  review_iff check_9dd09d1d19e5_14 e
example : tests check_9dd09d1d19e5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十三条（节选）　合同内容应当包括商品房结构、面积、价格、交付日期、质量要求以及双方的违约责任。
适用语境与履行义务
-/
def check_9dd09d1d19e5_23 : Rule :=
  ⟨"合同内容", "合同内容", "", "包括商品房结构、面积、价格、交付日期、质量要求以及双方的违约责任", .duty⟩
theorem rule_9dd09d1d19e5_23 (e : Evidence) :
    review check_9dd09d1d19e5_23 e = outcome check_9dd09d1d19e5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_23.context = .yes ∧ e.party check_9dd09d1d19e5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_23.action = .yes ∧ qualification check_9dd09d1d19e5_23 e = .yes :=
  review_iff check_9dd09d1d19e5_23 e
example : tests check_9dd09d1d19e5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十七条（节选）　开发企业作商品房预售广告或者进行其他形式的宣传时，应当载明《商品房预售许可证》的批准文号。
适用语境与履行义务
-/
def check_9dd09d1d19e5_27 : Rule :=
  ⟨"开发企业作商品房预售广告或者进行其他形式的宣传时", "开发企业作商品房预售广告或者进行其他形式的宣传时", "", "载明《商品房预售许可证》的批准文号", .duty⟩
theorem rule_9dd09d1d19e5_27 (e : Evidence) :
    review check_9dd09d1d19e5_27 e = outcome check_9dd09d1d19e5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_27.context = .yes ∧ e.party check_9dd09d1d19e5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_27.action = .yes ∧ qualification check_9dd09d1d19e5_27 e = .yes :=
  review_iff check_9dd09d1d19e5_27 e
example : tests check_9dd09d1d19e5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十条（节选）　商品房销售（含预售）前，开发企业应当确定物业管理方式，并载入商品房销售合同或者商品房预售合同。
适用语境与履行义务
-/
def check_9dd09d1d19e5_30 : Rule :=
  ⟨"商品房销售（含预售）前", "开发企业", "", "确定物业管理方式，并载入商品房销售合同或者商品房预售合同", .duty⟩
theorem rule_9dd09d1d19e5_30 (e : Evidence) :
    review check_9dd09d1d19e5_30 e = outcome check_9dd09d1d19e5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd09d1d19e5_30.context = .yes ∧ e.party check_9dd09d1d19e5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd09d1d19e5_30.action = .yes ∧ qualification check_9dd09d1d19e5_30 e = .yes :=
  review_iff check_9dd09d1d19e5_30 e
example : tests check_9dd09d1d19e5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第九条（节选）　各级人民政府和有关行政主管部门以及广播、电视、报刊和互联网站等媒体应当加强城市管理法治宣传，增强公众城市管理法治意识，营造社会共同维护城市管理秩序的氛围。
适用语境与履行义务
-/
def check_168518b7c9d2_9 : Rule :=
  ⟨"各级人民政府和有关行政主管部门以及广播、电视、报刊和互联网站等媒体", "各级人民政府和有关行政主管部门以及广播、电视、报刊和互联网站等媒体", "", "加强城市管理法治宣传，增强公众城市管理法治意识，营造社会共同维护城市管理秩序的氛围", .duty⟩
theorem rule_168518b7c9d2_9 (e : Evidence) :
    review check_168518b7c9d2_9 e = outcome check_168518b7c9d2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_9.context = .yes ∧ e.party check_168518b7c9d2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_9.action = .yes ∧ qualification check_168518b7c9d2_9 e = .yes :=
  review_iff check_168518b7c9d2_9 e
example : tests check_168518b7c9d2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十六条（节选）　城市管理综合执法部门实施相关的行政强制措施时，应当依照法律、法规规定的条件、程序和期限执行，制作并当场向当事人交付查封、扣押决定书和查封、扣押清单。
适用语境与履行义务
-/
def check_168518b7c9d2_26 : Rule :=
  ⟨"城市管理综合执法部门实施相关的行政强制措施时", "城市管理综合执法部门实施相关的行政强制措施时", "", "依照法律、法规规定的条件、程序和期限执行，制作并当场向当事人交付查封、扣押决定书和查封、扣押清单", .duty⟩
theorem rule_168518b7c9d2_26 (e : Evidence) :
    review check_168518b7c9d2_26 e = outcome check_168518b7c9d2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_26.context = .yes ∧ e.party check_168518b7c9d2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_26.action = .yes ∧ qualification check_168518b7c9d2_26 e = .yes :=
  review_iff check_168518b7c9d2_26 e
example : tests check_168518b7c9d2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当支持、配合城市管理综合执法部门依法开展宣传教育、调查取证、实施行政强制措施、文书送达等执法工作。
适用语境与履行义务
-/
def check_168518b7c9d2_39 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村（居）民委员会", "乡镇人民政府、街道办事处、村（居）民委员会", "", "支持、配合城市管理综合执法部门依法开展宣传教育、调查取证、实施行政强制措施、文书送达等执法工作", .duty⟩
theorem rule_168518b7c9d2_39 (e : Evidence) :
    review check_168518b7c9d2_39 e = outcome check_168518b7c9d2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_39.context = .yes ∧ e.party check_168518b7c9d2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_39.action = .yes ∧ qualification check_168518b7c9d2_39 e = .yes :=
  review_iff check_168518b7c9d2_39 e
example : tests check_168518b7c9d2_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第八条（节选）　外商投资企业工会组织具备《中华人民共和国民法通则》规定的法人条件的，依法取得社会团体法人资格，其合法权益不得侵犯。
适用语境与禁止行为
-/
def check_56290dbb403d_8 : Rule :=
  ⟨"外商投资企业工会组织具备《中华人民共和国民法通则》规定的法人条件的，依法取得社会团体法人资格", "其合法权益", "", "侵犯", .ban⟩
theorem rule_56290dbb403d_8 (e : Evidence) :
    review check_56290dbb403d_8 e = outcome check_56290dbb403d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_56290dbb403d_8.context = .yes ∧ e.party check_56290dbb403d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56290dbb403d_8.action = .yes ∧ qualification check_56290dbb403d_8 e = .yes :=
  review_iff check_56290dbb403d_8 e
example : tests check_56290dbb403d_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十二条（节选）　外商投资企业工会根据企业职工人数和工作需要可以设置专职人员。
适用语境与选择办理
-/
def check_56290dbb403d_12 : Rule :=
  ⟨"外商投资企业工会根据企业职工人数和工作需要", "外商投资企业工会根据企业职工人数和工作需要", "", "设置专职人员", .choice⟩
theorem rule_56290dbb403d_12 (e : Evidence) :
    review check_56290dbb403d_12 e = outcome check_56290dbb403d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_56290dbb403d_12.context = .yes ∧ e.party check_56290dbb403d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56290dbb403d_12.action = .yes ∧ qualification check_56290dbb403d_12 e = .yes :=
  review_iff check_56290dbb403d_12 e
example : tests check_56290dbb403d_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十六条（节选）　外商投资企业董事会、总经理办公会或者其他行政会议在研究决定本条例第十五条所列有关职工切身利益的事项时，企业应当通知工会代表列席会议，听取工会的意见。
适用语境与履行义务
-/
def check_56290dbb403d_16 : Rule :=
  ⟨"外商投资企业董事会、总经理办公会或者其他行政会议在研究决定本条例第十五条所列有关职工切身利益的事项时", "企业", "", "通知工会代表列席会议，听取工会的意见", .duty⟩
theorem rule_56290dbb403d_16 (e : Evidence) :
    review check_56290dbb403d_16 e = outcome check_56290dbb403d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_56290dbb403d_16.context = .yes ∧ e.party check_56290dbb403d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56290dbb403d_16.action = .yes ∧ qualification check_56290dbb403d_16 e = .yes :=
  review_iff check_56290dbb403d_16 e
example : tests check_56290dbb403d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三条（节选）　多元化解矛盾纠纷工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的工作体制，统筹优化资源配置，畅通诉求表达渠道，依法开展化解矛盾纠纷工作。
适用语境与履行义务
-/
def check_e482dc81a3c5_3 : Rule :=
  ⟨"多元化解矛盾纠纷工作", "多元化解矛盾纠纷工作", "", "坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的工作体制，统筹优化资源配置，畅通诉求表达渠道，依法开展化解矛盾纠纷工作", .duty⟩
theorem rule_e482dc81a3c5_3 (e : Evidence) :
    review check_e482dc81a3c5_3 e = outcome check_e482dc81a3c5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_3.context = .yes ∧ e.party check_e482dc81a3c5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_3.action = .yes ∧ qualification check_e482dc81a3c5_3 e = .yes :=
  review_iff check_e482dc81a3c5_3 e
example : tests check_e482dc81a3c5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位和其他组织等应当按照各自职责开展法治宣传教育，弘扬社会主义核心价值观，铸牢中华民族共同体意识，普及多元化解矛盾纠纷法律知识，培育理性表达诉求、就地解决矛盾纠纷、依法维护合法权益的社会氛围。
适用语境与履行义务
-/
def check_e482dc81a3c5_6 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织等", "国家机关、人民团体、企业事业单位和其他组织等", "", "按照各自职责开展法治宣传教育，弘扬社会主义核心价值观，铸牢中华民族共同体意识，普及多元化解矛盾纠纷法律知识，培育理性表达诉求、就地解决矛盾纠纷、依法维护合法权益的社会氛围", .duty⟩
theorem rule_e482dc81a3c5_6 (e : Evidence) :
    review check_e482dc81a3c5_6 e = outcome check_e482dc81a3c5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_6.context = .yes ∧ e.party check_e482dc81a3c5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_6.action = .yes ∧ qualification check_e482dc81a3c5_6 e = .yes :=
  review_iff check_e482dc81a3c5_6 e
example : tests check_e482dc81a3c5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会等依法设立的人民调解委员会应当健全调解工作制度，整合人民调解员、网格员、社会工作者、法律顾问、志愿者等基层力量，及时、就地化解矛盾纠纷。
适用语境与履行义务
-/
def check_e482dc81a3c5_15 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会等依法设立的人民调解委员会", "乡（镇）人民政府、街道办事处、村（居）民委员会等依法设立的人民调解委员会", "", "健全调解工作制度，整合人民调解员、网格员、社会工作者、法律顾问、志愿者等基层力量，及时、就地化解矛盾纠纷", .duty⟩
theorem rule_e482dc81a3c5_15 (e : Evidence) :
    review check_e482dc81a3c5_15 e = outcome check_e482dc81a3c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_15.context = .yes ∧ e.party check_e482dc81a3c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_15.action = .yes ∧ qualification check_e482dc81a3c5_15 e = .yes :=
  review_iff check_e482dc81a3c5_15 e
example : tests check_e482dc81a3c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十八条（节选）　化解矛盾纠纷责任主体应当引导当事人在法律、法规规定的范围内解决矛盾纠纷，鼓励当事人优先选择成本较低、利于修复关系的非诉讼方式解决矛盾纠纷。
适用语境与履行义务
-/
def check_e482dc81a3c5_28 : Rule :=
  ⟨"化解矛盾纠纷责任主体", "化解矛盾纠纷责任主体", "", "引导当事人在法律、法规规定的范围内解决矛盾纠纷，鼓励当事人优先选择成本较低、利于修复关系的非诉讼方式解决矛盾纠纷", .duty⟩
theorem rule_e482dc81a3c5_28 (e : Evidence) :
    review check_e482dc81a3c5_28 e = outcome check_e482dc81a3c5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_28.context = .yes ∧ e.party check_e482dc81a3c5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_28.action = .yes ∧ qualification check_e482dc81a3c5_28 e = .yes :=
  review_iff check_e482dc81a3c5_28 e
example : tests check_e482dc81a3c5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十四条（节选）　化解矛盾纠纷责任主体应当加强协调配合，通过委派、委托、邀请、移送等方式，推动程序衔接，促进矛盾纠纷化解。
适用语境与履行义务
-/
def check_e482dc81a3c5_34 : Rule :=
  ⟨"化解矛盾纠纷责任主体", "化解矛盾纠纷责任主体", "", "加强协调配合，通过委派、委托、邀请、移送等方式，推动程序衔接，促进矛盾纠纷化解", .duty⟩
theorem rule_e482dc81a3c5_34 (e : Evidence) :
    review check_e482dc81a3c5_34 e = outcome check_e482dc81a3c5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_34.context = .yes ∧ e.party check_e482dc81a3c5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_34.action = .yes ∧ qualification check_e482dc81a3c5_34 e = .yes :=
  review_iff check_e482dc81a3c5_34 e
example : tests check_e482dc81a3c5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十五条（节选）　各级负责统筹协调多元化解矛盾纠纷的机构可以邀请律师事务所、基层法律服务所、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解矛盾纠纷联席会议。
适用语境与选择办理
-/
def check_e482dc81a3c5_35 : Rule :=
  ⟨"各级负责统筹协调多元化解矛盾纠纷的机构", "各级负责统筹协调多元化解矛盾纠纷的机构", "", "邀请律师事务所、基层法律服务所、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解矛盾纠纷联席会议", .choice⟩
theorem rule_e482dc81a3c5_35 (e : Evidence) :
    review check_e482dc81a3c5_35 e = outcome check_e482dc81a3c5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_35.context = .yes ∧ e.party check_e482dc81a3c5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_35.action = .yes ∧ qualification check_e482dc81a3c5_35 e = .yes :=
  review_iff check_e482dc81a3c5_35 e
example : tests check_e482dc81a3c5_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十六条（节选）　各化解矛盾纠纷责任主体应当按照各自职责健全多元化解矛盾纠纷衔接与联动机制、信息共享机制，共同促进多元化解矛盾纠纷工作。
适用语境与履行义务
-/
def check_e482dc81a3c5_36 : Rule :=
  ⟨"各化解矛盾纠纷责任主体", "各化解矛盾纠纷责任主体", "", "按照各自职责健全多元化解矛盾纠纷衔接与联动机制、信息共享机制，共同促进多元化解矛盾纠纷工作", .duty⟩
theorem rule_e482dc81a3c5_36 (e : Evidence) :
    review check_e482dc81a3c5_36 e = outcome check_e482dc81a3c5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_36.context = .yes ∧ e.party check_e482dc81a3c5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_36.action = .yes ∧ qualification check_e482dc81a3c5_36 e = .yes :=
  review_iff check_e482dc81a3c5_36 e
example : tests check_e482dc81a3c5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十八条（节选）　对达成的调解协议，双方当事人可以依法共同向有管辖权的人民法院申请司法确认。
限定方式与选择办理
-/
def check_e482dc81a3c5_38 : Rule :=
  ⟨"对达成的调解协议", "双方当事人", "依法", "共同向有管辖权的人民法院申请司法确认", .choice⟩
theorem rule_e482dc81a3c5_38 (e : Evidence) :
    review check_e482dc81a3c5_38 e = outcome check_e482dc81a3c5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_38.context = .yes ∧ e.party check_e482dc81a3c5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_38.action = .yes ∧ qualification check_e482dc81a3c5_38 e = .yes :=
  review_iff check_e482dc81a3c5_38 e
example : tests check_e482dc81a3c5_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四条（节选）　大数据发展应当坚持统筹规划、创新引领、互联互通、共享开放、数据赋能、融合发展、安全规范的原则。
适用语境与履行义务
-/
def check_78b8edc354ce_4 : Rule :=
  ⟨"大数据发展", "大数据发展", "", "坚持统筹规划、创新引领、互联互通、共享开放、数据赋能、融合发展、安全规范的原则", .duty⟩
theorem rule_78b8edc354ce_4 (e : Evidence) :
    review check_78b8edc354ce_4 e = outcome check_78b8edc354ce_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_4.context = .yes ∧ e.party check_78b8edc354ce_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_4.action = .yes ∧ qualification check_78b8edc354ce_4 e = .yes :=
  review_iff check_78b8edc354ce_4 e
example : tests check_78b8edc354ce_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十一条（节选）　自治区人民政府应当加快推进数字政府建设，深化数据在经济调节、市场监管、社会管理、公共服务、生态环境保护中的应用，建立和完善数据使用管理的制度规则，创新政府决策、监督管理及服务模式，实现决策科学化、治理精准化、服务高效化。
适用语境与履行义务
-/
def check_78b8edc354ce_61 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "加快推进数字政府建设，深化数据在经济调节、市场监管、社会管理、公共服务、生态环境保护中的应用，建立和完善数据使用管理的制度规则，创新政府决策、监督管理及服务模式，实现决策科学化、治理精准化、服务高效化", .duty⟩
theorem rule_78b8edc354ce_61 (e : Evidence) :
    review check_78b8edc354ce_61 e = outcome check_78b8edc354ce_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_61.context = .yes ∧ e.party check_78b8edc354ce_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_61.action = .yes ∧ qualification check_78b8edc354ce_61 e = .yes :=
  review_iff check_78b8edc354ce_61 e
example : tests check_78b8edc354ce_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，统筹发展和安全，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_5a84430c13b4_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，统筹发展和安全，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_5a84430c13b4_3 (e : Evidence) :
    review check_5a84430c13b4_3 e = outcome check_5a84430c13b4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_3.context = .yes ∧ e.party check_5a84430c13b4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_3.action = .yes ∧ qualification check_5a84430c13b4_3 e = .yes :=
  review_iff check_5a84430c13b4_3 e
example : tests check_5a84430c13b4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四条（节选）　生产经营单位是本单位安全生产的责任主体，应当遵守有关安全生产的法律、法规，加强安全生产管理，接受政府监管和社会监督，提高安全生产水平，确保安全生产。
适用语境与履行义务
-/
def check_5a84430c13b4_4 : Rule :=
  ⟨"生产经营单位是本单位安全生产的责任主体", "生产经营单位是本单位安全生产的责任主体", "", "遵守有关安全生产的法律、法规，加强安全生产管理，接受政府监管和社会监督，提高安全生产水平，确保安全生产", .duty⟩
theorem rule_5a84430c13b4_4 (e : Evidence) :
    review check_5a84430c13b4_4 e = outcome check_5a84430c13b4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_4.context = .yes ∧ e.party check_5a84430c13b4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_4.action = .yes ∧ qualification check_5a84430c13b4_4 e = .yes :=
  review_iff check_5a84430c13b4_4 e
example : tests check_5a84430c13b4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五条（节选）　县级以上人民政府应当加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促有关部门依法履行安全生产监督管理职责。
适用语境与履行义务
-/
def check_5a84430c13b4_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促有关部门依法履行安全生产监督管理职责", .duty⟩
theorem rule_5a84430c13b4_5 (e : Evidence) :
    review check_5a84430c13b4_5 e = outcome check_5a84430c13b4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_5.context = .yes ∧ e.party check_5a84430c13b4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_5.action = .yes ∧ qualification check_5a84430c13b4_5 e = .yes :=
  review_iff check_5a84430c13b4_5 e
example : tests check_5a84430c13b4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第六条（节选）　县级以上人民政府应当根据国民经济和社会发展规划，制定并组织实施安全生产规划。
适用语境与履行义务
-/
def check_5a84430c13b4_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据国民经济和社会发展规划，制定并组织实施安全生产规划", .duty⟩
theorem rule_5a84430c13b4_6 (e : Evidence) :
    review check_5a84430c13b4_6 e = outcome check_5a84430c13b4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_6.context = .yes ∧ e.party check_5a84430c13b4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_6.action = .yes ∧ qualification check_5a84430c13b4_6 e = .yes :=
  review_iff check_5a84430c13b4_6 e
example : tests check_5a84430c13b4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第七条（节选）　安全生产委员会可以根据本行政区域内重点行业、领域特点，设立安全生产专业委员会，负责指导协调重点行业、领域安全生产工作。
适用语境与选择办理
-/
def check_5a84430c13b4_7 : Rule :=
  ⟨"安全生产委员会", "安全生产委员会", "", "根据本行政区域内重点行业、领域特点，设立安全生产专业委员会，负责指导协调重点行业、领域安全生产工作", .choice⟩
theorem rule_5a84430c13b4_7 (e : Evidence) :
    review check_5a84430c13b4_7 e = outcome check_5a84430c13b4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_7.context = .yes ∧ e.party check_5a84430c13b4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_7.action = .yes ∧ qualification check_5a84430c13b4_7 e = .yes :=
  review_iff check_5a84430c13b4_7 e
example : tests check_5a84430c13b4_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十一条（节选）　生产经营单位应当加强本单位安全宣传教育培训工作，保证从业人员具备必要的安全生产知识和操作技能。
适用语境与履行义务
-/
def check_5a84430c13b4_11 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "加强本单位安全宣传教育培训工作，保证从业人员具备必要的安全生产知识和操作技能", .duty⟩
theorem rule_5a84430c13b4_11 (e : Evidence) :
    review check_5a84430c13b4_11 e = outcome check_5a84430c13b4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_11.context = .yes ∧ e.party check_5a84430c13b4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_11.action = .yes ∧ qualification check_5a84430c13b4_11 e = .yes :=
  review_iff check_5a84430c13b4_11 e
example : tests check_5a84430c13b4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当鼓励安全生产科学技术研究，支持有利于提高安全生产技术水平的新工艺、新技术、新材料、新设备的推广应用，扶持技术含量高、社会效益好的安全生产科技项目，提高安全生产水平。
适用语境与履行义务
-/
def check_5a84430c13b4_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "鼓励安全生产科学技术研究，支持有利于提高安全生产技术水平的新工艺、新技术、新材料、新设备的推广应用，扶持技术含量高、社会效益好的安全生产科技项目，提高安全生产水平", .duty⟩
theorem rule_5a84430c13b4_12 (e : Evidence) :
    review check_5a84430c13b4_12 e = outcome check_5a84430c13b4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_12.context = .yes ∧ e.party check_5a84430c13b4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_12.action = .yes ∧ qualification check_5a84430c13b4_12 e = .yes :=
  review_iff check_5a84430c13b4_12 e
example : tests check_5a84430c13b4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十五条（节选）　小型企业、微型企业、个体工商户等规模较小的生产经营单位，可以根据本单位实际，制定综合性的安全生产规章制度。
适用语境与选择办理
-/
def check_5a84430c13b4_15 : Rule :=
  ⟨"小型企业、微型企业、个体工商户等规模较小的生产经营单位", "小型企业、微型企业、个体工商户等规模较小的生产经营单位", "", "根据本单位实际，制定综合性的安全生产规章制度", .choice⟩
theorem rule_5a84430c13b4_15 (e : Evidence) :
    review check_5a84430c13b4_15 e = outcome check_5a84430c13b4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_15.context = .yes ∧ e.party check_5a84430c13b4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_15.action = .yes ∧ qualification check_5a84430c13b4_15 e = .yes :=
  review_iff check_5a84430c13b4_15 e
example : tests check_5a84430c13b4_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十六条（节选）　生产经营单位应当建立健全从主要负责人到一线从业人员的全员安全生产责任制，并向本单位全体从业人员公示。
适用语境与履行义务
-/
def check_5a84430c13b4_16 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "建立健全从主要负责人到一线从业人员的全员安全生产责任制，并向本单位全体从业人员公示", .duty⟩
theorem rule_5a84430c13b4_16 (e : Evidence) :
    review check_5a84430c13b4_16 e = outcome check_5a84430c13b4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_16.context = .yes ∧ e.party check_5a84430c13b4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_16.action = .yes ∧ qualification check_5a84430c13b4_16 e = .yes :=
  review_iff check_5a84430c13b4_16 e
example : tests check_5a84430c13b4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十条（节选）　自治区负有安全生产监督管理职责的部门应当按照分类分级的要求，协调培训和考核计划，避免重复培训和考核。
适用语境与履行义务
-/
def check_5a84430c13b4_20 : Rule :=
  ⟨"自治区负有安全生产监督管理职责的部门", "自治区负有安全生产监督管理职责的部门", "", "按照分类分级的要求，协调培训和考核计划，避免重复培训和考核", .duty⟩
theorem rule_5a84430c13b4_20 (e : Evidence) :
    review check_5a84430c13b4_20 e = outcome check_5a84430c13b4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_20.context = .yes ∧ e.party check_5a84430c13b4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_20.action = .yes ∧ qualification check_5a84430c13b4_20 e = .yes :=
  review_iff check_5a84430c13b4_20 e
example : tests check_5a84430c13b4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十四条（节选）　生产经营单位应当加强安全生产信息化建设。
适用语境与履行义务
-/
def check_5a84430c13b4_24 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "加强安全生产信息化建设", .duty⟩
theorem rule_5a84430c13b4_24 (e : Evidence) :
    review check_5a84430c13b4_24 e = outcome check_5a84430c13b4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_24.context = .yes ∧ e.party check_5a84430c13b4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_24.action = .yes ∧ qualification check_5a84430c13b4_24 e = .yes :=
  review_iff check_5a84430c13b4_24 e
example : tests check_5a84430c13b4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十一条（节选）　负有安全生产监督管理责任的部门应当加强对生产经营单位复工复产的风险提示和指导监督。
适用语境与履行义务
-/
def check_5a84430c13b4_31 : Rule :=
  ⟨"负有安全生产监督管理责任的部门", "负有安全生产监督管理责任的部门", "", "加强对生产经营单位复工复产的风险提示和指导监督", .duty⟩
theorem rule_5a84430c13b4_31 (e : Evidence) :
    review check_5a84430c13b4_31 e = outcome check_5a84430c13b4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_31.context = .yes ∧ e.party check_5a84430c13b4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_31.action = .yes ∧ qualification check_5a84430c13b4_31 e = .yes :=
  review_iff check_5a84430c13b4_31 e
example : tests check_5a84430c13b4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十三条（节选）　生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位的，应当对承包单位、承租单位的安全生产条件或者相应资质进行审查，与其签订安全生产管理协议或者在承包合同、租赁合同中明确约定各自的安全生产管理事项和义务。
适用语境与履行义务
-/
def check_5a84430c13b4_33 : Rule :=
  ⟨"生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位的", "生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位的", "", "对承包单位、承租单位的安全生产条件或者相应资质进行审查，与其签订安全生产管理协议或者在承包合同、租赁合同中明确约定各自的安全生产管理事项和义务", .duty⟩
theorem rule_5a84430c13b4_33 (e : Evidence) :
    review check_5a84430c13b4_33 e = outcome check_5a84430c13b4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_33.context = .yes ∧ e.party check_5a84430c13b4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_33.action = .yes ∧ qualification check_5a84430c13b4_33 e = .yes :=
  review_iff check_5a84430c13b4_33 e
example : tests check_5a84430c13b4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十七条（节选）　县级以上人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单并向社会公布，接受社会监督。
适用语境与履行义务
-/
def check_5a84430c13b4_37 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单并向社会公布，接受社会监督", .duty⟩
theorem rule_5a84430c13b4_37 (e : Evidence) :
    review check_5a84430c13b4_37 e = outcome check_5a84430c13b4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_37.context = .yes ∧ e.party check_5a84430c13b4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_37.action = .yes ∧ qualification check_5a84430c13b4_37 e = .yes :=
  review_iff check_5a84430c13b4_37 e
example : tests check_5a84430c13b4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十二条（节选）　负有安全生产监督管理职责的部门接到报告后，应当及时予以处理。
限定方式与履行义务
-/
def check_5a84430c13b4_42 : Rule :=
  ⟨"负有安全生产监督管理职责的部门接到报告后", "负有安全生产监督管理职责的部门接到报告后", "及时", "予以处理", .duty⟩
theorem rule_5a84430c13b4_42 (e : Evidence) :
    review check_5a84430c13b4_42 e = outcome check_5a84430c13b4_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_42.context = .yes ∧ e.party check_5a84430c13b4_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_42.action = .yes ∧ qualification check_5a84430c13b4_42 e = .yes :=
  review_iff check_5a84430c13b4_42 e
example : tests check_5a84430c13b4_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十三条（节选）　安全生产委员会应当加强对年度监督检查计划的统筹协调。
适用语境与履行义务
-/
def check_5a84430c13b4_43 : Rule :=
  ⟨"安全生产委员会", "安全生产委员会", "", "加强对年度监督检查计划的统筹协调", .duty⟩
theorem rule_5a84430c13b4_43 (e : Evidence) :
    review check_5a84430c13b4_43 e = outcome check_5a84430c13b4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_43.context = .yes ∧ e.party check_5a84430c13b4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_43.action = .yes ∧ qualification check_5a84430c13b4_43 e = .yes :=
  review_iff check_5a84430c13b4_43 e
example : tests check_5a84430c13b4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十九条（节选）　负有安全生产监督管理职责的部门可以结合实际建立健全安全生产专家队伍和服务机制，通过委托专家、购买服务等方式为安全生产提供技术支撑和咨询服务。
适用语境与选择办理
-/
def check_5a84430c13b4_49 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "结合实际建立健全安全生产专家队伍和服务机制，通过委托专家、购买服务等方式为安全生产提供技术支撑和咨询服务", .choice⟩
theorem rule_5a84430c13b4_49 (e : Evidence) :
    review check_5a84430c13b4_49 e = outcome check_5a84430c13b4_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_49.context = .yes ∧ e.party check_5a84430c13b4_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_49.action = .yes ∧ qualification check_5a84430c13b4_49 e = .yes :=
  review_iff check_5a84430c13b4_49 e
example : tests check_5a84430c13b4_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第八条（节选）　特殊教育学校、班级应当建设和配备适应残疾儿童、少年学习、康复、生活的场所和设施。
适用语境与履行义务
-/
def check_ef1d1c65a24d_8 : Rule :=
  ⟨"特殊教育学校、班级", "特殊教育学校、班级", "", "建设和配备适应残疾儿童、少年学习、康复、生活的场所和设施", .duty⟩
theorem rule_ef1d1c65a24d_8 (e : Evidence) :
    review check_ef1d1c65a24d_8 e = outcome check_ef1d1c65a24d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef1d1c65a24d_8.context = .yes ∧ e.party check_ef1d1c65a24d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef1d1c65a24d_8.action = .yes ∧ qualification check_ef1d1c65a24d_8 e = .yes :=
  review_iff check_ef1d1c65a24d_8 e
example : tests check_ef1d1c65a24d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三十条（节选）　自治区鼓励经济发达地区支援经济欠发达地区实施义务教育，各级人民政府有关部门和各级各类学校应当组织开展对口支教活动，大中城市义务教育阶段学校对口支援贫困地区义务教育阶段学校。
适用语境与履行义务
-/
def check_ef1d1c65a24d_30 : Rule :=
  ⟨"自治区鼓励经济发达地区支援经济欠发达地区实施义务教育", "各级人民政府有关部门和各级各类学校", "", "组织开展对口支教活动，大中城市义务教育阶段学校对口支援贫困地区义务教育阶段学校", .duty⟩
theorem rule_ef1d1c65a24d_30 (e : Evidence) :
    review check_ef1d1c65a24d_30 e = outcome check_ef1d1c65a24d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef1d1c65a24d_30.context = .yes ∧ e.party check_ef1d1c65a24d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef1d1c65a24d_30.action = .yes ∧ qualification check_ef1d1c65a24d_30 e = .yes :=
  review_iff check_ef1d1c65a24d_30 e
example : tests check_ef1d1c65a24d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第八条（节选）　议案应当有案由、案据、方案。
适用语境与履行义务
-/
def check_ffa403c61c12_8 : Rule :=
  ⟨"议案", "议案", "", "有案由、案据、方案", .duty⟩
theorem rule_ffa403c61c12_8 (e : Evidence) :
    review check_ffa403c61c12_8 e = outcome check_ffa403c61c12_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffa403c61c12_8.context = .yes ∧ e.party check_ffa403c61c12_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffa403c61c12_8.action = .yes ∧ qualification check_ffa403c61c12_8 e = .yes :=
  review_iff check_ffa403c61c12_8 e
example : tests check_ffa403c61c12_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十九条（节选）　县级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动。
适用语境与选择办理
-/
def check_ffa403c61c12_19 : Rule :=
  ⟨"县级人民代表大会代表", "县级人民代表大会代表", "", "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动", .choice⟩
theorem rule_ffa403c61c12_19 (e : Evidence) :
    review check_ffa403c61c12_19 e = outcome check_ffa403c61c12_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffa403c61c12_19.context = .yes ∧ e.party check_ffa403c61c12_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffa403c61c12_19.action = .yes ∧ qualification check_ffa403c61c12_19 e = .yes :=
  review_iff check_ffa403c61c12_19 e
example : tests check_ffa403c61c12_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十条（节选）　一切组织和个人都不得压制、打击报复。
适用语境与禁止行为
-/
def check_ffa403c61c12_20 : Rule :=
  ⟨"一切组织和个人都", "一切组织和个人都", "", "压制、打击报复", .ban⟩
theorem rule_ffa403c61c12_20 (e : Evidence) :
    review check_ffa403c61c12_20 e = outcome check_ffa403c61c12_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffa403c61c12_20.context = .yes ∧ e.party check_ffa403c61c12_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffa403c61c12_20.action = .yes ∧ qualification check_ffa403c61c12_20 e = .yes :=
  review_iff check_ffa403c61c12_20 e
example : tests check_ffa403c61c12_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十五条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
适用语境与履行义务
-/
def check_ffa403c61c12_25 : Rule :=
  ⟨"少数民族代表执行代表职务时", "有关部门", "", "在语言文字、生活习惯等方面给予必要的帮助和照顾", .duty⟩
theorem rule_ffa403c61c12_25 (e : Evidence) :
    review check_ffa403c61c12_25 e = outcome check_ffa403c61c12_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffa403c61c12_25.context = .yes ∧ e.party check_ffa403c61c12_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffa403c61c12_25.action = .yes ∧ qualification check_ffa403c61c12_25 e = .yes :=
  review_iff check_ffa403c61c12_25 e
example : tests check_ffa403c61c12_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第五条（节选）　对依法批准的公路建设用地，县级以上人民政府应当在公路建设开工前核发建设用地批准书，竣工验收合格后核发土地使用权证书。
适用语境与履行义务
-/
def check_88f858509487_5 : Rule :=
  ⟨"对依法批准的公路建设用地", "县级以上人民政府", "", "在公路建设开工前核发建设用地批准书，竣工验收合格后核发土地使用权证书", .duty⟩
theorem rule_88f858509487_5 (e : Evidence) :
    review check_88f858509487_5 e = outcome check_88f858509487_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_5.context = .yes ∧ e.party check_88f858509487_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_5.action = .yes ∧ qualification check_88f858509487_5 e = .yes :=
  review_iff check_88f858509487_5 e
example : tests check_88f858509487_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十三条（节选）　正在建设或者已立项即将开工的公路，公路管理机构应当予以公告，依法实施路政管理。
适用语境与履行义务
-/
def check_88f858509487_13 : Rule :=
  ⟨"正在建设或者已立项即将开工的公路", "公路管理机构", "", "予以公告，依法实施路政管理", .duty⟩
theorem rule_88f858509487_13 (e : Evidence) :
    review check_88f858509487_13 e = outcome check_88f858509487_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_13.context = .yes ∧ e.party check_88f858509487_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_13.action = .yes ∧ qualification check_88f858509487_13 e = .yes :=
  review_iff check_88f858509487_13 e
example : tests check_88f858509487_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十八条（节选）　试运营的收费公路必须在国家规定的期限内申请竣工验收。
适用语境与履行义务
-/
def check_88f858509487_28 : Rule :=
  ⟨"试运营的收费公路", "试运营的收费公路", "", "在国家规定的期限内申请竣工验收", .duty⟩
theorem rule_88f858509487_28 (e : Evidence) :
    review check_88f858509487_28 e = outcome check_88f858509487_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_28.context = .yes ∧ e.party check_88f858509487_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_28.action = .yes ∧ qualification check_88f858509487_28 e = .yes :=
  review_iff check_88f858509487_28 e
example : tests check_88f858509487_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十条（节选）　对公路及其附属设施造成较大损害的车辆，必须立即停车，保护现场，报告公路管理机构，接受公路管理机构的调查、处理后方得驶离。
适用语境与履行义务
-/
def check_88f858509487_30 : Rule :=
  ⟨"对公路及其附属设施造成较大损害的车辆", "对公路及其附属设施造成较大损害的车辆", "", "立即停车，保护现场，报告公路管理机构，接受公路管理机构的调查、处理后方得驶离", .duty⟩
theorem rule_88f858509487_30 (e : Evidence) :
    review check_88f858509487_30 e = outcome check_88f858509487_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_30.context = .yes ∧ e.party check_88f858509487_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_30.action = .yes ∧ qualification check_88f858509487_30 e = .yes :=
  review_iff check_88f858509487_30 e
example : tests check_88f858509487_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十条（节选）　农业技术推广机构开展经营服务活动的收益应当主要用于发展农业技术推广事业。
适用语境与履行义务
-/
def check_6397d64f1279_20 : Rule :=
  ⟨"农业技术推广机构开展经营服务活动的收益", "农业技术推广机构开展经营服务活动的收益", "", "主要用于发展农业技术推广事业", .duty⟩
theorem rule_6397d64f1279_20 (e : Evidence) :
    review check_6397d64f1279_20 e = outcome check_6397d64f1279_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6397d64f1279_20.context = .yes ∧ e.party check_6397d64f1279_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6397d64f1279_20.action = .yes ∧ qualification check_6397d64f1279_20 e = .yes :=
  review_iff check_6397d64f1279_20 e
example : tests check_6397d64f1279_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第六条（节选）　台湾同胞投资者委托亲友作为其投资代理人时，代理人应当持有具有法律效力的委托书。
适用语境与履行义务
-/
def check_60290c8d1d1c_6 : Rule :=
  ⟨"台湾同胞投资者委托亲友作为其投资代理人时", "代理人", "", "持有具有法律效力的委托书", .duty⟩
theorem rule_60290c8d1d1c_6 (e : Evidence) :
    review check_60290c8d1d1c_6 e = outcome check_60290c8d1d1c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_60290c8d1d1c_6.context = .yes ∧ e.party check_60290c8d1d1c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60290c8d1d1c_6.action = .yes ∧ qualification check_60290c8d1d1c_6 e = .yes :=
  review_iff check_60290c8d1d1c_6 e
example : tests check_60290c8d1d1c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十四条（节选）　台湾同胞投资者可以依法取得土地使用权。
限定方式与选择办理
-/
def check_60290c8d1d1c_14 : Rule :=
  ⟨"台湾同胞投资者", "台湾同胞投资者", "依法", "取得土地使用权", .choice⟩
theorem rule_60290c8d1d1c_14 (e : Evidence) :
    review check_60290c8d1d1c_14 e = outcome check_60290c8d1d1c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_60290c8d1d1c_14.context = .yes ∧ e.party check_60290c8d1d1c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60290c8d1d1c_14.action = .yes ∧ qualification check_60290c8d1d1c_14 e = .yes :=
  review_iff check_60290c8d1d1c_14 e
example : tests check_60290c8d1d1c_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
