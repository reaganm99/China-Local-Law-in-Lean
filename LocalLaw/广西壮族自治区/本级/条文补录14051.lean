import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十六条（节选）　国家规定限额以下的货物和服务采购项目、工程采购项目，适宜由中小企业提供的，应当专门面向中小企业采购。
触发事实下的义务记录
-/
def check_1d5c2d7c2c8b_36 : Rule :=
  ⟨"国家规定限额以下的货物和服务采购项目、工程采购项目，适宜由中小企业提供的", "", "专门面向中小企业采购", .condition, .duty⟩
theorem rule_1d5c2d7c2c8b_36 (e : Evidence) :
    review check_1d5c2d7c2c8b_36 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1d5c2d7c2c8b_36.condition = .yes ∧
      e.sameSubject check_1d5c2d7c2c8b_36.subject = .yes ∧ stageFact check_1d5c2d7c2c8b_36 e = .yes ∧
      e.occurrence check_1d5c2d7c2c8b_36.action = .yes :=
  positive_iff check_1d5c2d7c2c8b_36 e
example : tests check_1d5c2d7c2c8b_36 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十二条（节选）　答复代表前，应当经单位主要负责人审定，并向领衔督办负责人汇报。
前置时点下的义务记录
-/
def check_0dc394c97bb9_42 : Rule :=
  ⟨"答复代表前", "", "经单位主要负责人审定，并向领衔督办负责人汇报", .before, .duty⟩
theorem rule_0dc394c97bb9_42 (e : Evidence) :
    review check_0dc394c97bb9_42 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0dc394c97bb9_42.condition = .yes ∧
      e.sameSubject check_0dc394c97bb9_42.subject = .yes ∧ stageFact check_0dc394c97bb9_42 e = .yes ∧
      e.occurrence check_0dc394c97bb9_42.action = .yes :=
  positive_iff check_0dc394c97bb9_42 e
example : tests check_0dc394c97bb9_42 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十六条（节选）　上级监管部门已经实施抽查的，下级监管部门不得重复抽查。
触发事实下的禁令记录
-/
def check_07de1756cc35_56 : Rule :=
  ⟨"上级监管部门已经实施抽查的", "下级监管部门", "重复抽查", .condition, .ban⟩
theorem rule_07de1756cc35_56 (e : Evidence) :
    review check_07de1756cc35_56 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_07de1756cc35_56.condition = .yes ∧
      e.sameSubject check_07de1756cc35_56.subject = .yes ∧ stageFact check_07de1756cc35_56 e = .yes ∧
      e.occurrence check_07de1756cc35_56.action = .yes :=
  positive_iff check_07de1756cc35_56 e
example : tests check_07de1756cc35_56 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十六条（节选）　以出让方式供应房地产开发用地的，《房地产开发项目建设条件意见书》应当作为制定土地使用权出让方案的主要内容之一。
触发事实下的义务记录
-/
def check_9dd09d1d19e5_16 : Rule :=
  ⟨"以出让方式供应房地产开发用地的", "《房地产开发项目建设条件意见书》", "作为制定土地使用权出让方案的主要内容之一", .condition, .duty⟩
theorem rule_9dd09d1d19e5_16 (e : Evidence) :
    review check_9dd09d1d19e5_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9dd09d1d19e5_16.condition = .yes ∧
      e.sameSubject check_9dd09d1d19e5_16.subject = .yes ∧ stageFact check_9dd09d1d19e5_16 e = .yes ∧
      e.occurrence check_9dd09d1d19e5_16.action = .yes :=
  positive_iff check_9dd09d1d19e5_16 e
example : tests check_9dd09d1d19e5_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十五条（节选）　属于未征收的公路用地，交通运输主管部门或者公路管理机构实施路政管理时，应当尊重土地使用权人的合法权益。
办理场合下的义务记录
-/
def check_88f858509487_15 : Rule :=
  ⟨"属于未征收的公路用地，交通运输主管部门或者公路管理机构实施路政管理时", "", "尊重土地使用权人的合法权益", .during, .duty⟩
