import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十七条（节选）　举行集会、游行、示威，必须按照批准的内容和方式进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8fdd60fcc0de_27 : Rule :=
  ⟨"举行集会、游行、示威，", "本分句依上下文确定的适用主体", "", "按照批准的内容和方式进行", .duty⟩
theorem rule_8fdd60fcc0de_27 (e : Evidence) :
    review check_8fdd60fcc0de_27 e = outcome check_8fdd60fcc0de_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fdd60fcc0de_27.context = .yes ∧ e.party check_8fdd60fcc0de_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fdd60fcc0de_27.action = .yes ∧ qualification check_8fdd60fcc0de_27 e = .yes :=
  review_iff check_8fdd60fcc0de_27 e
example : tests check_8fdd60fcc0de_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第六条（节选）　乡镇的人民代表大会设专职主席，并可以设副主席一人至二人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5e05bcc8fbce_6 : Rule :=
  ⟨"乡镇的人民代表大会设专职主席，并", "本分句依上下文确定的适用主体", "", "设副主席一人至二人", .choice⟩
theorem rule_5e05bcc8fbce_6 (e : Evidence) :
    review check_5e05bcc8fbce_6 e = outcome check_5e05bcc8fbce_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e05bcc8fbce_6.context = .yes ∧ e.party check_5e05bcc8fbce_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e05bcc8fbce_6.action = .yes ∧ qualification check_5e05bcc8fbce_6 e = .yes :=
  review_iff check_5e05bcc8fbce_6 e
example : tests check_5e05bcc8fbce_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第二十四条（节选）　云台山景区内交通、服务等经营单位和个人，应当在指定地点和划定范围进行经营活动，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9d14d090eaf7_24 : Rule :=
  ⟨"云台山景区内交通、服务等经营单位和个人，", "本分句依上下文确定的适用主体", "", "在指定地点和划定范围进行经营活动", .duty⟩
theorem rule_9d14d090eaf7_24 (e : Evidence) :
    review check_9d14d090eaf7_24 e = outcome check_9d14d090eaf7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d14d090eaf7_24.context = .yes ∧ e.party check_9d14d090eaf7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d14d090eaf7_24.action = .yes ∧ qualification check_9d14d090eaf7_24 e = .yes :=
  review_iff check_9d14d090eaf7_24 e
example : tests check_9d14d090eaf7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十一条（节选）　县级以上人民政府有关部门及其工作人员对高新技术企业进行检查，不得违反有关法律、法规的规定，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5e5278600723_51 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员对高新技术企业进行检查，", "本分句依上下文确定的适用主体", "", "违反有关法律、法规的规定", .ban⟩
theorem rule_5e5278600723_51 (e : Evidence) :
    review check_5e5278600723_51 e = outcome check_5e5278600723_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e5278600723_51.context = .yes ∧ e.party check_5e5278600723_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e5278600723_51.action = .yes ∧ qualification check_5e5278600723_51 e = .yes :=
  review_iff check_5e5278600723_51 e
example : tests check_5e5278600723_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十一条（节选）　税务机关、有关部门和单位及其工作人员对通过涉税信息交换与共享知悉的国家秘密、商业秘密和个人隐私，依法负有保密义务，不得将涉税信息用于履行法定职责之外的用途。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79443357d75e_11 : Rule :=
  ⟨"税务机关、有关部门和单位及其工作人员对通过涉税信息交换与共享知悉的国家秘密、商业秘密和个人隐私，依法负有保密义务，", "本分句依上下文确定的适用主体", "", "将涉税信息用于履行法定职责之外的用途", .ban⟩
theorem rule_79443357d75e_11 (e : Evidence) :
    review check_79443357d75e_11 e = outcome check_79443357d75e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_79443357d75e_11.context = .yes ∧ e.party check_79443357d75e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79443357d75e_11.action = .yes ∧ qualification check_79443357d75e_11 e = .yes :=
  review_iff check_79443357d75e_11 e
example : tests check_79443357d75e_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第十五条（节选）　县级以上公安机关为了公共安全的需要，经征得国家机关、企事业单位或者其他组织同意，可以对其投资建设的技防系统实行联网。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c5560bdb8e23_15 : Rule :=
  ⟨"县级以上公安机关为了公共安全的需要，经征得国家机关、企事业单位或者其他组织同意，", "本分句依上下文确定的适用主体", "", "对其投资建设的技防系统实行联网", .choice⟩
