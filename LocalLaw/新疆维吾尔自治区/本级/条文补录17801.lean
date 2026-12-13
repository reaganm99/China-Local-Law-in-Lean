import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十四条（节选）　建立人才服务保障制度，自贸试验区内行政机关、事业单位可以以聘任制等形式吸引高层次人才。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c8ed213a6287_54 : Rule :=
  ⟨"建立人才服务保障制度", "自贸试验区内行政机关、事业单位", "", "以聘任制等形式吸引高层次人才", .choice⟩
theorem rule_c8ed213a6287_54 (e : Evidence) :
    review check_c8ed213a6287_54 e = outcome check_c8ed213a6287_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8ed213a6287_54.context = .yes ∧ e.party check_c8ed213a6287_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8ed213a6287_54.action = .yes ∧ qualification check_c8ed213a6287_54 e = .yes :=
  review_iff check_c8ed213a6287_54 e
example : tests check_c8ed213a6287_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十七条（节选）　试验区编制起草重点生态功能区产业准入负面清单，依法加强对建设项目规划选址、环境影响评价、安全评价、用地标准等内容的审查，禁止引进不符合国家和自治区生态环境保护规定的项目、设备、材料和产品。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f1bbb8eef54_27 : Rule :=
  ⟨"试验区编制起草重点生态功能区产业准入负面清单，依法加强对建设项目规划选址、环境影响评价、安全评价、用地标准等内容的审查，", "本分句依上下文确定的适用主体", "", "引进不符合国家和自治区生态环境保护规定的项目、设备、材料和产品", .ban⟩
theorem rule_8f1bbb8eef54_27 (e : Evidence) :
    review check_8f1bbb8eef54_27 e = outcome check_8f1bbb8eef54_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1bbb8eef54_27.context = .yes ∧ e.party check_8f1bbb8eef54_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1bbb8eef54_27.action = .yes ∧ qualification check_8f1bbb8eef54_27 e = .yes :=
  review_iff check_8f1bbb8eef54_27 e
example : tests check_8f1bbb8eef54_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十条（节选）　外国投资者在试验区内的出资、利润、资本收益、资产处置所得、知识产权许可使用费、依法获得的补偿或者赔偿、清算所得等，可以依法以人民币或者外汇自由汇入、汇出。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f1bbb8eef54_40 : Rule :=
  ⟨"外国投资者在试验区内的出资、利润、资本收益、资产处置所得、知识产权许可使用费、依法获得的补偿或者赔偿、清算所得等，", "本分句依上下文确定的适用主体", "依法", "以人民币或者外汇自由汇入、汇出", .choice⟩
theorem rule_8f1bbb8eef54_40 (e : Evidence) :
    review check_8f1bbb8eef54_40 e = outcome check_8f1bbb8eef54_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1bbb8eef54_40.context = .yes ∧ e.party check_8f1bbb8eef54_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1bbb8eef54_40.action = .yes ∧ qualification check_8f1bbb8eef54_40 e = .yes :=
  review_iff check_8f1bbb8eef54_40 e
example : tests check_8f1bbb8eef54_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十四条（节选）　任何单位和个人有权向专利工作部门举报专利违法行为，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eed0a35e25bf_24 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "向专利工作部门举报专利违法行为", .right⟩
theorem rule_eed0a35e25bf_24 (e : Evidence) :
    review check_eed0a35e25bf_24 e = outcome check_eed0a35e25bf_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed0a35e25bf_24.context = .yes ∧ e.party check_eed0a35e25bf_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed0a35e25bf_24.action = .yes ∧ qualification check_eed0a35e25bf_24 e = .yes :=
  review_iff check_eed0a35e25bf_24 e
example : tests check_eed0a35e25bf_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十五条（节选）　违反本条例应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eed0a35e25bf_45 : Rule :=
  ⟨"违反本条例", "本分句依上下文确定的适用主体", "", "给予处罚的其他行为，依照有关法律、法规的规定予以处罚", .duty⟩
theorem rule_eed0a35e25bf_45 (e : Evidence) :
    review check_eed0a35e25bf_45 e = outcome check_eed0a35e25bf_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed0a35e25bf_45.context = .yes ∧ e.party check_eed0a35e25bf_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed0a35e25bf_45.action = .yes ∧ qualification check_eed0a35e25bf_45 e = .yes :=
  review_iff check_eed0a35e25bf_45 e
example : tests check_eed0a35e25bf_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十九条（节选）　选举采用无记名投票方式，代表对确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6407868738d0_19 : Rule :=
  ⟨"选举采用无记名投票方式，代表对确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_6407868738d0_19 (e : Evidence) :
    review check_6407868738d0_19 e = outcome check_6407868738d0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_19.context = .yes ∧ e.party check_6407868738d0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_19.action = .yes ∧ qualification check_6407868738d0_19 e = .yes :=
  review_iff check_6407868738d0_19 e
