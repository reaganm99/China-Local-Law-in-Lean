import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十七条（节选）　学校、办学单位和教育行政主管部门应当经常检查校舍，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ad3348aae31_17 : Rule :=
  ⟨"本条适用范围与共同条件", "学校、办学单位和教育行政主管部门", "", "经常检查校舍", .duty⟩
theorem rule_4ad3348aae31_17 (e : Evidence) :
    review check_4ad3348aae31_17 e = outcome check_4ad3348aae31_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ad3348aae31_17.context = .yes ∧ e.party check_4ad3348aae31_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ad3348aae31_17.action = .yes ∧ qualification check_4ad3348aae31_17 e = .yes :=
  review_iff check_4ad3348aae31_17 e
example : tests check_4ad3348aae31_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十七条（节选）　乡镇人民代表大会设主席，并可以设副主席一人至二人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a51a5bc3d4f_27 : Rule :=
  ⟨"乡镇人民代表大会设主席，并", "本分句依上下文确定的适用主体", "", "设副主席一人至二人", .choice⟩
theorem rule_3a51a5bc3d4f_27 (e : Evidence) :
    review check_3a51a5bc3d4f_27 e = outcome check_3a51a5bc3d4f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a51a5bc3d4f_27.context = .yes ∧ e.party check_3a51a5bc3d4f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a51a5bc3d4f_27.action = .yes ∧ qualification check_3a51a5bc3d4f_27 e = .yes :=
  review_iff check_3a51a5bc3d4f_27 e
example : tests check_3a51a5bc3d4f_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十八条（节选）　代表参加本级人民代表大会表决，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2b4f1052571_18 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_b2b4f1052571_18 (e : Evidence) :
    review check_b2b4f1052571_18 e = outcome check_b2b4f1052571_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_18.context = .yes ∧ e.party check_b2b4f1052571_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_18.action = .yes ∧ qualification check_b2b4f1052571_18 e = .yes :=
  review_iff check_b2b4f1052571_18 e
example : tests check_b2b4f1052571_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十三条（节选）　专门委员会或者常务委员会办事机构、工作机构应当将视察、专题调查研究中发现的问题以及各方面对该项工作的意见汇总，交由报告机关研究处理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_221747cf4789_13 : Rule :=
  ⟨"本条适用范围与共同条件", "专门委员会或者常务委员会办事机构、工作机构", "", "将视察、专题调查研究中发现的问题以及各方面对该项工作的意见汇总，交由报告机关研究处理", .duty⟩
theorem rule_221747cf4789_13 (e : Evidence) :
    review check_221747cf4789_13 e = outcome check_221747cf4789_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_221747cf4789_13.context = .yes ∧ e.party check_221747cf4789_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_221747cf4789_13.action = .yes ∧ qualification check_221747cf4789_13 e = .yes :=
  review_iff check_221747cf4789_13 e
example : tests check_221747cf4789_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十二条（节选）　资格预审文件、招标文件可以无偿发放，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cea0dbc5abea_32 : Rule :=
  ⟨"本条适用范围与共同条件", "资格预审文件、招标文件", "", "无偿发放", .choice⟩
theorem rule_cea0dbc5abea_32 (e : Evidence) :
    review check_cea0dbc5abea_32 e = outcome check_cea0dbc5abea_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0dbc5abea_32.context = .yes ∧ e.party check_cea0dbc5abea_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0dbc5abea_32.action = .yes ∧ qualification check_cea0dbc5abea_32 e = .yes :=
  review_iff check_cea0dbc5abea_32 e
example : tests check_cea0dbc5abea_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十二条（节选）　驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但应当通过多种形式参与和支持农村社区建设,并遵守有关村规民约。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30bb1f1dd100_42 : Rule :=
  ⟨"驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但", "本分句依上下文确定的适用主体", "", "通过多种形式参与和支持农村社区建设,并遵守有关村规民约", .duty⟩
