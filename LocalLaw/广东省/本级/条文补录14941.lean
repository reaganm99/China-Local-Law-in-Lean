import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第九条（节选）　省人民政府、广州市人民政府支持南沙与港澳及国际科研机构、高新技术企业加强科技联合创新，共同组织实施科技创新项目，开展关键核心技术攻关，强化基础研究、应用研发及产业化的联动发展。
明示公共机构与工作事项核对
-/
def check_c761efce7b55_9 : Rule :=
  ⟨"省人民政府、广州市人民政府", "支持南沙与港澳及国际科研机构、高新技术企业加强科技联合创新，共同组织实施科技创新项目，开展关键核心技术攻关，强化基础研究、应用研发及产业化的联动发展", .responsible⟩
theorem rule_c761efce7b55_9 (e : Evidence) :
    review check_c761efce7b55_9 e = finding check_c761efce7b55_9.role true ↔ e.sameCase = true ∧
    e.identity check_c761efce7b55_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c761efce7b55_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c761efce7b55_9.office check_c761efce7b55_9.remit = .yes :=
  seen_iff check_c761efce7b55_9 e
example : tests check_c761efce7b55_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十八条（节选）　省、沿海地级以上市人民政府海洋经济、交通运输、自然资源、通信管理等有关主管部门按照国家规定开展涉海空中交通、低空物流、全空间无人体系试点，加强低空飞行器在水上救援、搜寻搜救、医疗转运、海洋巡检等领域的示范应用，支持有条件的地方在海岛、滨海发展低空经济新兴消费项目。
明示公共机构与工作事项核对
-/
def check_16d08a6506ba_18 : Rule :=
  ⟨"省、沿海地级以上市人民政府海洋经济、交通运输、自然资源、通信管理等有关主管部门", "按照国家规定开展涉海空中交通、低空物流、全空间无人体系试点，加强低空飞行器在水上救援、搜寻搜救、医疗转运、海洋巡检等领域的示范应用，支持有条件的地方在海岛、滨海发展低空经济新兴消费项目", .responsible⟩
theorem rule_16d08a6506ba_18 (e : Evidence) :
    review check_16d08a6506ba_18 e = finding check_16d08a6506ba_18.role true ↔ e.sameCase = true ∧
    e.identity check_16d08a6506ba_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16d08a6506ba_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16d08a6506ba_18.office check_16d08a6506ba_18.remit = .yes :=
  seen_iff check_16d08a6506ba_18 e
example : tests check_16d08a6506ba_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第七条（节选）　省气象主管机构加强与香港特别行政区、澳门特别行政区气象部门开展台风、暴雨、高温、寒冷等重大天气过程的联合会商，提高天气预报预警水平。
明示公共机构与工作事项核对
-/
def check_4559c37c485e_7 : Rule :=
  ⟨"省气象主管机构加强与香港特别行政区、澳门特别行政区气象部门", "开展台风、暴雨、高温、寒冷等重大天气过程的联合会商，提高天气预报预警水平", .responsible⟩
theorem rule_4559c37c485e_7 (e : Evidence) :
    review check_4559c37c485e_7 e = finding check_4559c37c485e_7.role true ↔ e.sameCase = true ∧
    e.identity check_4559c37c485e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4559c37c485e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4559c37c485e_7.office check_4559c37c485e_7.remit = .yes :=
  seen_iff check_4559c37c485e_7 e
example : tests check_4559c37c485e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十三条（节选）　省气象主管机构、省人民政府标准化行政主管部门加强与香港特别行政区、澳门特别行政区有关方面的沟通协商，推动气象领域的粤港澳大湾区共通执行标准的确认、实施和推广。
明示公共机构与工作事项核对
-/
def check_4559c37c485e_13 : Rule :=
  ⟨"省气象主管机构、省人民政府标准化行政主管部门", "加强与香港特别行政区、澳门特别行政区有关方面的沟通协商，推动气象领域的粤港澳大湾区共通执行标准的确认、实施和推广", .responsible⟩
theorem rule_4559c37c485e_13 (e : Evidence) :
    review check_4559c37c485e_13 e = finding check_4559c37c485e_13.role true ↔ e.sameCase = true ∧
    e.identity check_4559c37c485e_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4559c37c485e_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4559c37c485e_13.office check_4559c37c485e_13.remit = .yes :=
  seen_iff check_4559c37c485e_13 e
example : tests check_4559c37c485e_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十九条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_de57a38d7235_49 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_de57a38d7235_49 (e : Evidence) :
    review check_de57a38d7235_49 e = finding check_de57a38d7235_49.role true ↔ e.sameCase = true ∧
    e.identity check_de57a38d7235_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de57a38d7235_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de57a38d7235_49.office check_de57a38d7235_49.remit = .yes :=
  seen_iff check_de57a38d7235_49 e
