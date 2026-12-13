import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第六条（节选）　区县（自治县）人民政府及其司法行政部门指导本行政区域内的人民调解工作。
明示公共机构与工作事项核对
-/
def check_d7c2c61d3d90_6 : Rule :=
  ⟨"区县（自治县）人民政府及其司法行政部门", "指导本行政区域内的人民调解工作", .responsible⟩
theorem rule_d7c2c61d3d90_6 (e : Evidence) :
    review check_d7c2c61d3d90_6 e = finding check_d7c2c61d3d90_6.role true ↔ e.sameCase = true ∧
    e.identity check_d7c2c61d3d90_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d7c2c61d3d90_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d7c2c61d3d90_6.office check_d7c2c61d3d90_6.remit = .yes :=
  seen_iff check_d7c2c61d3d90_6 e
example : tests check_d7c2c61d3d90_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十四条（节选）　人民调解委员会指导人民调解员从事调解工作。
明示公共机构与工作事项核对
-/
def check_d7c2c61d3d90_14 : Rule :=
  ⟨"人民调解委员会", "指导人民调解员从事调解工作", .responsible⟩
theorem rule_d7c2c61d3d90_14 (e : Evidence) :
    review check_d7c2c61d3d90_14 e = finding check_d7c2c61d3d90_14.role true ↔ e.sameCase = true ∧
    e.identity check_d7c2c61d3d90_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d7c2c61d3d90_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d7c2c61d3d90_14.office check_d7c2c61d3d90_14.remit = .yes :=
  seen_iff check_d7c2c61d3d90_14 e
example : tests check_d7c2c61d3d90_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第七十二条（节选）　乡（镇）人民政府、街道办事处实施对乡道、村道的管理工作时，履行本条例规定的公路管理机构的有关公路行政管理职责。
明示公共机构与工作事项核对
-/
def check_bd6e978d743a_72 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "实施对乡道、村道的管理工作时，履行本条例规定的公路管理机构的有关公路行政管理职责", .responsible⟩
theorem rule_bd6e978d743a_72 (e : Evidence) :
    review check_bd6e978d743a_72 e = finding check_bd6e978d743a_72.role true ↔ e.sameCase = true ∧
    e.identity check_bd6e978d743a_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd6e978d743a_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd6e978d743a_72.office check_bd6e978d743a_72.remit = .yes :=
  seen_iff check_bd6e978d743a_72 e
example : tests check_bd6e978d743a_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第十三条（节选）　市公安机关会同农业农村、城市管理等部门建立养犬管理信息系统。
明示公共机构与工作事项核对
-/
def check_94ba3c592b64_13 : Rule :=
  ⟨"市公安机关", "会同农业农村、城市管理等部门建立养犬管理信息系统", .responsible⟩
theorem rule_94ba3c592b64_13 (e : Evidence) :
    review check_94ba3c592b64_13 e = finding check_94ba3c592b64_13.role true ↔ e.sameCase = true ∧
    e.identity check_94ba3c592b64_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94ba3c592b64_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94ba3c592b64_13.office check_94ba3c592b64_13.remit = .yes :=
  seen_iff check_94ba3c592b64_13 e
example : tests check_94ba3c592b64_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十一条（节选）　医疗保障部门按照国家和本市有关规定，将养老机构内设置的医疗卫生机构纳入基本医疗保障定点管理范围。
明示公共机构与工作事项核对
-/
def check_d1e863f783fb_51 : Rule :=
  ⟨"医疗保障部门", "按照国家和本市有关规定，将养老机构内设置的医疗卫生机构纳入基本医疗保障定点管理范围", .responsible⟩
theorem rule_d1e863f783fb_51 (e : Evidence) :
    review check_d1e863f783fb_51 e = finding check_d1e863f783fb_51.role true ↔ e.sameCase = true ∧
    e.identity check_d1e863f783fb_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1e863f783fb_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1e863f783fb_51.office check_d1e863f783fb_51.remit = .yes :=
  seen_iff check_d1e863f783fb_51 e