theorem rule_c5560bdb8e23_15 (e : Evidence) :
    review check_c5560bdb8e23_15 e = outcome check_c5560bdb8e23_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5560bdb8e23_15.context = .yes ∧ e.party check_c5560bdb8e23_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5560bdb8e23_15.action = .yes ∧ qualification check_c5560bdb8e23_15 e = .yes :=
  review_iff check_c5560bdb8e23_15 e
example : tests check_c5560bdb8e23_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十二条（节选）　在农村公路大中型桥梁和渡口周围二百米、农村公路隧道上方和洞口外一百米范围内，以及在县道的公路用地范围外缘向外一百米、乡道的公路用地范围外缘向外五十米、村道边沟（截水沟、坡脚护坡道）外缘向外二十米范围内不得挖砂、采石、取土、倾倒废弃物，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9104310cc12f_42 : Rule :=
  ⟨"在农村公路大中型桥梁和渡口周围二百米、农村公路隧道上方和洞口外一百米范围内，以及在县道的公路用地范围外缘向外一百米、乡道的公路用地范围外缘向外五十米、村道边沟（截水沟、坡脚护坡道）外缘向外二十米范围内", "本分句依上下文确定的适用主体", "", "挖砂、采石、取土、倾倒废弃物", .ban⟩
theorem rule_9104310cc12f_42 (e : Evidence) :
    review check_9104310cc12f_42 e = outcome check_9104310cc12f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9104310cc12f_42.context = .yes ∧ e.party check_9104310cc12f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9104310cc12f_42.action = .yes ∧ qualification check_9104310cc12f_42 e = .yes :=
  review_iff check_9104310cc12f_42 e
example : tests check_9104310cc12f_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十九条（节选）　司法鉴定人只能在一个司法鉴定机构中执业，但可以接受其他司法鉴定机构的聘请，从事特定事项的司法鉴定活动。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3a4547c00b5_19 : Rule :=
  ⟨"司法鉴定人只能在一个司法鉴定机构中执业，但", "本分句依上下文确定的适用主体", "", "接受其他司法鉴定机构的聘请，从事特定事项的司法鉴定活动", .choice⟩
theorem rule_d3a4547c00b5_19 (e : Evidence) :
    review check_d3a4547c00b5_19 e = outcome check_d3a4547c00b5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3a4547c00b5_19.context = .yes ∧ e.party check_d3a4547c00b5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3a4547c00b5_19.action = .yes ∧ qualification check_d3a4547c00b5_19 e = .yes :=
  review_iff check_d3a4547c00b5_19 e
example : tests check_d3a4547c00b5_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十一条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e172c3ca7463_21 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_e172c3ca7463_21 (e : Evidence) :
    review check_e172c3ca7463_21 e = outcome check_e172c3ca7463_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e172c3ca7463_21.context = .yes ∧ e.party check_e172c3ca7463_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e172c3ca7463_21.action = .yes ∧ qualification check_e172c3ca7463_21 e = .yes :=
  review_iff check_e172c3ca7463_21 e
example : tests check_e172c3ca7463_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十四条（节选）　选举乡级人民代表大会代表，农村以行政村为单位划分选区，居住分散或者人口较少的山区，也可以由相邻的几个行政村划为一个选区；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e172c3ca7463_24 : Rule :=
  ⟨"选举乡级人民代表大会代表，农村以行政村为单位划分选区，居住分散或者人口较少的山区，也", "本分句依上下文确定的适用主体", "", "由相邻的几个行政村划为一个选区", .choice⟩
theorem rule_e172c3ca7463_24 (e : Evidence) :
    review check_e172c3ca7463_24 e = outcome check_e172c3ca7463_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e172c3ca7463_24.context = .yes ∧ e.party check_e172c3ca7463_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e172c3ca7463_24.action = .yes ∧ qualification check_e172c3ca7463_24 e = .yes :=
  review_iff check_e172c3ca7463_24 e