theorem rule_88f858509487_15 (e : Evidence) :
    review check_88f858509487_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_88f858509487_15.condition = .yes ∧
      e.sameSubject check_88f858509487_15.subject = .yes ∧ stageFact check_88f858509487_15 e = .yes ∧
      e.occurrence check_88f858509487_15.action = .yes :=
  positive_iff check_88f858509487_15 e
example : tests check_88f858509487_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十四条（节选）　农业技术推广机构、农业科研单位、有关学校以及科技人员，以技术转让、技术服务和技术承包等形式提供农业技术的，可以实行有偿服务，其合法权益受法律保护。
触发事实下的可选路径记录
-/
def check_6397d64f1279_14 : Rule :=
  ⟨"农业技术推广机构、农业科研单位、有关学校以及科技人员，以技术转让、技术服务和技术承包等形式提供农业技术的", "", "实行有偿服务，其合法权益受法律保护", .condition, .option⟩
theorem rule_6397d64f1279_14 (e : Evidence) :
    review check_6397d64f1279_14 e = .selected ↔ e.scope = .yes ∧ e.facts check_6397d64f1279_14.condition = .yes ∧
      e.sameSubject check_6397d64f1279_14.subject = .yes ∧ stageFact check_6397d64f1279_14 e = .yes ∧
      e.occurrence check_6397d64f1279_14.action = .yes :=
  positive_iff check_6397d64f1279_14 e
example : tests check_6397d64f1279_14 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十八条（节选）　居民委员会组织讨论同驻社区单位有关的问题，需要驻社区单位参加会议时，驻社区单位应当派代表参加。
办理场合下的义务记录
-/
def check_f322ead241b9_28 : Rule :=
  ⟨"居民委员会组织讨论同驻社区单位有关的问题，需要驻社区单位参加会议时", "驻社区单位", "派代表参加", .during, .duty⟩
theorem rule_f322ead241b9_28 (e : Evidence) :
    review check_f322ead241b9_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f322ead241b9_28.condition = .yes ∧
      e.sameSubject check_f322ead241b9_28.subject = .yes ∧ stageFact check_f322ead241b9_28 e = .yes ∧
      e.occurrence check_f322ead241b9_28.action = .yes :=
  positive_iff check_f322ead241b9_28 e
example : tests check_f322ead241b9_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十三条（节选）　商品林的所有权及其林地使用权以及依法允许转让的其他林地使用权设定抵押的，当事人应当依法办理抵押登记。
触发事实下的义务记录
-/
def check_62b6d113b4d1_13 : Rule :=
  ⟨"商品林的所有权及其林地使用权以及依法允许转让的其他林地使用权设定抵押的", "当事人", "依法办理抵押登记", .condition, .duty⟩
theorem rule_62b6d113b4d1_13 (e : Evidence) :
    review check_62b6d113b4d1_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_62b6d113b4d1_13.condition = .yes ∧
      e.sameSubject check_62b6d113b4d1_13.subject = .yes ∧ stageFact check_62b6d113b4d1_13 e = .yes ∧
      e.occurrence check_62b6d113b4d1_13.action = .yes :=
  positive_iff check_62b6d113b4d1_13 e
example : tests check_62b6d113b4d1_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二条（节选）　在本自治区行政区域内从事建设工程（以下简称工程）勘察设计活动以及对工程勘察设计活动进行监督管理的，应当遵守本条例。
触发事实下的义务记录
-/
def check_992dd5d68951_2 : Rule :=
  ⟨"在本自治区行政区域内从事建设工程（以下简称工程）勘察设计活动以及对工程勘察设计活动进行监督管理的", "", "遵守本条例", .condition, .duty⟩
theorem rule_992dd5d68951_2 (e : Evidence) :
    review check_992dd5d68951_2 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_992dd5d68951_2.condition = .yes ∧
      e.sameSubject check_992dd5d68951_2.subject = .yes ∧ stageFact check_992dd5d68951_2 e = .yes ∧
      e.occurrence check_992dd5d68951_2.action = .yes :=
  positive_iff check_992dd5d68951_2 e