example : tests check_d1e863f783fb_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十三条（节选）　市、区县（自治县）人民政府鼓励和支持地质灾害防治科学技术研究，推广先进的地质灾害防治技术，普及地质灾害防治的科学知识。
明示公共机构与工作事项核对
-/
def check_f7dc296989df_13 : Rule :=
  ⟨"市、区县（自治县）人民政府", "鼓励和支持地质灾害防治科学技术研究，推广先进的地质灾害防治技术，普及地质灾害防治的科学知识", .responsible⟩
theorem rule_f7dc296989df_13 (e : Evidence) :
    review check_f7dc296989df_13 e = finding check_f7dc296989df_13.role true ↔ e.sameCase = true ∧
    e.identity check_f7dc296989df_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7dc296989df_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7dc296989df_13.office check_f7dc296989df_13.remit = .yes :=
  seen_iff check_f7dc296989df_13 e
example : tests check_f7dc296989df_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十八条（节选）　市、区县（自治县）规划自然资源主管部门会同本级发展改革、教育、财政、生态环境、住房城乡建设、城市管理、交通、水利、文化旅游、应急、气象等部门，依据地质灾害防治规划和地质灾害现状制定年度地质灾害防治方案，报本级人民政府批准公布。
明示公共机构与工作事项核对
-/
def check_f7dc296989df_18 : Rule :=
  ⟨"市、区县（自治县）规划自然资源主管部门", "会同本级发展改革、教育、财政、生态环境、住房城乡建设、城市管理、交通、水利、文化旅游、应急、气象等部门，依据地质灾害防治规划和地质灾害现状制定年度地质灾害防治方案，报本级人民政府批准公布", .responsible⟩
theorem rule_f7dc296989df_18 (e : Evidence) :
    review check_f7dc296989df_18 e = finding check_f7dc296989df_18.role true ↔ e.sameCase = true ∧
    e.identity check_f7dc296989df_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7dc296989df_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7dc296989df_18.office check_f7dc296989df_18.remit = .yes :=
  seen_iff check_f7dc296989df_18 e
example : tests check_f7dc296989df_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十七条（节选）　市、区县（自治县）人民政府根据实际需要，逐步建立与周边地区大气污染防治协调合作机制、信息共享和预警应急机制、重污染天气协作联动机制，定期协商区域内大气污染防治重大事项。
明示公共机构与工作事项核对
-/
def check_01c5111672d9_27 : Rule :=
  ⟨"市、区县（自治县）人民政府", "根据实际需要，逐步建立与周边地区大气污染防治协调合作机制、信息共享和预警应急机制、重污染天气协作联动机制，定期协商区域内大气污染防治重大事项", .responsible⟩
theorem rule_01c5111672d9_27 (e : Evidence) :
    review check_01c5111672d9_27 e = finding check_01c5111672d9_27.role true ↔ e.sameCase = true ∧
    e.identity check_01c5111672d9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01c5111672d9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01c5111672d9_27.office check_01c5111672d9_27.remit = .yes :=
  seen_iff check_01c5111672d9_27 e
example : tests check_01c5111672d9_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十九条（节选）　人大常委会依法对本行政区域内不属于本级人民政府直接管理的国家行政机关、具有管理公共事务职能的组织遵守和执行法律、法规以及上级人民代表大会及其常务委员会决议、决定的情况，实施监督。
明示公共机构与工作事项核对
-/
def check_5da8a2c44507_79 : Rule :=
  ⟨"人大常委会", "依法对本行政区域内不属于本级人民政府直接管理的国家行政机关、具有管理公共事务职能的组织遵守和执行法律、法规以及上级人民代表大会及其常务委员会决议、决定的情况，实施监督", .responsible⟩