example : tests check_e172c3ca7463_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第八条（节选）　公民、法人和其他组织有依法保护文物的义务，有权检举、控告和制止盗掘、盗窃、走私、倒卖、破坏文物等违法行为。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25ba3f7da0ea_8 : Rule :=
  ⟨"公民、法人和其他组织有依法保护文物的义务，", "本分句依上下文确定的适用主体", "", "检举、控告和制止盗掘、盗窃、走私、倒卖、破坏文物等违法行为", .right⟩
theorem rule_25ba3f7da0ea_8 (e : Evidence) :
    review check_25ba3f7da0ea_8 e = outcome check_25ba3f7da0ea_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_25ba3f7da0ea_8.context = .yes ∧ e.party check_25ba3f7da0ea_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25ba3f7da0ea_8.action = .yes ∧ qualification check_25ba3f7da0ea_8 e = .yes :=
  review_iff check_25ba3f7da0ea_8 e
example : tests check_25ba3f7da0ea_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十七条（节选）　依照国家有关规定设立的森林公安机关，负责维护辖区内的社会治安秩序，保护森林资源，并可以依照《森林法》的规定代行授权范围内的行政处罚权。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e22dfacb51db_17 : Rule :=
  ⟨"依照国家有关规定设立的森林公安机关，负责维护辖区内的社会治安秩序，保护森林资源，并", "本分句依上下文确定的适用主体", "", "依照《森林法》的规定代行授权范围内的行政处罚权", .choice⟩
theorem rule_e22dfacb51db_17 (e : Evidence) :
    review check_e22dfacb51db_17 e = outcome check_e22dfacb51db_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e22dfacb51db_17.context = .yes ∧ e.party check_e22dfacb51db_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e22dfacb51db_17.action = .yes ∧ qualification check_e22dfacb51db_17 e = .yes :=
  review_iff check_e22dfacb51db_17 e
example : tests check_e22dfacb51db_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十二条（节选）　矿山安全监督机构对于违反矿山安全法律、法规和危害职工安全健康的情况，有权向矿山企业、管理矿山企业的主管部门和有关单位发出《矿山安全监督意见通知书》，要求限期改正或解决。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6ecc53321c72_32 : Rule :=
  ⟨"矿山安全监督机构对于违反矿山安全法律、法规和危害职工安全健康的情况，", "本分句依上下文确定的适用主体", "", "向矿山企业、管理矿山企业的主管部门和有关单位发出《矿山安全监督意见通知书》，要求限期改正或解决", .right⟩
theorem rule_6ecc53321c72_32 (e : Evidence) :
    review check_6ecc53321c72_32 e = outcome check_6ecc53321c72_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ecc53321c72_32.context = .yes ∧ e.party check_6ecc53321c72_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ecc53321c72_32.action = .yes ∧ qualification check_6ecc53321c72_32 e = .yes :=
  review_iff check_6ecc53321c72_32 e
example : tests check_6ecc53321c72_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十八条（节选）　农业、林业行政主管部门应当认真组织实施对种子质量的监督检查，建立举报制度，接受群众投诉和举报，并及时查处种子违法案件，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_58f859f8a158_18 : Rule :=
  ⟨"本条适用范围与共同条件", "农业、林业行政主管部门", "", "认真组织实施对种子质量的监督检查，建立举报制度，接受群众投诉和举报，并及时查处种子违法案件", .duty⟩
theorem rule_58f859f8a158_18 (e : Evidence) :
    review check_58f859f8a158_18 e = outcome check_58f859f8a158_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f859f8a158_18.context = .yes ∧ e.party check_58f859f8a158_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f859f8a158_18.action = .yes ∧ qualification check_58f859f8a158_18 e = .yes :=
  review_iff check_58f859f8a158_18 e
example : tests check_58f859f8a158_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十条（节选）　在黄河干支流河道管理范围内依据已批复的规划、设计从事防洪工程建设、吹填固基、河道整治、航道整治、清淤疏浚及其它涉水工程建设活动或者应急抢险需要涉及采砂取土的，不需要办理河道采砂许可证，但应当在项目实施方案中明确河砂开采、堆放、处置等方面要求，所产生砂石按照有关规定处置，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cc19201a494_40 : Rule :=
  ⟨"在黄河干支流河道管理范围内依据已批复的规划、设计从事防洪工程建设、吹填固基、河道整治、航道整治、清淤疏浚及其它涉水工程建设活动或者应急抢险需要涉及采砂取土的，不需要办理河道采砂许可证，但", "本分句依上下文确定的适用主体", "", "在项目实施方案中明确河砂开采、堆放、处置等方面要求，所产生砂石按照有关规定处置", .duty⟩
