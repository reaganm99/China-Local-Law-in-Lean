import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第十条（节选）　体育行政部门按照国家制定的公民体质测定标准，对公民体质进行抽样监测，适时向社会公布监测结果，指导全民体育锻炼和科学健身。
明示公共机构与工作事项核对
-/
def check_3c17d88d1e05_10 : Rule :=
  ⟨"体育行政部门", "按照国家制定的公民体质测定标准，对公民体质进行抽样监测，适时向社会公布监测结果，指导全民体育锻炼和科学健身", .responsible⟩
theorem rule_3c17d88d1e05_10 (e : Evidence) :
    review check_3c17d88d1e05_10 e = finding check_3c17d88d1e05_10.role true ↔ e.sameCase = true ∧
    e.identity check_3c17d88d1e05_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c17d88d1e05_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c17d88d1e05_10.office check_3c17d88d1e05_10.remit = .yes :=
  seen_iff check_3c17d88d1e05_10 e
example : tests check_3c17d88d1e05_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十八条（节选）　公共法律服务工作站在县（市、区）人民政府司法行政部门和乡镇人民政府、街道办事处指导下开展工作，提供法治宣传教育、法律咨询、调解等无偿服务，协助办理法律援助手续。
明示公共机构与工作事项核对
-/
def check_ff516fa19743_18 : Rule :=
  ⟨"公共法律服务工作站在县（市、区）人民政府司法行政部门和乡镇人民政府、街道办事处", "指导下开展工作，提供法治宣传教育、法律咨询、调解等无偿服务，协助办理法律援助手续", .responsible⟩
theorem rule_ff516fa19743_18 (e : Evidence) :
    review check_ff516fa19743_18 e = finding check_ff516fa19743_18.role true ↔ e.sameCase = true ∧
    e.identity check_ff516fa19743_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff516fa19743_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff516fa19743_18.office check_ff516fa19743_18.remit = .yes :=
  seen_iff check_ff516fa19743_18 e
example : tests check_ff516fa19743_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第十五条（节选）　县级以上人民政府市场监督管理、农业机械化主管部门按照各自职责，相互配合，依法保障农业机械产品质量、维修质量和作业质量。
明示公共机构与工作事项核对
-/
def check_5717aae8232a_15 : Rule :=
  ⟨"县级以上人民政府市场监督管理、农业机械化主管部门", "按照各自职责，相互配合，依法保障农业机械产品质量、维修质量和作业质量", .responsible⟩
theorem rule_5717aae8232a_15 (e : Evidence) :
    review check_5717aae8232a_15 e = finding check_5717aae8232a_15.role true ↔ e.sameCase = true ∧
    e.identity check_5717aae8232a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5717aae8232a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5717aae8232a_15.office check_5717aae8232a_15.remit = .yes :=
  seen_iff check_5717aae8232a_15 e
example : tests check_5717aae8232a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第六条（节选）　省、设区的市的人民代表大会常务委员会指导本行政区域内县乡两级人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_1e09e07284c3_6 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会", "指导本行政区域内县乡两级人民代表大会代表的选举工作", .responsible⟩
theorem rule_1e09e07284c3_6 (e : Evidence) :
    review check_1e09e07284c3_6 e = finding check_1e09e07284c3_6.role true ↔ e.sameCase = true ∧
    e.identity check_1e09e07284c3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e09e07284c3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e09e07284c3_6.office check_1e09e07284c3_6.remit = .yes :=
  seen_iff check_1e09e07284c3_6 e
example : tests check_1e09e07284c3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十一条（节选）　县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_1e09e07284c3_51 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_1e09e07284c3_51 (e : Evidence) :
    review check_1e09e07284c3_51 e = finding check_1e09e07284c3_51.role true ↔ e.sameCase = true ∧
    e.identity check_1e09e07284c3_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e09e07284c3_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e09e07284c3_51.office check_1e09e07284c3_51.remit = .yes :=
  seen_iff check_1e09e07284c3_51 e
example : tests check_1e09e07284c3_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六条（节选）　设区的市级以上人民政府生态环境主管部门对本行政区域的土壤污染防治工作实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_3bab600ae07f_6 : Rule :=
  ⟨"设区的市级以上人民政府生态环境主管部门", "对本行政区域的土壤污染防治工作实施统一监督管理", .responsible⟩
theorem rule_3bab600ae07f_6 (e : Evidence) :
    review check_3bab600ae07f_6 e = finding check_3bab600ae07f_6.role true ↔ e.sameCase = true ∧
    e.identity check_3bab600ae07f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3bab600ae07f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3bab600ae07f_6.office check_3bab600ae07f_6.remit = .yes :=
  seen_iff check_3bab600ae07f_6 e