example : tests check_6407868738d0_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十五条（节选）　质量检验机构及其质量检验人员应当对产品质量检验负责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cdc854803cc_25 : Rule :=
  ⟨"本条适用范围与共同条件", "质量检验机构及其质量检验人员", "", "对产品质量检验负责", .duty⟩
theorem rule_8cdc854803cc_25 (e : Evidence) :
    review check_8cdc854803cc_25 e = outcome check_8cdc854803cc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cdc854803cc_25.context = .yes ∧ e.party check_8cdc854803cc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cdc854803cc_25.action = .yes ∧ qualification check_8cdc854803cc_25 e = .yes :=
  review_iff check_8cdc854803cc_25 e
example : tests check_8cdc854803cc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十五条（节选）　报请机关对拟报请批准的地方性法规、自治条例和单行条例，应当在拟审议表决前两个月，报送常务委员会法制工作机构，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a43a4efdddf9_55 : Rule :=
  ⟨"报请机关对拟报请批准的地方性法规、自治条例和单行条例，", "本分句依上下文确定的适用主体", "", "在拟审议表决前两个月，报送常务委员会法制工作机构", .duty⟩
theorem rule_a43a4efdddf9_55 (e : Evidence) :
    review check_a43a4efdddf9_55 e = outcome check_a43a4efdddf9_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_a43a4efdddf9_55.context = .yes ∧ e.party check_a43a4efdddf9_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a43a4efdddf9_55.action = .yes ∧ qualification check_a43a4efdddf9_55 e = .yes :=
  review_iff check_a43a4efdddf9_55 e
example : tests check_a43a4efdddf9_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十八条（节选）　招标投标和政府采购应当公开透明，依法平等对待各类所有制和不同地区的经营主体，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a23cba3fdac8_18 : Rule :=
  ⟨"招标投标和政府采购", "本分句依上下文确定的适用主体", "公开", "透明，依法平等对待各类所有制和不同地区的经营主体", .duty⟩
theorem rule_a23cba3fdac8_18 (e : Evidence) :
    review check_a23cba3fdac8_18 e = outcome check_a23cba3fdac8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_18.context = .yes ∧ e.party check_a23cba3fdac8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_18.action = .yes ∧ qualification check_a23cba3fdac8_18 e = .yes :=
  review_iff check_a23cba3fdac8_18 e
example : tests check_a23cba3fdac8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十九条（节选）　各级人民政府及有关部门应当构建亲清新型政商关系，畅通常态化政企沟通联系渠道，建立与经营主体代表面对面协商沟通机制，采取多种方式听取经营主体困难和诉求，依法帮助经营主体解决困难，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a23cba3fdac8_29 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及有关部门", "", "构建亲清新型政商关系，畅通常态化政企沟通联系渠道，建立与经营主体代表面对面协商沟通机制，采取多种方式听取经营主体困难和诉求，依法帮助经营主体解决困难", .duty⟩
theorem rule_a23cba3fdac8_29 (e : Evidence) :
    review check_a23cba3fdac8_29 e = outcome check_a23cba3fdac8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_29.context = .yes ∧ e.party check_a23cba3fdac8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_29.action = .yes ∧ qualification check_a23cba3fdac8_29 e = .yes :=
  review_iff check_a23cba3fdac8_29 e
example : tests check_a23cba3fdac8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十二条（节选）　前款规定的获奖运动员和获得球类集体项目运动健将、田径项目运动健将、武术项目武英级和其他项目国际级运动健将称号的运动员，可以按照国家和自治区有关规定进入高等院校接受学历教育。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd907d978046_22 : Rule :=
  ⟨"前款规定的获奖运动员和获得球类集体项目运动健将、田径项目运动健将、武术项目武英级和其他项目国际级运动健将称号的运动员，", "本分句依上下文确定的适用主体", "", "按照国家和自治区有关规定进入高等院校接受学历教育", .choice⟩
theorem rule_bd907d978046_22 (e : Evidence) :
    review check_bd907d978046_22 e = outcome check_bd907d978046_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_22.context = .yes ∧ e.party check_bd907d978046_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_22.action = .yes ∧ qualification check_bd907d978046_22 e = .yes :=
  review_iff check_bd907d978046_22 e
example : tests check_bd907d978046_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十四条（节选）　农业机械试验鉴定机构可以根据农业机械生产者的委托，对其生产的合格农业机械产品进行适用性、安全性、可靠性检测，做出技术评价，并公布鉴定结果，为农牧民和农业生产经营组织选购先进适用农业机械提供信息。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1feeab2ab626_14 : Rule :=
  ⟨"本条适用范围与共同条件", "农业机械试验鉴定机构", "", "根据农业机械生产者的委托，对其生产的合格农业机械产品进行适用性、安全性、可靠性检测，做出技术评价，并公布鉴定结果，为农牧民和农业生产经营组织选购先进适用农业机械提供信息", .choice⟩