theorem rule_4cc19201a494_40 (e : Evidence) :
    review check_4cc19201a494_40 e = outcome check_4cc19201a494_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cc19201a494_40.context = .yes ∧ e.party check_4cc19201a494_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cc19201a494_40.action = .yes ∧ qualification check_4cc19201a494_40 e = .yes :=
  review_iff check_4cc19201a494_40 e
example : tests check_4cc19201a494_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十条（节选）　上级地质矿产管理部门对下级地质矿产管理部门违法或者不适当的行政管理行为，有权予以改变或者撤销。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_82a48a07c49f_50 : Rule :=
  ⟨"上级地质矿产管理部门对下级地质矿产管理部门违法或者不适当的行政管理行为，", "本分句依上下文确定的适用主体", "", "予以改变或者撤销", .right⟩
theorem rule_82a48a07c49f_50 (e : Evidence) :
    review check_82a48a07c49f_50 e = outcome check_82a48a07c49f_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_82a48a07c49f_50.context = .yes ∧ e.party check_82a48a07c49f_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82a48a07c49f_50.action = .yes ∧ qualification check_82a48a07c49f_50 e = .yes :=
  review_iff check_82a48a07c49f_50 e
example : tests check_82a48a07c49f_50 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十六条（节选）　县级以上人民政府文化和旅游主管部门及有关部门依法对旅游经营活动实施监督检查，有权对涉嫌违法行为调查取证，并及时向社会公告监督检查情况。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a12a0ee0679_86 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门及有关部门依法对旅游经营活动实施监督检查，", "本分句依上下文确定的适用主体", "", "对涉嫌违法行为调查取证，并及时向社会公告监督检查情况", .right⟩
theorem rule_3a12a0ee0679_86 (e : Evidence) :
    review check_3a12a0ee0679_86 e = outcome check_3a12a0ee0679_86.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a12a0ee0679_86.context = .yes ∧ e.party check_3a12a0ee0679_86.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a12a0ee0679_86.action = .yes ∧ qualification check_3a12a0ee0679_86 e = .yes :=
  review_iff check_3a12a0ee0679_86 e
example : tests check_3a12a0ee0679_86 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十五条（节选）　具有历史文化价值的水利工程，县级以上人民政府应当按照其原有的功能、建筑特点和历史风貌进行保护和管理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f39e607db339_35 : Rule :=
  ⟨"具有历史文化价值的水利工程", "县级以上人民政府", "", "按照其原有的功能、建筑特点和历史风貌进行保护和管理", .duty⟩
theorem rule_f39e607db339_35 (e : Evidence) :
    review check_f39e607db339_35 e = outcome check_f39e607db339_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f39e607db339_35.context = .yes ∧ e.party check_f39e607db339_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f39e607db339_35.action = .yes ∧ qualification check_f39e607db339_35 e = .yes :=
  review_iff check_f39e607db339_35 e
example : tests check_f39e607db339_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第五十四条（节选）　消防车辆在执行扑救火灾或者其他应急救援任务中，指挥员有权决定对占用消防车通道的车辆或者其他障碍物实施强制让道或者清除。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c61207ddad50_54 : Rule :=
  ⟨"消防车辆在执行扑救火灾或者其他应急救援任务中，指挥员", "本分句依上下文确定的适用主体", "", "决定对占用消防车通道的车辆或者其他障碍物实施强制让道或者清除", .right⟩
theorem rule_c61207ddad50_54 (e : Evidence) :
    review check_c61207ddad50_54 e = outcome check_c61207ddad50_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_54.context = .yes ∧ e.party check_c61207ddad50_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_54.action = .yes ∧ qualification check_c61207ddad50_54 e = .yes :=
  review_iff check_c61207ddad50_54 e
example : tests check_c61207ddad50_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第五十五条（节选）　志愿消防队员在工作时间参加灭火与应急救援的，其所在单位不得扣发工资、福利。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c61207ddad50_55 : Rule :=
  ⟨"志愿消防队员在工作时间参加灭火与应急救援的", "其所在单位", "", "扣发工资、福利", .ban⟩