example : tests check_de57a38d7235_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三条（节选）　城乡生活垃圾管理坚持政府推动、城乡统筹、属地管理、全民参与、因地制宜、简便易行的原则，实行减量化、资源化、无害化控制和管理。
明示公共机构与工作事项核对
-/
def check_f58a6e422c0b_3 : Rule :=
  ⟨"城乡生活垃圾管理坚持政府", "推动、城乡统筹、属地管理、全民参与、因地制宜、简便易行的原则，实行减量化、资源化、无害化控制和管理", .responsible⟩
theorem rule_f58a6e422c0b_3 (e : Evidence) :
    review check_f58a6e422c0b_3 e = finding check_f58a6e422c0b_3.role true ↔ e.sameCase = true ∧
    e.identity check_f58a6e422c0b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f58a6e422c0b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f58a6e422c0b_3.office check_f58a6e422c0b_3.remit = .yes :=
  seen_iff check_f58a6e422c0b_3 e
example : tests check_f58a6e422c0b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团按照就地就近的原则，依托代表履职平台或者联系群众平台，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示公共机构与工作事项核对
-/
def check_50cc24033005_24 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "按照就地就近的原则，依托代表履职平台或者联系群众平台，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求", .responsible⟩
theorem rule_50cc24033005_24 (e : Evidence) :
    review check_50cc24033005_24 e = finding check_50cc24033005_24.role true ↔ e.sameCase = true ∧
    e.identity check_50cc24033005_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50cc24033005_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50cc24033005_24.office check_50cc24033005_24.remit = .yes :=
  seen_iff check_50cc24033005_24 e
example : tests check_50cc24033005_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十七条（节选）　市、县人民政府统筹规划建设生活垃圾分类收集和处理系统，对生活垃圾进行资源化利用和无害化处理。
明示公共机构与工作事项核对
-/
def check_c16cb11b4deb_37 : Rule :=
  ⟨"市、县人民政府", "统筹规划建设生活垃圾分类收集和处理系统，对生活垃圾进行资源化利用和无害化处理", .responsible⟩
theorem rule_c16cb11b4deb_37 (e : Evidence) :
    review check_c16cb11b4deb_37 e = finding check_c16cb11b4deb_37.role true ↔ e.sameCase = true ∧
    e.identity check_c16cb11b4deb_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c16cb11b4deb_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c16cb11b4deb_37.office check_c16cb11b4deb_37.remit = .yes :=
  seen_iff check_c16cb11b4deb_37 e
example : tests check_c16cb11b4deb_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门会同同级环境保护等部门，根据各自职能，按照不同水域的功能定位，对水功能区实行分类保护和管理。
明示公共机构与工作事项核对
-/
def check_f60d1610963a_35 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同同级环境保护等部门，根据各自职能，按照不同水域的功能定位，对水功能区实行分类保护和管理", .responsible⟩
theorem rule_f60d1610963a_35 (e : Evidence) :
    review check_f60d1610963a_35 e = finding check_f60d1610963a_35.role true ↔ e.sameCase = true ∧
    e.identity check_f60d1610963a_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f60d1610963a_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f60d1610963a_35.office check_f60d1610963a_35.remit = .yes :=
  seen_iff check_f60d1610963a_35 e
example : tests check_f60d1610963a_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第七条（节选）　县级以上人民政府其他有关部门按照谁主管、谁负责的原则，在各自的职责范围内，依法做好相关行业、领域的消防工作。
明示公共机构与工作事项核对
-/
def check_376e2d9f083a_7 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "按照谁主管、谁负责的原则，在各自的职责范围内，依法做好相关行业、领域的消防工作", .responsible⟩
theorem rule_376e2d9f083a_7 (e : Evidence) :
    review check_376e2d9f083a_7 e = finding check_376e2d9f083a_7.role true ↔ e.sameCase = true ∧
    e.identity check_376e2d9f083a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_376e2d9f083a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_376e2d9f083a_7.office check_376e2d9f083a_7.remit = .yes :=
  seen_iff check_376e2d9f083a_7 e
example : tests check_376e2d9f083a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十条（节选）　县级以上人民政府卫生健康主管部门实施出生缺陷综合防治，指导医疗卫生机构落实出生缺陷三级预防综合防治措施。
明示公共机构与工作事项核对
-/
def check_fadcd7aa31ed_10 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "实施出生缺陷综合防治，指导医疗卫生机构落实出生缺陷三级预防综合防治措施", .responsible⟩
theorem rule_fadcd7aa31ed_10 (e : Evidence) :
    review check_fadcd7aa31ed_10 e = finding check_fadcd7aa31ed_10.role true ↔ e.sameCase = true ∧
    e.identity check_fadcd7aa31ed_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fadcd7aa31ed_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fadcd7aa31ed_10.office check_fadcd7aa31ed_10.remit = .yes :=
  seen_iff check_fadcd7aa31ed_10 e