theorem rule_1feeab2ab626_14 (e : Evidence) :
    review check_1feeab2ab626_14 e = outcome check_1feeab2ab626_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_14.context = .yes ∧ e.party check_1feeab2ab626_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_14.action = .yes ∧ qualification check_1feeab2ab626_14 e = .yes :=
  review_iff check_1feeab2ab626_14 e
example : tests check_1feeab2ab626_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第三十条（节选）　违反本条例应当给予行政处罚的其他行为，依照有关法律、法规规定予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b1ab13f06661_30 : Rule :=
  ⟨"违反本条例", "本分句依上下文确定的适用主体", "", "给予行政处罚的其他行为，依照有关法律、法规规定予以处罚", .duty⟩
theorem rule_b1ab13f06661_30 (e : Evidence) :
    review check_b1ab13f06661_30 e = outcome check_b1ab13f06661_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ab13f06661_30.context = .yes ∧ e.party check_b1ab13f06661_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ab13f06661_30.action = .yes ∧ qualification check_b1ab13f06661_30 e = .yes :=
  review_iff check_b1ab13f06661_30 e
example : tests check_b1ab13f06661_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十四条（节选）　对违反本条例应当受到处罚的其他行为，依照有关法律、法规规定处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_381786643e01_24 : Rule :=
  ⟨"对违反本条例", "本分句依上下文确定的适用主体", "", "受到处罚的其他行为，依照有关法律、法规规定处罚", .duty⟩
theorem rule_381786643e01_24 (e : Evidence) :
    review check_381786643e01_24 e = outcome check_381786643e01_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_381786643e01_24.context = .yes ∧ e.party check_381786643e01_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_381786643e01_24.action = .yes ∧ qualification check_381786643e01_24 e = .yes :=
  review_iff check_381786643e01_24 e
example : tests check_381786643e01_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第三十条（节选）　违反本条例规定，应当承担法律责任的行为，依照《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律、法规的规定执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0741402ce39f_30 : Rule :=
  ⟨"违反本条例规定，", "本分句依上下文确定的适用主体", "", "承担法律责任的行为，依照《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律、法规的规定执行", .duty⟩
theorem rule_0741402ce39f_30 (e : Evidence) :
    review check_0741402ce39f_30 e = outcome check_0741402ce39f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_30.context = .yes ∧ e.party check_0741402ce39f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_30.action = .yes ∧ qualification check_0741402ce39f_30 e = .yes :=
  review_iff check_0741402ce39f_30 e
example : tests check_0741402ce39f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四条（节选）　新疆生产建设兵团以及驻在乡、民族乡、镇的不属于县级以下人民政府领导的企事业单位的职工，可以只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2661f2031802_4 : Rule :=
  ⟨"新疆生产建设兵团以及驻在乡、民族乡、镇的不属于县级以下人民政府领导的企事业单位的职工，", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇人民代表大会代表的选举", .choice⟩
theorem rule_2661f2031802_4 (e : Evidence) :
    review check_2661f2031802_4 e = outcome check_2661f2031802_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_4.context = .yes ∧ e.party check_2661f2031802_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_4.action = .yes ∧ qualification check_2661f2031802_4 e = .yes :=
  review_iff check_2661f2031802_4 e
example : tests check_2661f2031802_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十四条（节选）　依照前款规定重新确定代表名额的，自治区人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2661f2031802_14 : Rule :=
  ⟨"依照前款规定重新确定代表名额的", "自治区人民代表大会常务委员会", "", "在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案", .duty⟩
theorem rule_2661f2031802_14 (e : Evidence) :
    review check_2661f2031802_14 e = outcome check_2661f2031802_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_14.context = .yes ∧ e.party check_2661f2031802_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_14.action = .yes ∧ qualification check_2661f2031802_14 e = .yes :=
  review_iff check_2661f2031802_14 e
example : tests check_2661f2031802_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十九条（节选）　违反本条例应当给予处罚的其他行为，依照《中华人民共和国文物保护法》及有关法律、法规的规定予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06d78f834f30_19 : Rule :=
  ⟨"违反本条例", "本分句依上下文确定的适用主体", "", "给予处罚的其他行为，依照《中华人民共和国文物保护法》及有关法律、法规的规定予以处罚", .duty⟩
theorem rule_06d78f834f30_19 (e : Evidence) :
    review check_06d78f834f30_19 e = outcome check_06d78f834f30_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d78f834f30_19.context = .yes ∧ e.party check_06d78f834f30_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d78f834f30_19.action = .yes ∧ qualification check_06d78f834f30_19 e = .yes :=
  review_iff check_06d78f834f30_19 e