example : tests check_992dd5d68951_2 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十四条（节选）　经批准使用的无居民海岛使用权期限届满，使用权人需要继续使用无居民海岛的，应当在期限届满两个月前向原批准用岛的人民政府申请续期。
触发事实下的义务记录
-/
def check_33235bf33820_24 : Rule :=
  ⟨"经批准使用的无居民海岛使用权期限届满，使用权人需要继续使用无居民海岛的", "", "在期限届满两个月前向原批准用岛的人民政府申请续期", .condition, .duty⟩
theorem rule_33235bf33820_24 (e : Evidence) :
    review check_33235bf33820_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_33235bf33820_24.condition = .yes ∧
      e.sameSubject check_33235bf33820_24.subject = .yes ∧ stageFact check_33235bf33820_24 e = .yes ∧
      e.occurrence check_33235bf33820_24.action = .yes :=
  positive_iff check_33235bf33820_24 e
example : tests check_33235bf33820_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十一条（节选）　利用堤顶、坝顶、水闸、渠岸、护堤地兼做公路的，应当符合防洪和相关技术要求，并经水行政主管部门批准。
触发事实下的义务记录
-/
def check_2a70b631d5a6_31 : Rule :=
  ⟨"利用堤顶、坝顶、水闸、渠岸、护堤地兼做公路的", "", "符合防洪和相关技术要求，并经水行政主管部门批准", .condition, .duty⟩
theorem rule_2a70b631d5a6_31 (e : Evidence) :
    review check_2a70b631d5a6_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2a70b631d5a6_31.condition = .yes ∧
      e.sameSubject check_2a70b631d5a6_31.subject = .yes ∧ stageFact check_2a70b631d5a6_31 e = .yes ∧
      e.occurrence check_2a70b631d5a6_31.action = .yes :=
  positive_iff check_2a70b631d5a6_31 e
example : tests check_2a70b631d5a6_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十条（节选）　海域使用权期限届满，海域使用权人需要继续使用海域的，应当在期限届满两个月前向原批准用海的人民政府申请续期。
触发事实下的义务记录
-/
def check_ed6d36e39005_30 : Rule :=
  ⟨"海域使用权期限届满，海域使用权人需要继续使用海域的", "", "在期限届满两个月前向原批准用海的人民政府申请续期", .condition, .duty⟩
theorem rule_ed6d36e39005_30 (e : Evidence) :
    review check_ed6d36e39005_30 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ed6d36e39005_30.condition = .yes ∧
      e.sameSubject check_ed6d36e39005_30.subject = .yes ∧ stageFact check_ed6d36e39005_30 e = .yes ∧
      e.occurrence check_ed6d36e39005_30.action = .yes :=
  positive_iff check_ed6d36e39005_30 e
example : tests check_ed6d36e39005_30 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十八条（节选）　经营者按照国家、自治区的有关规定，对商品承担三包责任的，应当向消费者提供三包凭证并履行三包义务。
触发事实下的义务记录
-/
def check_806d2f66e240_18 : Rule :=
  ⟨"经营者按照国家、自治区的有关规定，对商品承担三包责任的", "", "向消费者提供三包凭证并履行三包义务", .condition, .duty⟩
theorem rule_806d2f66e240_18 (e : Evidence) :
    review check_806d2f66e240_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_806d2f66e240_18.condition = .yes ∧
      e.sameSubject check_806d2f66e240_18.subject = .yes ∧ stageFact check_806d2f66e240_18 e = .yes ∧
      e.occurrence check_806d2f66e240_18.action = .yes :=
  positive_iff check_806d2f66e240_18 e
example : tests check_806d2f66e240_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十条（节选）　经营者提供的商品或者服务不符合质量要求的，消费者可以依照法律、法规规定、当事人约定要求退货，或者要求经营者履行更换、修理等义务。
触发事实下的可选路径记录
-/
def check_806d2f66e240_20 : Rule :=
  ⟨"经营者提供的商品或者服务不符合质量要求的", "消费者", "依照法律、法规规定、当事人约定要求退货，或者要求经营者履行更换、修理等义务", .condition, .option⟩