theorem rule_30bb1f1dd100_42 (e : Evidence) :
    review check_30bb1f1dd100_42 e = outcome check_30bb1f1dd100_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_30bb1f1dd100_42.context = .yes ∧ e.party check_30bb1f1dd100_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30bb1f1dd100_42.action = .yes ∧ qualification check_30bb1f1dd100_42 e = .yes :=
  review_iff check_30bb1f1dd100_42 e
example : tests check_30bb1f1dd100_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十五条（节选）　县级以上人民政府及有关部门制定和实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施，应当平等对待民营经济组织，保证同等条件下惠企政策一致、市场机会均等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5824505e4a11_15 : Rule :=
  ⟨"县级以上人民政府及有关部门制定和实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施，", "本分句依上下文确定的适用主体", "", "平等对待民营经济组织，保证同等条件下惠企政策一致、市场机会均等", .duty⟩
theorem rule_5824505e4a11_15 (e : Evidence) :
    review check_5824505e4a11_15 e = outcome check_5824505e4a11_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5824505e4a11_15.context = .yes ∧ e.party check_5824505e4a11_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5824505e4a11_15.action = .yes ∧ qualification check_5824505e4a11_15 e = .yes :=
  review_iff check_5824505e4a11_15 e
example : tests check_5824505e4a11_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第八条（节选）　公民可以参加所在单位或者村民委员会、居民委员会组织的献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ab29e1352fde_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "参加所在单位或者村民委员会、居民委员会组织的献血", .choice⟩
theorem rule_ab29e1352fde_8 (e : Evidence) :
    review check_ab29e1352fde_8 e = outcome check_ab29e1352fde_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_8.context = .yes ∧ e.party check_ab29e1352fde_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_8.action = .yes ∧ qualification check_ab29e1352fde_8 e = .yes :=
  review_iff check_ab29e1352fde_8 e
example : tests check_ab29e1352fde_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六条（节选）　单位和个人对于违反道路交通安全法律、法规的行为，有权劝阻或者向公安机关交通管理部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4eb0b0ee6bd_6 : Rule :=
  ⟨"单位和个人对于违反道路交通安全法律、法规的行为，", "本分句依上下文确定的适用主体", "", "劝阻或者向公安机关交通管理部门举报", .right⟩
theorem rule_d4eb0b0ee6bd_6 (e : Evidence) :
    review check_d4eb0b0ee6bd_6 e = outcome check_d4eb0b0ee6bd_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_6.context = .yes ∧ e.party check_d4eb0b0ee6bd_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_6.action = .yes ∧ qualification check_d4eb0b0ee6bd_6 e = .yes :=
  review_iff check_d4eb0b0ee6bd_6 e
example : tests check_d4eb0b0ee6bd_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十三条（节选）　高速公路管理机构和经营单位应当保障前款规定的设施和装置的正常使用，及时发布路况运行信息和交通管制信息。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4eb0b0ee6bd_53 : Rule :=
  ⟨"本条适用范围与共同条件", "高速公路管理机构和经营单位", "", "保障前款规定的设施和装置的正常使用，及时发布路况运行信息和交通管制信息", .duty⟩
theorem rule_d4eb0b0ee6bd_53 (e : Evidence) :
    review check_d4eb0b0ee6bd_53 e = outcome check_d4eb0b0ee6bd_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_53.context = .yes ∧ e.party check_d4eb0b0ee6bd_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_53.action = .yes ∧ qualification check_d4eb0b0ee6bd_53 e = .yes :=
  review_iff check_d4eb0b0ee6bd_53 e
example : tests check_d4eb0b0ee6bd_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十六条（节选）　任何组织或者个人发现可能危害未成年人身心健康、诱发未成年人违法犯罪的情况，有权向有关部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_77f92a76a749_36 : Rule :=
  ⟨"任何组织或者个人发现可能危害未成年人身心健康、诱发未成年人违法犯罪的情况，", "本分句依上下文确定的适用主体", "", "向有关部门举报", .right⟩