example : tests check_06d78f834f30_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十六条（节选）　禁止将含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废渣及难降解有机物或者含油废弃物直接埋入地下。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3eeed51b503f_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废渣及难降解有机物或者含油废弃物直接埋入地下", .ban⟩
theorem rule_3eeed51b503f_26 (e : Evidence) :
    review check_3eeed51b503f_26 e = outcome check_3eeed51b503f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eeed51b503f_26.context = .yes ∧ e.party check_3eeed51b503f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eeed51b503f_26.action = .yes ∧ qualification check_3eeed51b503f_26 e = .yes :=
  review_iff check_3eeed51b503f_26 e
example : tests check_3eeed51b503f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十八条（节选）　违反国家规定，造成地质环境损害的单位和个人应当按照国家规定的要求和范围，承担地质环境损害赔偿责任，做到应赔尽赔。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5338eb723ebe_28 : Rule :=
  ⟨"违反国家规定", "造成地质环境损害的单位和个人", "", "按照国家规定的要求和范围，承担地质环境损害赔偿责任，做到应赔尽赔", .duty⟩
theorem rule_5338eb723ebe_28 (e : Evidence) :
    review check_5338eb723ebe_28 e = outcome check_5338eb723ebe_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_28.context = .yes ∧ e.party check_5338eb723ebe_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_28.action = .yes ∧ qualification check_5338eb723ebe_28 e = .yes :=
  review_iff check_5338eb723ebe_28 e
example : tests check_5338eb723ebe_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十八条（节选）　在塔里木河干流和主要源流的河道管理和保护范围内进行采砂等活动的，由塔管局直属流域管理机构征求当地水行政主管部门的意见后，按照分工权限审批、核发采砂许可证，并应当按照有关法律、法规办理相关手续。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8786994bacf9_38 : Rule :=
  ⟨"在塔里木河干流和主要源流的河道管理和保护范围内进行采砂等活动的，由塔管局直属流域管理机构征求当地水行政主管部门的意见后，按照分工权限审批、核发采砂许可证，并", "本分句依上下文确定的适用主体", "", "按照有关法律、法规办理相关手续", .duty⟩
theorem rule_8786994bacf9_38 (e : Evidence) :
    review check_8786994bacf9_38 e = outcome check_8786994bacf9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_38.context = .yes ∧ e.party check_8786994bacf9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_38.action = .yes ∧ qualification check_8786994bacf9_38 e = .yes :=
  review_iff check_8786994bacf9_38 e
example : tests check_8786994bacf9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十八条（节选）　禁止未取得生鲜乳收购许可证的单位或者个人收购生鲜乳。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_501be4bbe817_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "未取得生鲜乳收购许可证的单位或者个人收购生鲜乳", .ban⟩
theorem rule_501be4bbe817_18 (e : Evidence) :
    review check_501be4bbe817_18 e = outcome check_501be4bbe817_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_18.context = .yes ∧ e.party check_501be4bbe817_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_18.action = .yes ∧ qualification check_501be4bbe817_18 e = .yes :=
  review_iff check_501be4bbe817_18 e
example : tests check_501be4bbe817_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十七条（节选）　妇女因遭受家庭成员、家庭成员以外共同生活的人殴打、捆绑、残害、限制人身自由、经常性谩骂、经常性侮辱、恐吓、冻饿、诽谤、威胁、跟踪、骚扰等侵害，或者面临上述侵害现实危险的，有权依法向人民法院申请人身安全保护令。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6f3e0f6994b1_17 : Rule :=
  ⟨"妇女因遭受家庭成员、家庭成员以外共同生活的人殴打、捆绑、残害、限制人身自由、经常性谩骂、经常性侮辱、恐吓、冻饿、诽谤、威胁、跟踪、骚扰等侵害，或者面临上述侵害现实危险的，", "本分句依上下文确定的适用主体", "依法", "向人民法院申请人身安全保护令", .right⟩
theorem rule_6f3e0f6994b1_17 (e : Evidence) :
    review check_6f3e0f6994b1_17 e = outcome check_6f3e0f6994b1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_17.context = .yes ∧ e.party check_6f3e0f6994b1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_17.action = .yes ∧ qualification check_6f3e0f6994b1_17 e = .yes :=
  review_iff check_6f3e0f6994b1_17 e
example : tests check_6f3e0f6994b1_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国安全生产法》等有关法律、法规的规定执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f852ae56985f_46 : Rule :=
  ⟨"违反本条例规定，", "本分句依上下文确定的适用主体", "", "承担法律责任的其他行为，依照《中华人民共和国安全生产法》等有关法律、法规的规定执行", .duty⟩
theorem rule_f852ae56985f_46 (e : Evidence) :
    review check_f852ae56985f_46 e = outcome check_f852ae56985f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_46.context = .yes ∧ e.party check_f852ae56985f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_46.action = .yes ∧ qualification check_f852ae56985f_46 e = .yes :=
  review_iff check_f852ae56985f_46 e