example : tests check_fadcd7aa31ed_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第六条（节选）　县级以上人民代表大会及其常务委员会依法对本级人民政府社会保险基金预算、收支、管理、服务、投资运营等以及监督检查情况实施监督。
明示公共机构与工作事项核对
-/
def check_1f31acfacfe0_6 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "依法对本级人民政府社会保险基金预算、收支、管理、服务、投资运营等以及监督检查情况实施监督", .responsible⟩
theorem rule_1f31acfacfe0_6 (e : Evidence) :
    review check_1f31acfacfe0_6 e = finding check_1f31acfacfe0_6.role true ↔ e.sameCase = true ∧
    e.identity check_1f31acfacfe0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f31acfacfe0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f31acfacfe0_6.office check_1f31acfacfe0_6.remit = .yes :=
  seen_iff check_1f31acfacfe0_6 e
example : tests check_1f31acfacfe0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十一条（节选）　县级以上人民政府对本省户籍共同生活的家庭成员人均收入低于当地城乡最低生活保障（以下简称城乡低保）标准，且符合当地最低生活保障家庭经济状况规定的家庭，给予最低生活保障。
明示公共机构与工作事项核对
-/
def check_8df9b92c80c1_11 : Rule :=
  ⟨"县级以上人民政府", "对本省户籍共同生活的家庭成员人均收入低于当地城乡最低生活保障（以下简称城乡低保）标准，且符合当地最低生活保障家庭经济状况规定的家庭，给予最低生活保障", .responsible⟩
theorem rule_8df9b92c80c1_11 (e : Evidence) :
    review check_8df9b92c80c1_11 e = finding check_8df9b92c80c1_11.role true ↔ e.sameCase = true ∧
    e.identity check_8df9b92c80c1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df9b92c80c1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df9b92c80c1_11.office check_8df9b92c80c1_11.remit = .yes :=
  seen_iff check_8df9b92c80c1_11 e
example : tests check_8df9b92c80c1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十三条（节选）　县级以上人民政府对符合规定标准的住房困难的最低生活保障家庭、分散供养的特困人员和低收入家庭以及其他特殊困难家庭，给予住房救助。
明示公共机构与工作事项核对
-/
def check_8df9b92c80c1_43 : Rule :=
  ⟨"县级以上人民政府", "对符合规定标准的住房困难的最低生活保障家庭、分散供养的特困人员和低收入家庭以及其他特殊困难家庭，给予住房救助", .responsible⟩
theorem rule_8df9b92c80c1_43 (e : Evidence) :
    review check_8df9b92c80c1_43 e = finding check_8df9b92c80c1_43.role true ↔ e.sameCase = true ∧
    e.identity check_8df9b92c80c1_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df9b92c80c1_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df9b92c80c1_43.office check_8df9b92c80c1_43.remit = .yes :=
  seen_iff check_8df9b92c80c1_43 e
example : tests check_8df9b92c80c1_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责租赁房屋服务管理的机构（以下简称租赁房屋服务管理机构）受公安机关委托，开展租赁房屋治安信息采集、登记等工作。
明示公共机构与工作事项核对
-/
def check_d6857baa7519_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "负责租赁房屋服务管理的机构（以下简称租赁房屋服务管理机构）受公安机关委托，开展租赁房屋治安信息采集、登记等工作", .responsible⟩
theorem rule_d6857baa7519_5 (e : Evidence) :
    review check_d6857baa7519_5 e = finding check_d6857baa7519_5.role true ↔ e.sameCase = true ∧
    e.identity check_d6857baa7519_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6857baa7519_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6857baa7519_5.office check_d6857baa7519_5.remit = .yes :=
  seen_iff check_d6857baa7519_5 e
example : tests check_d6857baa7519_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第四条（节选）　县级以上人民政府对本行政区域内实行省以下垂直管理的行政机关和组织的行政执法实施监督。
明示公共机构与工作事项核对
-/
def check_c63a87e21e80_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内实行省以下垂直管理的行政机关和组织的行政执法实施监督", .responsible⟩
theorem rule_c63a87e21e80_4 (e : Evidence) :
    review check_c63a87e21e80_4 e = finding check_c63a87e21e80_4.role true ↔ e.sameCase = true ∧
    e.identity check_c63a87e21e80_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c63a87e21e80_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c63a87e21e80_4.office check_c63a87e21e80_4.remit = .yes :=
  seen_iff check_c63a87e21e80_4 e