example : tests check_3bab600ae07f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第七条（节选）　各级社会治安综合治理部门负责纠纷多元化解工作的组织协调、调查研究、督导检查和考核评估，推动人民调解、行政调解、司法调解协调联动，促进各种纠纷化解途径的有机衔接。
明示公共机构与工作事项核对
-/
def check_9c7edd3960be_7 : Rule :=
  ⟨"各级社会治安综合治理部门", "负责纠纷多元化解工作的组织协调、调查研究、督导检查和考核评估，推动人民调解、行政调解、司法调解协调联动，促进各种纠纷化解途径的有机衔接", .responsible⟩
theorem rule_9c7edd3960be_7 (e : Evidence) :
    review check_9c7edd3960be_7 e = finding check_9c7edd3960be_7.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_7.office check_9c7edd3960be_7.remit = .yes :=
  seen_iff check_9c7edd3960be_7 e
example : tests check_9c7edd3960be_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十条（节选）　公安机关交通管理部门加强交通事故损害赔偿争议调解工作，促使当事人达成和解或者调解协议。
明示公共机构与工作事项核对
-/
def check_9c7edd3960be_10 : Rule :=
  ⟨"公安机关交通管理部门", "加强交通事故损害赔偿争议调解工作，促使当事人达成和解或者调解协议", .responsible⟩
theorem rule_9c7edd3960be_10 (e : Evidence) :
    review check_9c7edd3960be_10 e = finding check_9c7edd3960be_10.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_10.office check_9c7edd3960be_10.remit = .yes :=
  seen_iff check_9c7edd3960be_10 e
example : tests check_9c7edd3960be_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十七条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团按照就地就近的原则，定期组织和协助本行政区域内的代表，开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示公共机构与工作事项核对
-/
def check_23bea56af515_27 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "按照就地就近的原则，定期组织和协助本行政区域内的代表，开展联系人民群众的活动，听取和反映人民群众的意见和要求", .responsible⟩
theorem rule_23bea56af515_27 (e : Evidence) :
    review check_23bea56af515_27 e = finding check_23bea56af515_27.role true ↔ e.sameCase = true ∧
    e.identity check_23bea56af515_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23bea56af515_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23bea56af515_27.office check_23bea56af515_27.remit = .yes :=
  seen_iff check_23bea56af515_27 e
example : tests check_23bea56af515_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十条（节选）　省人民政府语言文字工作部门指导全省语言文字工作评估，组织实施设区的市的语言文字工作评估。
明示公共机构与工作事项核对
-/
def check_2bb3173de388_10 : Rule :=
  ⟨"省人民政府语言文字工作部门", "指导全省语言文字工作评估，组织实施设区的市的语言文字工作评估", .responsible⟩
theorem rule_2bb3173de388_10 (e : Evidence) :
    review check_2bb3173de388_10 e = finding check_2bb3173de388_10.role true ↔ e.sameCase = true ∧
    e.identity check_2bb3173de388_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb3173de388_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb3173de388_10.office check_2bb3173de388_10.remit = .yes :=
  seen_iff check_2bb3173de388_10 e
example : tests check_2bb3173de388_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十二条（节选）　县级以上人民政府有关行政部门和公共服务行业管理部门在同级语言文字工作委员会指导下，做好相关的语言文字规范化工作。
明示公共机构与工作事项核对
-/
def check_2bb3173de388_12 : Rule :=
  ⟨"县级以上人民政府有关行政部门和公共服务行业管理部门在同级语言文字工作委员会", "指导下，做好相关的语言文字规范化工作", .responsible⟩
theorem rule_2bb3173de388_12 (e : Evidence) :
    review check_2bb3173de388_12 e = finding check_2bb3173de388_12.role true ↔ e.sameCase = true ∧
    e.identity check_2bb3173de388_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb3173de388_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb3173de388_12.office check_2bb3173de388_12.remit = .yes :=
  seen_iff check_2bb3173de388_12 e
example : tests check_2bb3173de388_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第九条（节选）　机动车经公安机关交通管理部门依法登记后，方可上道路行驶。
明示公共机构与工作事项核对
-/
def check_f8d99323e4e3_9 : Rule :=
  ⟨"机动车经公安机关交通管理部门", "依法登记后，方可上道路行驶", .responsible⟩
theorem rule_f8d99323e4e3_9 (e : Evidence) :
    review check_f8d99323e4e3_9 e = finding check_f8d99323e4e3_9.role true ↔ e.sameCase = true ∧
    e.identity check_f8d99323e4e3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f8d99323e4e3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f8d99323e4e3_9.office check_f8d99323e4e3_9.remit = .yes :=
  seen_iff check_f8d99323e4e3_9 e