example : tests check_f852ae56985f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十条（节选）　宗教活动应当在法律法规规定范围内开展，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bffa01816302_40 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动", "", "在法律法规规定范围内开展", .duty⟩
theorem rule_bffa01816302_40 (e : Evidence) :
    review check_bffa01816302_40 e = outcome check_bffa01816302_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_40.context = .yes ∧ e.party check_bffa01816302_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_40.action = .yes ∧ qualification check_bffa01816302_40 e = .yes :=
  review_iff check_bffa01816302_40 e
example : tests check_bffa01816302_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十一条（节选）　禁止销售病死、毒死或者死因不明的动物及其产品。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_45f2a7fda67e_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "销售病死、毒死或者死因不明的动物及其产品", .ban⟩
theorem rule_45f2a7fda67e_21 (e : Evidence) :
    review check_45f2a7fda67e_21 e = outcome check_45f2a7fda67e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_21.context = .yes ∧ e.party check_45f2a7fda67e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_21.action = .yes ∧ qualification check_45f2a7fda67e_21 e = .yes :=
  review_iff check_45f2a7fda67e_21 e
example : tests check_45f2a7fda67e_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十六条（节选）　违反本办法应当给予处罚的其他行为，依照《中华人民共和国农村土地承包法》及有关法律、法规予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1a0bd231b1a7_36 : Rule :=
  ⟨"本条适用范围与共同条件", "违反本办法", "", "给予处罚的其他行为，依照《中华人民共和国农村土地承包法》及有关法律、法规予以处罚", .duty⟩
theorem rule_1a0bd231b1a7_36 (e : Evidence) :
    review check_1a0bd231b1a7_36 e = outcome check_1a0bd231b1a7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_36.context = .yes ∧ e.party check_1a0bd231b1a7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_36.action = .yes ∧ qualification check_1a0bd231b1a7_36 e = .yes :=
  review_iff check_1a0bd231b1a7_36 e
example : tests check_1a0bd231b1a7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第四十一条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63e1be03f22c_41 : Rule :=
  ⟨"违反本办法规定，", "本分句依上下文确定的适用主体", "", "承担法律责任的其他行为，依照有关法律、法规的规定执行", .duty⟩
theorem rule_63e1be03f22c_41 (e : Evidence) :
    review check_63e1be03f22c_41 e = outcome check_63e1be03f22c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_63e1be03f22c_41.context = .yes ∧ e.party check_63e1be03f22c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63e1be03f22c_41.action = .yes ∧ qualification check_63e1be03f22c_41 e = .yes :=
  review_iff check_63e1be03f22c_41 e
example : tests check_63e1be03f22c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第八条（节选）　根据居民意见，也可以由每个居民小组推选2至3名代表选举产生。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7cb6bfaa6d1_8 : Rule :=
  ⟨"根据居民意见，也", "本分句依上下文确定的适用主体", "", "由每个居民小组推选2至3名代表选举产生", .choice⟩
theorem rule_e7cb6bfaa6d1_8 (e : Evidence) :
    review check_e7cb6bfaa6d1_8 e = outcome check_e7cb6bfaa6d1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7cb6bfaa6d1_8.context = .yes ∧ e.party check_e7cb6bfaa6d1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7cb6bfaa6d1_8.action = .yes ∧ qualification check_e7cb6bfaa6d1_8 e = .yes :=
  review_iff check_e7cb6bfaa6d1_8 e
example : tests check_e7cb6bfaa6d1_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十六条（节选）　违反本办法应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65f87b0c8753_36 : Rule :=
  ⟨"本条适用范围与共同条件", "违反本办法", "", "给予处罚的其他行为，依照有关法律、法规的规定予以处罚", .duty⟩
theorem rule_65f87b0c8753_36 (e : Evidence) :
    review check_65f87b0c8753_36 e = outcome check_65f87b0c8753_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_36.context = .yes ∧ e.party check_65f87b0c8753_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_36.action = .yes ∧ qualification check_65f87b0c8753_36 e = .yes :=
  review_iff check_65f87b0c8753_36 e
example : tests check_65f87b0c8753_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第四条（节选）　适龄健康公民可以由所在单位或居住地的居民委员会、村民委员会组织献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eca7fd3c7a87_4 : Rule :=
  ⟨"本条适用范围与共同条件", "适龄健康公民", "", "由所在单位或居住地的居民委员会、村民委员会组织献血", .choice⟩
theorem rule_eca7fd3c7a87_4 (e : Evidence) :
    review check_eca7fd3c7a87_4 e = outcome check_eca7fd3c7a87_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_eca7fd3c7a87_4.context = .yes ∧ e.party check_eca7fd3c7a87_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eca7fd3c7a87_4.action = .yes ∧ qualification check_eca7fd3c7a87_4 e = .yes :=
  review_iff check_eca7fd3c7a87_4 e