theorem rule_77f92a76a749_36 (e : Evidence) :
    review check_77f92a76a749_36 e = outcome check_77f92a76a749_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_36.context = .yes ∧ e.party check_77f92a76a749_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_36.action = .yes ∧ qualification check_77f92a76a749_36 e = .yes :=
  review_iff check_77f92a76a749_36 e
example : tests check_77f92a76a749_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十一条（节选）　人民法院、人民检察院、公安机关、国家安全机关、司法行政部门、仲裁机构应当在各自职责范围内依法保障律师知情权、申请权、申诉权，以及会见、阅卷、收集证据和发问、质证、辩论等方面的执业权利，为律师执业提供便利条件，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_90dd1051502b_31 : Rule :=
  ⟨"本条适用范围与共同条件", "人民法院、人民检察院、公安机关、国家安全机关、司法行政部门、仲裁机构", "", "在各自职责范围内依法保障律师知情权、申请权、申诉权，以及会见、阅卷、收集证据和发问、质证、辩论等方面的执业权利，为律师执业提供便利条件", .duty⟩
theorem rule_90dd1051502b_31 (e : Evidence) :
    review check_90dd1051502b_31 e = outcome check_90dd1051502b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd1051502b_31.context = .yes ∧ e.party check_90dd1051502b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd1051502b_31.action = .yes ∧ qualification check_90dd1051502b_31 e = .yes :=
  review_iff check_90dd1051502b_31 e
example : tests check_90dd1051502b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十三条（节选）　工程质量检测机构应当对其出具的民用建筑节能和绿色建筑相关检测数据以及检测报告的真实性和准确性负责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60dc079f50f2_23 : Rule :=
  ⟨"本条适用范围与共同条件", "工程质量检测机构", "", "对其出具的民用建筑节能和绿色建筑相关检测数据以及检测报告的真实性和准确性负责", .duty⟩
theorem rule_60dc079f50f2_23 (e : Evidence) :
    review check_60dc079f50f2_23 e = outcome check_60dc079f50f2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dc079f50f2_23.context = .yes ∧ e.party check_60dc079f50f2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dc079f50f2_23.action = .yes ∧ qualification check_60dc079f50f2_23 e = .yes :=
  review_iff check_60dc079f50f2_23 e
example : tests check_60dc079f50f2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十七条（节选）　经营者销售保健用品时，其对产品功效的介绍应当以省市场监督管理部门核准的说明书为准，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79513a30ca8f_37 : Rule :=
  ⟨"经营者销售保健用品时，其对产品功效的介绍", "本分句依上下文确定的适用主体", "", "以省市场监督管理部门核准的说明书为准", .duty⟩
theorem rule_79513a30ca8f_37 (e : Evidence) :
    review check_79513a30ca8f_37 e = outcome check_79513a30ca8f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_37.context = .yes ∧ e.party check_79513a30ca8f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_37.action = .yes ∧ qualification check_79513a30ca8f_37 e = .yes :=
  review_iff check_79513a30ca8f_37 e
example : tests check_79513a30ca8f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十二条（节选）　特种设备检验检测机构和检验检测人员利用检验检测工作故意刁难特种设备生产、使用单位的，特种设备生产、使用单位有权向特种设备安全监督管理部门投诉，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d63188a0bfd_32 : Rule :=
  ⟨"特种设备检验检测机构和检验检测人员利用检验检测工作故意刁难特种设备生产、使用单位的", "特种设备生产、使用单位", "", "向特种设备安全监督管理部门投诉", .right⟩
theorem rule_0d63188a0bfd_32 (e : Evidence) :
    review check_0d63188a0bfd_32 e = outcome check_0d63188a0bfd_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d63188a0bfd_32.context = .yes ∧ e.party check_0d63188a0bfd_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d63188a0bfd_32.action = .yes ∧ qualification check_0d63188a0bfd_32 e = .yes :=
  review_iff check_0d63188a0bfd_32 e