example : tests check_f8d99323e4e3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第五十条（节选）　县级以上人民政府根据经济社会发展需求，规划建设公益性、示范性公共实训基地，为劳动者提供职业实训服务。
明示公共机构与工作事项核对
-/
def check_b44000a27e24_50 : Rule :=
  ⟨"县级以上人民政府", "根据经济社会发展需求，规划建设公益性、示范性公共实训基地，为劳动者提供职业实训服务", .responsible⟩
theorem rule_b44000a27e24_50 (e : Evidence) :
    review check_b44000a27e24_50 e = finding check_b44000a27e24_50.role true ↔ e.sameCase = true ∧
    e.identity check_b44000a27e24_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b44000a27e24_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b44000a27e24_50.office check_b44000a27e24_50.remit = .yes :=
  seen_iff check_b44000a27e24_50 e
example : tests check_b44000a27e24_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五条（节选）　设区的市级以上人民政府生态环境主管部门对本行政区域内的水污染防治工作实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_8979e7549857_5 : Rule :=
  ⟨"设区的市级以上人民政府生态环境主管部门", "对本行政区域内的水污染防治工作实施统一监督管理", .responsible⟩
theorem rule_8979e7549857_5 (e : Evidence) :
    review check_8979e7549857_5 e = finding check_8979e7549857_5.role true ↔ e.sameCase = true ∧
    e.identity check_8979e7549857_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8979e7549857_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8979e7549857_5.office check_8979e7549857_5.remit = .yes :=
  seen_iff check_8979e7549857_5 e
example : tests check_8979e7549857_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第四条（节选）　县级以上人民政府司法行政部门监督管理本行政区域内的法律援助工作。
明示公共机构与工作事项核对
-/
def check_5df19917c446_4 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "监督管理本行政区域内的法律援助工作", .responsible⟩
theorem rule_5df19917c446_4 (e : Evidence) :
    review check_5df19917c446_4 e = finding check_5df19917c446_4.role true ↔ e.sameCase = true ∧
    e.identity check_5df19917c446_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5df19917c446_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5df19917c446_4.office check_5df19917c446_4.remit = .yes :=
  seen_iff check_5df19917c446_4 e
example : tests check_5df19917c446_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域的精神卫生工作，发展改革、教育、公安、民政、司法行政、财政、人力资源社会保障、住房城乡建设、市场监督管理、医疗保障等部门按照职责做好相关的精神卫生工作。
明示公共机构与工作事项核对
-/
def check_2ea357cf28ea_6 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "负责本行政区域的精神卫生工作，发展改革、教育、公安、民政、司法行政、财政、人力资源社会保障、住房城乡建设、市场监督管理、医疗保障等部门按照职责做好相关的精神卫生工作", .responsible⟩
theorem rule_2ea357cf28ea_6 (e : Evidence) :
    review check_2ea357cf28ea_6 e = finding check_2ea357cf28ea_6.role true ↔ e.sameCase = true ∧
    e.identity check_2ea357cf28ea_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ea357cf28ea_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ea357cf28ea_6.office check_2ea357cf28ea_6.remit = .yes :=
  seen_iff check_2ea357cf28ea_6 e
example : tests check_2ea357cf28ea_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第五条（节选）　县级以上人民政府财政部门按照财政管理体制对财政事项实施财政监督，按照行政区域对会计事项实施财政监督。
明示公共机构与工作事项核对
-/
def check_cd437c1825a7_5 : Rule :=
  ⟨"县级以上人民政府财政部门", "按照财政管理体制对财政事项实施财政监督，按照行政区域对会计事项实施财政监督", .responsible⟩
theorem rule_cd437c1825a7_5 (e : Evidence) :
    review check_cd437c1825a7_5 e = finding check_cd437c1825a7_5.role true ↔ e.sameCase = true ∧
    e.identity check_cd437c1825a7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd437c1825a7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd437c1825a7_5.office check_cd437c1825a7_5.remit = .yes :=
  seen_iff check_cd437c1825a7_5 e
example : tests check_cd437c1825a7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十六条（节选）　公安机关、司法行政部门负责未成年人的矫治工作，教育行政部门承担未成年人的教育工作。
明示公共机构与工作事项核对
-/
def check_0384efc776c0_46 : Rule :=
  ⟨"公安机关、司法行政部门", "负责未成年人的矫治工作，教育行政部门承担未成年人的教育工作", .responsible⟩
theorem rule_0384efc776c0_46 (e : Evidence) :
    review check_0384efc776c0_46 e = finding check_0384efc776c0_46.role true ↔ e.sameCase = true ∧
    e.identity check_0384efc776c0_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0384efc776c0_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0384efc776c0_46.office check_0384efc776c0_46.remit = .yes :=
  seen_iff check_0384efc776c0_46 e
example : tests check_0384efc776c0_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