example : tests check_eca7fd3c7a87_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十七条（节选）　在同方向划有二条以上机动车道的，公共汽车、低速载货汽车、三轮汽车、拖拉机、轮式专用机械车和摩托车应当在最右侧的机动车道内行驶，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed1f4886268_27 : Rule :=
  ⟨"在同方向划有二条以上机动车道的，公共汽车、低速载货汽车、三轮汽车、拖拉机、轮式专用机械车和摩托车", "本分句依上下文确定的适用主体", "", "在最右侧的机动车道内行驶", .duty⟩
theorem rule_bed1f4886268_27 (e : Evidence) :
    review check_bed1f4886268_27 e = outcome check_bed1f4886268_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_27.context = .yes ∧ e.party check_bed1f4886268_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_27.action = .yes ∧ qualification check_bed1f4886268_27 e = .yes :=
  review_iff check_bed1f4886268_27 e
example : tests check_bed1f4886268_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十四条（节选）　机动车在道路上临时停车，应当按顺行方向，前、后车轮右侧紧靠道路边缘线(侧石、道牙)，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed1f4886268_34 : Rule :=
  ⟨"机动车在道路上临时停车，", "本分句依上下文确定的适用主体", "", "按顺行方向，前、后车轮右侧紧靠道路边缘线(侧石、道牙)", .duty⟩
theorem rule_bed1f4886268_34 (e : Evidence) :
    review check_bed1f4886268_34 e = outcome check_bed1f4886268_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_34.context = .yes ∧ e.party check_bed1f4886268_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_34.action = .yes ∧ qualification check_bed1f4886268_34 e = .yes :=
  review_iff check_bed1f4886268_34 e
example : tests check_bed1f4886268_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十九条（节选）　对需要急救的交通事故伤员，医疗机构不得以任何理由推诿、拒绝。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed1f4886268_49 : Rule :=
  ⟨"对需要急救的交通事故伤员", "医疗机构", "", "以任何理由推诿、拒绝", .ban⟩
theorem rule_bed1f4886268_49 (e : Evidence) :
    review check_bed1f4886268_49 e = outcome check_bed1f4886268_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_49.context = .yes ∧ e.party check_bed1f4886268_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_49.action = .yes ∧ qualification check_bed1f4886268_49 e = .yes :=
  review_iff check_bed1f4886268_49 e
example : tests check_bed1f4886268_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十二条（节选）　监察委员会、人民法院、人民检察院、公安机关办理案件中发现可能影响社会稳定的隐患和问题，应当向有关部门和单位提出监察建议、司法建议、检察建议、公安提示，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3daff42bd4b6_32 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院、公安机关办理案件中发现可能影响社会稳定的隐患和问题，", "本分句依上下文确定的适用主体", "", "向有关部门和单位提出监察建议、司法建议、检察建议、公安提示", .duty⟩
theorem rule_3daff42bd4b6_32 (e : Evidence) :
    review check_3daff42bd4b6_32 e = outcome check_3daff42bd4b6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_32.context = .yes ∧ e.party check_3daff42bd4b6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_32.action = .yes ∧ qualification check_3daff42bd4b6_32 e = .yes :=
  review_iff check_3daff42bd4b6_32 e
example : tests check_3daff42bd4b6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第九条（节选）　在少数民族中也要实行计划生育，但必须加强宣传教育，积极创造条件，逐步推行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_886bbaeca13d_9 : Rule :=
  ⟨"在少数民族中也要实行计划生育，但", "本分句依上下文确定的适用主体", "", "加强宣传教育，积极创造条件，逐步推行", .duty⟩
theorem rule_886bbaeca13d_9 (e : Evidence) :
    review check_886bbaeca13d_9 e = outcome check_886bbaeca13d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_886bbaeca13d_9.context = .yes ∧ e.party check_886bbaeca13d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_886bbaeca13d_9.action = .yes ∧ qualification check_886bbaeca13d_9 e = .yes :=
  review_iff check_886bbaeca13d_9 e
example : tests check_886bbaeca13d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十二条（节选）　自然人、法人和非法人组织处理数据，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f1dadf24251_12 : Rule :=
  ⟨"自然人、法人和非法人组织处理数据，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任", .duty⟩
theorem rule_2f1dadf24251_12 (e : Evidence) :
    review check_2f1dadf24251_12 e = outcome check_2f1dadf24251_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_12.context = .yes ∧ e.party check_2f1dadf24251_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_12.action = .yes ∧ qualification check_2f1dadf24251_12 e = .yes :=
  review_iff check_2f1dadf24251_12 e
example : tests check_2f1dadf24251_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十九条（节选）　登记参加选举的村民对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dbf913d3f972_29 : Rule :=
  ⟨"登记参加选举的村民对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_dbf913d3f972_29 (e : Evidence) :
    review check_dbf913d3f972_29 e = outcome check_dbf913d3f972_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_29.context = .yes ∧ e.party check_dbf913d3f972_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_29.action = .yes ∧ qualification check_dbf913d3f972_29 e = .yes :=
  review_iff check_dbf913d3f972_29 e