theorem rule_c61207ddad50_55 (e : Evidence) :
    review check_c61207ddad50_55 e = outcome check_c61207ddad50_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_55.context = .yes ∧ e.party check_c61207ddad50_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_55.action = .yes ∧ qualification check_c61207ddad50_55 e = .yes :=
  review_iff check_c61207ddad50_55 e
example : tests check_c61207ddad50_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十五条（节选）　业主公约或者管理规约应当弘扬社会主义核心价值观，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f97e84ca3def_25 : Rule :=
  ⟨"本条适用范围与共同条件", "业主公约或者管理规约", "", "弘扬社会主义核心价值观", .duty⟩
theorem rule_f97e84ca3def_25 (e : Evidence) :
    review check_f97e84ca3def_25 e = outcome check_f97e84ca3def_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97e84ca3def_25.context = .yes ∧ e.party check_f97e84ca3def_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97e84ca3def_25.action = .yes ∧ qualification check_f97e84ca3def_25 e = .yes :=
  review_iff check_f97e84ca3def_25 e
example : tests check_f97e84ca3def_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十一条（节选）　禁止无种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定生产经营种畜禽或者商品代仔畜、雏禽。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f4d2cdaac189_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "无种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定生产经营种畜禽或者商品代仔畜、雏禽", .ban⟩
theorem rule_f4d2cdaac189_21 (e : Evidence) :
    review check_f4d2cdaac189_21 e = outcome check_f4d2cdaac189_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4d2cdaac189_21.context = .yes ∧ e.party check_f4d2cdaac189_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4d2cdaac189_21.action = .yes ∧ qualification check_f4d2cdaac189_21 e = .yes :=
  review_iff check_f4d2cdaac189_21 e
example : tests check_f4d2cdaac189_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六十一条（节选）　网络使用者应当遵守法律法规的规定，遵守公共秩序，尊重社会公德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_414b8e932f98_61 : Rule :=
  ⟨"本条适用范围与共同条件", "网络使用者", "", "遵守法律法规的规定，遵守公共秩序，尊重社会公德", .duty⟩
theorem rule_414b8e932f98_61 (e : Evidence) :
    review check_414b8e932f98_61 e = outcome check_414b8e932f98_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_414b8e932f98_61.context = .yes ∧ e.party check_414b8e932f98_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414b8e932f98_61.action = .yes ∧ qualification check_414b8e932f98_61 e = .yes :=
  review_iff check_414b8e932f98_61 e
example : tests check_414b8e932f98_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十五条（节选）　卫生健康、药品监督管理等行政部门发现有违反本条例的行为，应当按照本部门的职责依法查处，并及时互相通报。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_009fc2d4fca4_15 : Rule :=
  ⟨"卫生健康、药品监督管理等行政部门发现有违反本条例的行为，", "本分句依上下文确定的适用主体", "", "按照本部门的职责依法查处，并及时互相通报", .duty⟩
theorem rule_009fc2d4fca4_15 (e : Evidence) :
    review check_009fc2d4fca4_15 e = outcome check_009fc2d4fca4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_009fc2d4fca4_15.context = .yes ∧ e.party check_009fc2d4fca4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_009fc2d4fca4_15.action = .yes ∧ qualification check_009fc2d4fca4_15 e = .yes :=
  review_iff check_009fc2d4fca4_15 e
example : tests check_009fc2d4fca4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十九条（节选）　吸毒人员可以自行到具有资质的戒毒医疗机构、强制隔离戒毒场所或者戒毒康复场所接受戒毒治疗。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfdbd5f9f651_29 : Rule :=
  ⟨"本条适用范围与共同条件", "吸毒人员", "自行", "到具有资质的戒毒医疗机构、强制隔离戒毒场所或者戒毒康复场所接受戒毒治疗", .choice⟩
theorem rule_cfdbd5f9f651_29 (e : Evidence) :
    review check_cfdbd5f9f651_29 e = outcome check_cfdbd5f9f651_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_29.context = .yes ∧ e.party check_cfdbd5f9f651_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_29.action = .yes ∧ qualification check_cfdbd5f9f651_29 e = .yes :=
  review_iff check_cfdbd5f9f651_29 e