theorem rule_5da8a2c44507_79 (e : Evidence) :
    review check_5da8a2c44507_79 e = finding check_5da8a2c44507_79.role true ↔ e.sameCase = true ∧
    e.identity check_5da8a2c44507_79.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5da8a2c44507_79.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5da8a2c44507_79.office check_5da8a2c44507_79.remit = .yes :=
  seen_iff check_5da8a2c44507_79 e
example : tests check_5da8a2c44507_79 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十条（节选）　海事管理机构根据水域治安管理需要，向公安机关提供船舶登记、船员注册、船舶进出港等信息。
明示公共机构与工作事项核对
-/
def check_52985f94780a_20 : Rule :=
  ⟨"海事管理机构", "根据水域治安管理需要，向公安机关提供船舶登记、船员注册、船舶进出港等信息", .responsible⟩
theorem rule_52985f94780a_20 (e : Evidence) :
    review check_52985f94780a_20 e = finding check_52985f94780a_20.role true ↔ e.sameCase = true ∧
    e.identity check_52985f94780a_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52985f94780a_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52985f94780a_20.office check_52985f94780a_20.remit = .yes :=
  seen_iff check_52985f94780a_20 e
example : tests check_52985f94780a_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第十四条（节选）　市、区县（自治县）消防安全委员会负责分析研判消防安全形势，协调指导消防工作，督促解决消防工作重大问题。
明示公共机构与工作事项核对
-/
def check_e044c29a15fc_14 : Rule :=
  ⟨"市、区县（自治县）消防安全委员会", "负责分析研判消防安全形势，协调指导消防工作，督促解决消防工作重大问题", .responsible⟩
theorem rule_e044c29a15fc_14 (e : Evidence) :
    review check_e044c29a15fc_14 e = finding check_e044c29a15fc_14.role true ↔ e.sameCase = true ∧
    e.identity check_e044c29a15fc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e044c29a15fc_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e044c29a15fc_14.office check_e044c29a15fc_14.remit = .yes :=
  seen_iff check_e044c29a15fc_14 e
example : tests check_e044c29a15fc_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十一条（节选）　市、区县（自治县）人民政府有关部门根据统计任务的需要设立统计机构，或者在有关机构中设置统计人员，并指定统计负责人，依法开展统计工作。
明示公共机构与工作事项核对
-/
def check_842985b7e795_31 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门", "根据统计任务的需要设立统计机构，或者在有关机构中设置统计人员，并指定统计负责人，依法开展统计工作", .responsible⟩
theorem rule_842985b7e795_31 (e : Evidence) :
    review check_842985b7e795_31 e = finding check_842985b7e795_31.role true ↔ e.sameCase = true ∧
    e.identity check_842985b7e795_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_842985b7e795_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_842985b7e795_31.office check_842985b7e795_31.remit = .yes :=
  seen_iff check_842985b7e795_31 e
example : tests check_842985b7e795_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第五条（节选）　应急管理、公安、交通运输、经济信息、卫生健康、民政等部门按照职责分工，做好避险人员转移中的秩序维护、交通保障、通信保障、医疗卫生、灾害救助等工作。
明示公共机构与工作事项核对
-/
def check_7204e72cd1df_5 : Rule :=
  ⟨"应急管理、公安、交通运输、经济信息、卫生健康、民政等部门", "按照职责分工，做好避险人员转移中的秩序维护、交通保障、通信保障、医疗卫生、灾害救助等工作", .responsible⟩
theorem rule_7204e72cd1df_5 (e : Evidence) :
    review check_7204e72cd1df_5 e = finding check_7204e72cd1df_5.role true ↔ e.sameCase = true ∧
    e.identity check_7204e72cd1df_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7204e72cd1df_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7204e72cd1df_5.office check_7204e72cd1df_5.remit = .yes :=
  seen_iff check_7204e72cd1df_5 e