example : tests check_dbf913d3f972_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十九条（节选）　对已建成的建筑物，使用者或者受委托的物业服务企业应当依照前款规定，设置符合标准的消防安全标识。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2e0db76f97d_29 : Rule :=
  ⟨"对已建成的建筑物", "使用者或者受委托的物业服务企业", "", "依照前款规定，设置符合标准的消防安全标识", .duty⟩
theorem rule_a2e0db76f97d_29 (e : Evidence) :
    review check_a2e0db76f97d_29 e = outcome check_a2e0db76f97d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_29.context = .yes ∧ e.party check_a2e0db76f97d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_29.action = .yes ∧ qualification check_a2e0db76f97d_29 e = .yes :=
  review_iff check_a2e0db76f97d_29 e
example : tests check_a2e0db76f97d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十五条（节选）　价格主管部门、提出机关、价格认定机构和相关工作人员不得泄露涉案财物价格认定工作中涉及的国家秘密、工作秘密、商业秘密和个人隐私。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_597bb242d9a8_15 : Rule :=
  ⟨"本条适用范围与共同条件", "价格主管部门、提出机关、价格认定机构和相关工作人员", "", "泄露涉案财物价格认定工作中涉及的国家秘密、工作秘密、商业秘密和个人隐私", .ban⟩
theorem rule_597bb242d9a8_15 (e : Evidence) :
    review check_597bb242d9a8_15 e = outcome check_597bb242d9a8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_597bb242d9a8_15.context = .yes ∧ e.party check_597bb242d9a8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_597bb242d9a8_15.action = .yes ∧ qualification check_597bb242d9a8_15 e = .yes :=
  review_iff check_597bb242d9a8_15 e
example : tests check_597bb242d9a8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十七条（节选）　矿山企业在采矿过程中，对矿产储量的圈定、计算和开采必须以批准的矿产储量工业指标为依据，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_262cd64c1084_37 : Rule :=
  ⟨"矿山企业在采矿过程中，对矿产储量的圈定、计算和开采", "本分句依上下文确定的适用主体", "", "以批准的矿产储量工业指标为依据", .duty⟩
theorem rule_262cd64c1084_37 (e : Evidence) :
    review check_262cd64c1084_37 e = outcome check_262cd64c1084_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_37.context = .yes ∧ e.party check_262cd64c1084_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_37.action = .yes ∧ qualification check_262cd64c1084_37 e = .yes :=
  review_iff check_262cd64c1084_37 e
example : tests check_262cd64c1084_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十七条（节选）　违反本条例应当给予行政处罚的其他行为，依照《矿产资源法》和有关法律、法规的规定执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_262cd64c1084_47 : Rule :=
  ⟨"违反本条例", "本分句依上下文确定的适用主体", "", "给予行政处罚的其他行为，依照《矿产资源法》和有关法律、法规的规定执行", .duty⟩
theorem rule_262cd64c1084_47 (e : Evidence) :
    review check_262cd64c1084_47 e = outcome check_262cd64c1084_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_47.context = .yes ∧ e.party check_262cd64c1084_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_47.action = .yes ∧ qualification check_262cd64c1084_47 e = .yes :=
  review_iff check_262cd64c1084_47 e
example : tests check_262cd64c1084_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十条（节选）　戒毒人员可以按照国家和自治区有关规定参加社会保险，接受职业培训、就业指导，获得社会救助。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2931ddd6b3a4_40 : Rule :=
  ⟨"本条适用范围与共同条件", "戒毒人员", "", "按照国家和自治区有关规定参加社会保险，接受职业培训、就业指导，获得社会救助", .choice⟩
theorem rule_2931ddd6b3a4_40 (e : Evidence) :
    review check_2931ddd6b3a4_40 e = outcome check_2931ddd6b3a4_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_40.context = .yes ∧ e.party check_2931ddd6b3a4_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_40.action = .yes ∧ qualification check_2931ddd6b3a4_40 e = .yes :=
  review_iff check_2931ddd6b3a4_40 e
example : tests check_2931ddd6b3a4_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十三条（节选）　国际边境合作中心经国家有关部门批准，可以依法开展与邻国地方相关部门之间的涉毒情报交流、执法合作、技术援助、专业培训等方面的合作。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2931ddd6b3a4_43 : Rule :=
  ⟨"国际边境合作中心经国家有关部门批准，", "本分句依上下文确定的适用主体", "依法", "开展与邻国地方相关部门之间的涉毒情报交流、执法合作、技术援助、专业培训等方面的合作", .choice⟩
theorem rule_2931ddd6b3a4_43 (e : Evidence) :
    review check_2931ddd6b3a4_43 e = outcome check_2931ddd6b3a4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_43.context = .yes ∧ e.party check_2931ddd6b3a4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_43.action = .yes ∧ qualification check_2931ddd6b3a4_43 e = .yes :=
  review_iff check_2931ddd6b3a4_43 e