theorem rule_806d2f66e240_20 (e : Evidence) :
    review check_806d2f66e240_20 e = .selected ↔ e.scope = .yes ∧ e.facts check_806d2f66e240_20.condition = .yes ∧
      e.sameSubject check_806d2f66e240_20.subject = .yes ∧ stageFact check_806d2f66e240_20 e = .yes ∧
      e.occurrence check_806d2f66e240_20.action = .yes :=
  positive_iff check_806d2f66e240_20 e
example : tests check_806d2f66e240_20 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十七条（节选）　港口岸线使用期限届满，岸线使用人需要继续使用的，应当于期限届满三十日前向原批准岸线使用的港口行政管理部门申请续期。
触发事实下的义务记录
-/
def check_e68db408a5d3_17 : Rule :=
  ⟨"港口岸线使用期限届满，岸线使用人需要继续使用的", "", "于期限届满三十日前向原批准岸线使用的港口行政管理部门申请续期", .condition, .duty⟩
theorem rule_e68db408a5d3_17 (e : Evidence) :
    review check_e68db408a5d3_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_e68db408a5d3_17.condition = .yes ∧
      e.sameSubject check_e68db408a5d3_17.subject = .yes ∧ stageFact check_e68db408a5d3_17 e = .yes ∧
      e.occurrence check_e68db408a5d3_17.action = .yes :=
  positive_iff check_e68db408a5d3_17 e
example : tests check_e68db408a5d3_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十九条（节选）　不符合规划的，不得批准建设。
触发事实下的禁令记录
-/
def check_7f50d9566151_49 : Rule :=
  ⟨"不符合规划的", "", "批准建设", .condition, .ban⟩
theorem rule_7f50d9566151_49 (e : Evidence) :
    review check_7f50d9566151_49 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_7f50d9566151_49.condition = .yes ∧
      e.sameSubject check_7f50d9566151_49.subject = .yes ∧ stageFact check_7f50d9566151_49 e = .yes ∧
      e.occurrence check_7f50d9566151_49.action = .yes :=
  positive_iff check_7f50d9566151_49 e
example : tests check_7f50d9566151_49 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十五条（节选）　前期物业服务合同和临时管理规约内容与示范文本内容不一致的，应当在备案时作出书面说明。
触发事实下的义务记录
-/
def check_d2c63f5fc350_45 : Rule :=
  ⟨"前期物业服务合同和临时管理规约内容与示范文本内容不一致的", "", "在备案时作出书面说明", .condition, .duty⟩
theorem rule_d2c63f5fc350_45 (e : Evidence) :
    review check_d2c63f5fc350_45 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d2c63f5fc350_45.condition = .yes ∧
      e.sameSubject check_d2c63f5fc350_45.subject = .yes ∧ stageFact check_d2c63f5fc350_45 e = .yes ∧
      e.occurrence check_d2c63f5fc350_45.action = .yes :=
  positive_iff check_d2c63f5fc350_45 e
example : tests check_d2c63f5fc350_45 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十六条（节选）　未进行承接查验的，不得交付使用。
触发事实下的禁令记录
-/
def check_d2c63f5fc350_46 : Rule :=
  ⟨"未进行承接查验的", "", "交付使用", .condition, .ban⟩
theorem rule_d2c63f5fc350_46 (e : Evidence) :
    review check_d2c63f5fc350_46 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_d2c63f5fc350_46.condition = .yes ∧
      e.sameSubject check_d2c63f5fc350_46.subject = .yes ∧ stageFact check_d2c63f5fc350_46 e = .yes ∧
      e.occurrence check_d2c63f5fc350_46.action = .yes :=
  positive_iff check_d2c63f5fc350_46 e