example : tests check_0d63188a0bfd_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十四条（节选）　边远和交通不便的农村地区，可以设置仅限于向所在乡镇以及周边未设屠宰场点的乡镇供应牲畜产品的小型牲畜屠宰场点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68a00af2e0b4_14 : Rule :=
  ⟨"边远和交通不便的农村地区，", "本分句依上下文确定的适用主体", "", "设置仅限于向所在乡镇以及周边未设屠宰场点的乡镇供应牲畜产品的小型牲畜屠宰场点", .choice⟩
theorem rule_68a00af2e0b4_14 (e : Evidence) :
    review check_68a00af2e0b4_14 e = outcome check_68a00af2e0b4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a00af2e0b4_14.context = .yes ∧ e.party check_68a00af2e0b4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a00af2e0b4_14.action = .yes ∧ qualification check_68a00af2e0b4_14 e = .yes :=
  review_iff check_68a00af2e0b4_14 e
example : tests check_68a00af2e0b4_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十三条（节选）　畜禽定点屠宰厂（场）销售分割包装未经熟制的肉品，应当具有肉品品质检验合格标志。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68a00af2e0b4_23 : Rule :=
  ⟨"畜禽定点屠宰厂（场）销售分割包装未经熟制的肉品，", "本分句依上下文确定的适用主体", "", "具有肉品品质检验合格标志", .duty⟩
theorem rule_68a00af2e0b4_23 (e : Evidence) :
    review check_68a00af2e0b4_23 e = outcome check_68a00af2e0b4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a00af2e0b4_23.context = .yes ∧ e.party check_68a00af2e0b4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a00af2e0b4_23.action = .yes ∧ qualification check_68a00af2e0b4_23 e = .yes :=
  review_iff check_68a00af2e0b4_23 e
example : tests check_68a00af2e0b4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十四条（节选）　公民应当积极参与社会治安综合治理活动，自觉维护社会治安秩序，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef23a25d815c_24 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "积极参与社会治安综合治理活动，自觉维护社会治安秩序", .duty⟩
theorem rule_ef23a25d815c_24 (e : Evidence) :
    review check_ef23a25d815c_24 e = outcome check_ef23a25d815c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef23a25d815c_24.context = .yes ∧ e.party check_ef23a25d815c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef23a25d815c_24.action = .yes ∧ qualification check_ef23a25d815c_24 e = .yes :=
  review_iff check_ef23a25d815c_24 e
example : tests check_ef23a25d815c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十四条（节选）　任何人不得以任何方式故意传播艾滋病，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd25b39cb4e5_54 : Rule :=
  ⟨"任何人", "本分句依上下文确定的适用主体", "", "以任何方式故意传播艾滋病", .ban⟩
theorem rule_cd25b39cb4e5_54 (e : Evidence) :
    review check_cd25b39cb4e5_54 e = outcome check_cd25b39cb4e5_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_54.context = .yes ∧ e.party check_cd25b39cb4e5_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_54.action = .yes ∧ qualification check_cd25b39cb4e5_54 e = .yes :=
  review_iff check_cd25b39cb4e5_54 e
example : tests check_cd25b39cb4e5_54 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十四条（节选）　食品小作坊生产加工的预包装食品，应当标明食品名称、成分或者配料表、小作坊名称、许可证号、生产地址、生产日期、保质期等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_24bcf4fbd2f5_24 : Rule :=
  ⟨"食品小作坊生产加工的预包装食品，", "本分句依上下文确定的适用主体", "", "标明食品名称、成分或者配料表、小作坊名称、许可证号、生产地址、生产日期、保质期等", .duty⟩
theorem rule_24bcf4fbd2f5_24 (e : Evidence) :
    review check_24bcf4fbd2f5_24 e = outcome check_24bcf4fbd2f5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_24bcf4fbd2f5_24.context = .yes ∧ e.party check_24bcf4fbd2f5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24bcf4fbd2f5_24.action = .yes ∧ qualification check_24bcf4fbd2f5_24 e = .yes :=
  review_iff check_24bcf4fbd2f5_24 e
example : tests check_24bcf4fbd2f5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