example : tests check_c63a87e21e80_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五条（节选）　县级以上人民政府根据国民经济和社会发展需要，制定本行政区域的道路运输发展规划，并与国土空间规划相衔接。
明示公共机构与工作事项核对
-/
def check_853061e5b1f4_5 : Rule :=
  ⟨"县级以上人民政府", "根据国民经济和社会发展需要，制定本行政区域的道路运输发展规划，并与国土空间规划相衔接", .responsible⟩
theorem rule_853061e5b1f4_5 (e : Evidence) :
    review check_853061e5b1f4_5 e = finding check_853061e5b1f4_5.role true ↔ e.sameCase = true ∧
    e.identity check_853061e5b1f4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_853061e5b1f4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_853061e5b1f4_5.office check_853061e5b1f4_5.remit = .yes :=
  seen_iff check_853061e5b1f4_5 e
example : tests check_853061e5b1f4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第八条（节选）　铁路公安机关、地方公安机关按照职责分工，共同维护车站、列车等铁路场所和铁路沿线的治安秩序。
明示公共机构与工作事项核对
-/
def check_e0da50bc38ba_8 : Rule :=
  ⟨"铁路公安机关、地方公安机关", "按照职责分工，共同维护车站、列车等铁路场所和铁路沿线的治安秩序", .responsible⟩
theorem rule_e0da50bc38ba_8 (e : Evidence) :
    review check_e0da50bc38ba_8 e = finding check_e0da50bc38ba_8.role true ↔ e.sameCase = true ∧
    e.identity check_e0da50bc38ba_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e0da50bc38ba_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e0da50bc38ba_8.office check_e0da50bc38ba_8.remit = .yes :=
  seen_iff check_e0da50bc38ba_8 e
example : tests check_e0da50bc38ba_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三十一条（节选）　县级以上人民政府对列入本级非物质文化遗产代表性项目名录的项目给予项目保护传承经费，对非物质文化遗产代表性项目的代表性传承人开展传承、传播活动给予传承人补助费。
明示公共机构与工作事项核对
-/
def check_f545c813c3d9_31 : Rule :=
  ⟨"县级以上人民政府", "对列入本级非物质文化遗产代表性项目名录的项目给予项目保护传承经费，对非物质文化遗产代表性项目的代表性传承人开展传承、传播活动给予传承人补助费", .responsible⟩
theorem rule_f545c813c3d9_31 (e : Evidence) :
    review check_f545c813c3d9_31 e = finding check_f545c813c3d9_31.role true ↔ e.sameCase = true ∧
    e.identity check_f545c813c3d9_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f545c813c3d9_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f545c813c3d9_31.office check_f545c813c3d9_31.remit = .yes :=
  seen_iff check_f545c813c3d9_31 e
example : tests check_f545c813c3d9_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第八条（节选）　乡镇人民政府、街道办事处按照职责，在革命遗址保护主管部门的指导下做好所在区域内革命遗址保护的相关工作。
明示公共机构与工作事项核对
-/
def check_7bb08f1a1c01_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "按照职责，在革命遗址保护主管部门的指导下做好所在区域内革命遗址保护的相关工作", .responsible⟩
theorem rule_7bb08f1a1c01_8 (e : Evidence) :
    review check_7bb08f1a1c01_8 e = finding check_7bb08f1a1c01_8.role true ↔ e.sameCase = true ∧
    e.identity check_7bb08f1a1c01_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bb08f1a1c01_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bb08f1a1c01_8.office check_7bb08f1a1c01_8.remit = .yes :=
  seen_iff check_7bb08f1a1c01_8 e
example : tests check_7bb08f1a1c01_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第六条（节选）　乡镇人民政府和街道办事处负责本辖区的食品安全隐患排查、信息报告、协助执法、宣传引导等相关工作，确定食品安全协管员、信息员，协助食品安全监督管理部门做好食品安全工作。
明示公共机构与工作事项核对
-/
def check_963e732d8d37_6 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "负责本辖区的食品安全隐患排查、信息报告、协助执法、宣传引导等相关工作，确定食品安全协管员、信息员，协助食品安全监督管理部门做好食品安全工作", .responsible⟩
theorem rule_963e732d8d37_6 (e : Evidence) :
    review check_963e732d8d37_6 e = finding check_963e732d8d37_6.role true ↔ e.sameCase = true ∧
    e.identity check_963e732d8d37_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_963e732d8d37_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_963e732d8d37_6.office check_963e732d8d37_6.remit = .yes :=
  seen_iff check_963e732d8d37_6 e
example : tests check_963e732d8d37_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