example : tests check_d2c63f5fc350_46 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十三条（节选）　建设单位出售物业时，不得承诺或者代物业服务人承诺或者约定减免物业费。
办理场合下的禁令记录
-/
def check_d2c63f5fc350_53 : Rule :=
  ⟨"建设单位出售物业时", "", "承诺或者代物业服务人承诺或者约定减免物业费", .during, .ban⟩
theorem rule_d2c63f5fc350_53 (e : Evidence) :
    review check_d2c63f5fc350_53 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_d2c63f5fc350_53.condition = .yes ∧
      e.sameSubject check_d2c63f5fc350_53.subject = .yes ∧ stageFact check_d2c63f5fc350_53 e = .yes ∧
      e.occurrence check_d2c63f5fc350_53.action = .yes :=
  positive_iff check_d2c63f5fc350_53 e
example : tests check_d2c63f5fc350_53 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十八条（节选）　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。
触发事实下的可选路径记录
-/
def check_d2c63f5fc350_58 : Rule :=
  ⟨"业主依照法定程序共同决定解聘物业服务人的", "", "解除物业服务合同", .condition, .option⟩
theorem rule_d2c63f5fc350_58 (e : Evidence) :
    review check_d2c63f5fc350_58 e = .selected ↔ e.scope = .yes ∧ e.facts check_d2c63f5fc350_58.condition = .yes ∧
      e.sameSubject check_d2c63f5fc350_58.subject = .yes ∧ stageFact check_d2c63f5fc350_58 e = .yes ∧
      e.occurrence check_d2c63f5fc350_58.action = .yes :=
  positive_iff check_d2c63f5fc350_58 e
example : tests check_d2c63f5fc350_58 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十四条（节选）　责任人不履行维修养护义务的，可以由物业服务人报经业主委员会同意，或者按照临时管理规约、管理规约的规定，代为维修、养护，费用由责任人承担。
触发事实下的可选路径记录
-/
def check_d2c63f5fc350_84 : Rule :=
  ⟨"责任人不履行维修养护义务的", "", "由物业服务人报经业主委员会同意，或者按照临时管理规约、管理规约的规定，代为维修、养护，费用由责任人承担", .condition, .option⟩
theorem rule_d2c63f5fc350_84 (e : Evidence) :
    review check_d2c63f5fc350_84 e = .selected ↔ e.scope = .yes ∧ e.facts check_d2c63f5fc350_84.condition = .yes ∧
      e.sameSubject check_d2c63f5fc350_84.subject = .yes ∧ stageFact check_d2c63f5fc350_84 e = .yes ∧
      e.occurrence check_d2c63f5fc350_84.action = .yes :=
  positive_iff check_d2c63f5fc350_84 e
example : tests check_d2c63f5fc350_84 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十五条（节选）　在电梯轿厢内加装电子显示屏等设备的，应当按照电梯安全技术规范以及相关标准的要求施工。
触发事实下的义务记录
-/
def check_aa9480b84d91_25 : Rule :=
  ⟨"在电梯轿厢内加装电子显示屏等设备的", "", "按照电梯安全技术规范以及相关标准的要求施工", .condition, .duty⟩
theorem rule_aa9480b84d91_25 (e : Evidence) :
    review check_aa9480b84d91_25 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_aa9480b84d91_25.condition = .yes ∧
      e.sameSubject check_aa9480b84d91_25.subject = .yes ∧ stageFact check_aa9480b84d91_25 e = .yes ∧
      e.occurrence check_aa9480b84d91_25.action = .yes :=
  positive_iff check_aa9480b84d91_25 e
example : tests check_aa9480b84d91_25 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十三条（节选）　经自治区人民政府有关部门评估，确因国家重大项目、防灾减灾等需要占用红树林湿地的，用地单位应当进行环境影响评价、不可避让性论证等，依法办理用地、用海审批手续。
触发事实下的义务记录
-/
def check_22f85990662f_23 : Rule :=
  ⟨"经自治区人民政府有关部门评估，确因国家重大项目、防灾减灾等需要占用红树林湿地的", "用地单位", "进行环境影响评价、不可避让性论证等，依法办理用地、用海审批手续", .condition, .duty⟩