example : tests check_cfdbd5f9f651_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第七条（节选）　各级人民政府、政府统计机构和有关部门以及各单位的负责人不得自行修改统计机构和统计人员依法搜集、整理的统计资料，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13b32714f667_7 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府、政府统计机构和有关部门以及各单位的负责人", "自行", "修改统计机构和统计人员依法搜集、整理的统计资料", .ban⟩
theorem rule_13b32714f667_7 (e : Evidence) :
    review check_13b32714f667_7 e = outcome check_13b32714f667_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b32714f667_7.context = .yes ∧ e.party check_13b32714f667_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b32714f667_7.action = .yes ∧ qualification check_13b32714f667_7 e = .yes :=
  review_iff check_13b32714f667_7 e
example : tests check_13b32714f667_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第八条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，必须依照统计法律、法规和统计调查制度等规定，真实、准确、完整、及时地提供统计调查所需的资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13b32714f667_8 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", "本分句依上下文确定的适用主体", "", "依照统计法律、法规和统计调查制度等规定，真实、准确、完整、及时地提供统计调查所需的资料", .duty⟩
theorem rule_13b32714f667_8 (e : Evidence) :
    review check_13b32714f667_8 e = outcome check_13b32714f667_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b32714f667_8.context = .yes ∧ e.party check_13b32714f667_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b32714f667_8.action = .yes ∧ qualification check_13b32714f667_8 e = .yes :=
  review_iff check_13b32714f667_8 e
example : tests check_13b32714f667_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十四条（节选）　公共供水企业收取的城镇非居民用水超定额累进加价水费，应当用于供水管网节水改造、完善计量设施和水质提升等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e4c26197269_44 : Rule :=
  ⟨"公共供水企业收取的城镇非居民用水超定额累进加价水费，", "本分句依上下文确定的适用主体", "", "用于供水管网节水改造、完善计量设施和水质提升等", .duty⟩
theorem rule_4e4c26197269_44 (e : Evidence) :
    review check_4e4c26197269_44 e = outcome check_4e4c26197269_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e4c26197269_44.context = .yes ∧ e.party check_4e4c26197269_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e4c26197269_44.action = .yes ∧ qualification check_4e4c26197269_44 e = .yes :=
  review_iff check_4e4c26197269_44 e
example : tests check_4e4c26197269_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十六条（节选）　违法期间的经营额，可以按照同期的纳税额予以推定，并计算出违法所得。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_12406aee531a_46 : Rule :=
  ⟨"违法期间的经营额，", "本分句依上下文确定的适用主体", "", "按照同期的纳税额予以推定，并计算出违法所得", .choice⟩
theorem rule_12406aee531a_46 (e : Evidence) :
    review check_12406aee531a_46 e = outcome check_12406aee531a_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_12406aee531a_46.context = .yes ∧ e.party check_12406aee531a_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12406aee531a_46.action = .yes ∧ qualification check_12406aee531a_46 e = .yes :=
  review_iff check_12406aee531a_46 e
example : tests check_12406aee531a_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十三条（节选）　擅自加大动力、提高速度、扩大外观尺寸等违反国家规定标准的具有助力装置的非机动车不得上道路行驶。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3964195a0ce9_13 : Rule :=
  ⟨"擅自加大动力、提高速度、扩大外观尺寸等违反国家规定标准的具有助力装置的非机动车", "本分句依上下文确定的适用主体", "", "上道路行驶", .ban⟩
theorem rule_3964195a0ce9_13 (e : Evidence) :
    review check_3964195a0ce9_13 e = outcome check_3964195a0ce9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_13.context = .yes ∧ e.party check_3964195a0ce9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_13.action = .yes ∧ qualification check_3964195a0ce9_13 e = .yes :=
  review_iff check_3964195a0ce9_13 e
example : tests check_3964195a0ce9_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十六条（节选）　行人应当按照交通信号指示通行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3964195a0ce9_36 : Rule :=
  ⟨"行人", "本分句依上下文确定的适用主体", "", "按照交通信号指示通行", .duty⟩
theorem rule_3964195a0ce9_36 (e : Evidence) :
    review check_3964195a0ce9_36 e = outcome check_3964195a0ce9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_36.context = .yes ∧ e.party check_3964195a0ce9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_36.action = .yes ∧ qualification check_3964195a0ce9_36 e = .yes :=
  review_iff check_3964195a0ce9_36 e
example : tests check_3964195a0ce9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