example : tests check_7204e72cd1df_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十八条（节选）　海事管理机构、交通运输主管部门和有关部门加强与毗邻省有关部门的船舶污染防治执法协作，建立行政执法互助、案件移送、行刑衔接等联动机制。
明示公共机构与工作事项核对
-/
def check_f2ca92bce3e8_28 : Rule :=
  ⟨"海事管理机构、交通运输主管部门和有关部门", "加强与毗邻省有关部门的船舶污染防治执法协作，建立行政执法互助、案件移送、行刑衔接等联动机制", .responsible⟩
theorem rule_f2ca92bce3e8_28 (e : Evidence) :
    review check_f2ca92bce3e8_28 e = finding check_f2ca92bce3e8_28.role true ↔ e.sameCase = true ∧
    e.identity check_f2ca92bce3e8_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f2ca92bce3e8_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f2ca92bce3e8_28.office check_f2ca92bce3e8_28.remit = .yes :=
  seen_iff check_f2ca92bce3e8_28 e
example : tests check_f2ca92bce3e8_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十九条（节选）　海事管理机构、交通运输主管部门推进与毗邻省有关部门建立船舶污染防治应急协作机制，开展区域联合演练，提升协同快速反应和应急处置能力。
明示公共机构与工作事项核对
-/
def check_f2ca92bce3e8_29 : Rule :=
  ⟨"海事管理机构、交通运输主管部门", "推进与毗邻省有关部门建立船舶污染防治应急协作机制，开展区域联合演练，提升协同快速反应和应急处置能力", .responsible⟩
theorem rule_f2ca92bce3e8_29 (e : Evidence) :
    review check_f2ca92bce3e8_29 e = finding check_f2ca92bce3e8_29.role true ↔ e.sameCase = true ∧
    e.identity check_f2ca92bce3e8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f2ca92bce3e8_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f2ca92bce3e8_29.office check_f2ca92bce3e8_29.remit = .yes :=
  seen_iff check_f2ca92bce3e8_29 e
example : tests check_f2ca92bce3e8_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第六条（节选）　市和区县（自治县）审计机关依法定期对行政执法主体及其工作人员的行政事业性收费和罚款、没收财物情况进行审计检查，对行政事业性收费和罚款、没收财物活动中的违法行为及时作出审计决定，对责任人提出处理建议。
明示公共机构与工作事项核对
-/
def check_a1cf67ed8b99_6 : Rule :=
  ⟨"市和区县（自治县）审计机关", "依法定期对行政执法主体及其工作人员的行政事业性收费和罚款、没收财物情况进行审计检查，对行政事业性收费和罚款、没收财物活动中的违法行为及时作出审计决定，对责任人提出处理建议", .responsible⟩
theorem rule_a1cf67ed8b99_6 (e : Evidence) :
    review check_a1cf67ed8b99_6 e = finding check_a1cf67ed8b99_6.role true ↔ e.sameCase = true ∧
    e.identity check_a1cf67ed8b99_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1cf67ed8b99_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1cf67ed8b99_6.office check_a1cf67ed8b99_6.remit = .yes :=
  seen_iff check_a1cf67ed8b99_6 e
example : tests check_a1cf67ed8b99_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第七条（节选）　市、区县（自治县）人大常委会采取听取和审议专项工作报告、执法检查、规范性文件备案审查、询问和质询、特定问题调查等方式，对预算执行进行监督。
明示公共机构与工作事项核对
-/
def check_cba3fcc5f6a4_7 : Rule :=
  ⟨"市、区县（自治县）人大常委会", "采取听取和审议专项工作报告、执法检查、规范性文件备案审查、询问和质询、特定问题调查等方式，对预算执行进行监督", .responsible⟩
theorem rule_cba3fcc5f6a4_7 (e : Evidence) :
    review check_cba3fcc5f6a4_7 e = finding check_cba3fcc5f6a4_7.role true ↔ e.sameCase = true ∧
    e.identity check_cba3fcc5f6a4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cba3fcc5f6a4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cba3fcc5f6a4_7.office check_cba3fcc5f6a4_7.remit = .yes :=
  seen_iff check_cba3fcc5f6a4_7 e
example : tests check_cba3fcc5f6a4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