theorem rule_22f85990662f_23 (e : Evidence) :
    review check_22f85990662f_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_22f85990662f_23.condition = .yes ∧
      e.sameSubject check_22f85990662f_23.subject = .yes ∧ stageFact check_22f85990662f_23 e = .yes ∧
      e.occurrence check_22f85990662f_23.action = .yes :=
  positive_iff check_22f85990662f_23 e
example : tests check_22f85990662f_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十四条（节选）　通航建筑物所在的水工程需大幅度减流或者大流量泄水的，应当提前报告交通运输主管部门和海事管理机构，给船舶避让留出合理的时间。
触发事实下的义务记录
-/
def check_d04208e346a6_24 : Rule :=
  ⟨"通航建筑物所在的水工程需大幅度减流或者大流量泄水的", "", "提前报告交通运输主管部门和海事管理机构，给船舶避让留出合理的时间", .condition, .duty⟩
theorem rule_d04208e346a6_24 (e : Evidence) :
    review check_d04208e346a6_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d04208e346a6_24.condition = .yes ∧
      e.sameSubject check_d04208e346a6_24.subject = .yes ∧ stageFact check_d04208e346a6_24 e = .yes ∧
      e.occurrence check_d04208e346a6_24.action = .yes :=
  positive_iff check_d04208e346a6_24 e
example : tests check_d04208e346a6_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十八条（节选）　车辆在高速公路上发生故障时，不得在车道内或者骑、轧车行道分界线检修车辆。
办理场合下的禁令记录
-/
def check_2ae4e0e4396f_38 : Rule :=
  ⟨"车辆在高速公路上发生故障时", "", "在车道内或者骑、轧车行道分界线检修车辆", .during, .ban⟩
theorem rule_2ae4e0e4396f_38 (e : Evidence) :
    review check_2ae4e0e4396f_38 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_2ae4e0e4396f_38.condition = .yes ∧
      e.sameSubject check_2ae4e0e4396f_38.subject = .yes ∧ stageFact check_2ae4e0e4396f_38 e = .yes ∧
      e.occurrence check_2ae4e0e4396f_38.action = .yes :=
  positive_iff check_2ae4e0e4396f_38 e
example : tests check_2ae4e0e4396f_38 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二条（节选）　在本自治区行政区域内从事道路旅客运输经营（以下简称客运经营）、道路货物运输经营（以下简称货运经营）和道路运输相关业务的，应当遵守本条例。
触发事实下的义务记录
-/
def check_80f6237fcd7d_2 : Rule :=
  ⟨"在本自治区行政区域内从事道路旅客运输经营（以下简称客运经营）、道路货物运输经营（以下简称货运经营）和道路运输相关业务的", "", "遵守本条例", .condition, .duty⟩
theorem rule_80f6237fcd7d_2 (e : Evidence) :
    review check_80f6237fcd7d_2 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_80f6237fcd7d_2.condition = .yes ∧
      e.sameSubject check_80f6237fcd7d_2.subject = .yes ∧ stageFact check_80f6237fcd7d_2 e = .yes ∧
      e.occurrence check_80f6237fcd7d_2.action = .yes :=
  positive_iff check_80f6237fcd7d_2 e
example : tests check_80f6237fcd7d_2 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十二条（节选）　符合减免条件的，驾驶人应当主动出示相关证件，交付查验。
触发事实下的义务记录
-/
def check_a940fc36abe8_22 : Rule :=
  ⟨"符合减免条件的", "驾驶人", "主动出示相关证件，交付查验", .condition, .duty⟩
theorem rule_a940fc36abe8_22 (e : Evidence) :
    review check_a940fc36abe8_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a940fc36abe8_22.condition = .yes ∧
      e.sameSubject check_a940fc36abe8_22.subject = .yes ∧ stageFact check_a940fc36abe8_22 e = .yes ∧
      e.occurrence check_a940fc36abe8_22.action = .yes :=
  positive_iff check_a940fc36abe8_22 e
example : tests check_a940fc36abe8_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