example : tests check_2931ddd6b3a4_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第三十条（节选）　科协对违反国家法律法规，侵犯科学技术团体和科学技术工作者合法权益的单位和个人，可以向其所在单位或者有关部门提出处理建议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea2f880d44ee_30 : Rule :=
  ⟨"科协对违反国家法律法规，侵犯科学技术团体和科学技术工作者合法权益的单位和个人，", "本分句依上下文确定的适用主体", "", "向其所在单位或者有关部门提出处理建议", .choice⟩
theorem rule_ea2f880d44ee_30 (e : Evidence) :
    review check_ea2f880d44ee_30 e = outcome check_ea2f880d44ee_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_30.context = .yes ∧ e.party check_ea2f880d44ee_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_30.action = .yes ∧ qualification check_ea2f880d44ee_30 e = .yes :=
  review_iff check_ea2f880d44ee_30 e
example : tests check_ea2f880d44ee_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二条（节选）　自治区行政区域内的国家机关、社会团体、企业事业组织和个体工商户，以及自治区在外省区、港澳台地区、国外的企业事业组织等统计调查对象，必须按照国家统计法律、法规和本条例的规定如实提供统计资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_411e0661be46_2 : Rule :=
  ⟨"自治区行政区域内的国家机关、社会团体、企业事业组织和个体工商户，以及自治区在外省区、港澳台地区、国外的企业事业组织等统计调查对象，", "本分句依上下文确定的适用主体", "", "按照国家统计法律、法规和本条例的规定如实提供统计资料", .duty⟩
theorem rule_411e0661be46_2 (e : Evidence) :
    review check_411e0661be46_2 e = outcome check_411e0661be46_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_411e0661be46_2.context = .yes ∧ e.party check_411e0661be46_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411e0661be46_2.action = .yes ∧ qualification check_411e0661be46_2 e = .yes :=
  review_iff check_411e0661be46_2 e
example : tests check_411e0661be46_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第二条（节选）　县、自治县的人民代表大会常务委员会可以比照前款规定，在街道设立工作机构。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c65f2acec7a_2 : Rule :=
  ⟨"本条适用范围与共同条件", "县、自治县的人民代表大会常务委员会", "", "比照前款规定，在街道设立工作机构", .choice⟩
theorem rule_1c65f2acec7a_2 (e : Evidence) :
    review check_1c65f2acec7a_2 e = outcome check_1c65f2acec7a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c65f2acec7a_2.context = .yes ∧ e.party check_1c65f2acec7a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c65f2acec7a_2.action = .yes ∧ qualification check_1c65f2acec7a_2 e = .yes :=
  review_iff check_1c65f2acec7a_2 e
example : tests check_1c65f2acec7a_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十条（节选）　从事前款规定的工作依法需要具备相应资格的，应当取得相应职业资格。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9287342dd5f6_20 : Rule :=
  ⟨"从事前款规定的工作依法需要具备相应资格的，", "本分句依上下文确定的适用主体", "", "取得相应职业资格", .duty⟩
theorem rule_9287342dd5f6_20 (e : Evidence) :
    review check_9287342dd5f6_20 e = outcome check_9287342dd5f6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_20.context = .yes ∧ e.party check_9287342dd5f6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_20.action = .yes ∧ qualification check_9287342dd5f6_20 e = .yes :=
  review_iff check_9287342dd5f6_20 e
example : tests check_9287342dd5f6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十条（节选）　在界河、边境管理区内跨境河流中打捞的可疑漂流物品或者在边境管理区捡拾的可疑物品，不得私自处理，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a83d2f297a4a_30 : Rule :=
  ⟨"在界河、边境管理区内跨境河流中打捞的可疑漂流物品或者在边境管理区捡拾的可疑物品，", "本分句依上下文确定的适用主体", "", "私自处理", .ban⟩
theorem rule_a83d2f297a4a_30 (e : Evidence) :
    review check_a83d2f297a4a_30 e = outcome check_a83d2f297a4a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_30.context = .yes ∧ e.party check_a83d2f297a4a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_30.action = .yes ∧ qualification check_a83d2f297a4a_30 e = .yes :=
  review_iff check_a83d2f297a4a_30 e
example : tests check_a83d2f297a4a_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第四十条（节选）　违反本条例应当给予处罚的其他行为，依照有关法律法规的规定予以处罚。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a83d2f297a4a_40 : Rule :=
  ⟨"违反本条例", "本分句依上下文确定的适用主体", "", "给予处罚的其他行为，依照有关法律法规的规定予以处罚", .duty⟩
theorem rule_a83d2f297a4a_40 (e : Evidence) :
    review check_a83d2f297a4a_40 e = outcome check_a83d2f297a4a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_40.context = .yes ∧ e.party check_a83d2f297a4a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_40.action = .yes ∧ qualification check_a83d2f297a4a_40 e = .yes :=
  review_iff check_a83d2f297a4a_40 e
example : tests check_a83d2f297a4a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
