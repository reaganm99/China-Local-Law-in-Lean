import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十一条（节选）　县级以上的各级人民代表大会常务委员会或者乡级人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_9dd5f7b353fc_51 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡级人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_9dd5f7b353fc_51 (e : Evidence) :
    review check_9dd5f7b353fc_51 e = finding check_9dd5f7b353fc_51.role true ↔ e.sameCase = true ∧
    e.identity check_9dd5f7b353fc_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd5f7b353fc_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd5f7b353fc_51.office check_9dd5f7b353fc_51.remit = .yes :=
  seen_iff check_9dd5f7b353fc_51 e
example : tests check_9dd5f7b353fc_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第六条（节选）　县级以上劳动行政部门根据矿山安全监督工作的实际需要，配备矿山安全监察员。
明示公共机构与工作事项核对
-/
def check_c96271d04ce1_6 : Rule :=
  ⟨"县级以上劳动行政部门", "根据矿山安全监督工作的实际需要，配备矿山安全监察员", .responsible⟩
theorem rule_c96271d04ce1_6 (e : Evidence) :
    review check_c96271d04ce1_6 e = finding check_c96271d04ce1_6.role true ↔ e.sameCase = true ∧
    e.identity check_c96271d04ce1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c96271d04ce1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c96271d04ce1_6.office check_c96271d04ce1_6.remit = .yes :=
  seen_iff check_c96271d04ce1_6 e
example : tests check_c96271d04ce1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十五条（节选）　县级以上人民政府司法行政部门指导本行政区域内人民调解工作，履行备案审查、指导建立健全人民调解工作制度、组织培训人民调解员、总结交流人民调解工作经验等职责。
明示公共机构与工作事项核对
-/
def check_93e482a949c5_35 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "指导本行政区域内人民调解工作，履行备案审查、指导建立健全人民调解工作制度、组织培训人民调解员、总结交流人民调解工作经验等职责", .responsible⟩
theorem rule_93e482a949c5_35 (e : Evidence) :
    review check_93e482a949c5_35 e = finding check_93e482a949c5_35.role true ↔ e.sameCase = true ∧
    e.identity check_93e482a949c5_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93e482a949c5_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93e482a949c5_35.office check_93e482a949c5_35.remit = .yes :=
  seen_iff check_93e482a949c5_35 e
example : tests check_93e482a949c5_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十七条（节选）　基层人民法院指导人民调解业务工作，协助司法行政部门培训人民调解员。
明示公共机构与工作事项核对
-/
def check_93e482a949c5_37 : Rule :=
  ⟨"基层人民法院", "指导人民调解业务工作，协助司法行政部门培训人民调解员", .responsible⟩
theorem rule_93e482a949c5_37 (e : Evidence) :
    review check_93e482a949c5_37 e = finding check_93e482a949c5_37.role true ↔ e.sameCase = true ∧
    e.identity check_93e482a949c5_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93e482a949c5_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93e482a949c5_37.office check_93e482a949c5_37.remit = .yes :=
  seen_iff check_93e482a949c5_37 e
example : tests check_93e482a949c5_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十九条（节选）　人民调解委员会对人民法院征得当事人同意后委托的、已经进入诉讼程序的告诉才处理的刑事自诉案件和刑事附带的民事案件进行调解，参照本条例。
明示公共机构与工作事项核对
-/
def check_93e482a949c5_39 : Rule :=
  ⟨"人民调解委员会", "对人民法院征得当事人同意后委托的、已经进入诉讼程序的告诉才处理的刑事自诉案件和刑事附带的民事案件进行调解，参照本条例", .responsible⟩
theorem rule_93e482a949c5_39 (e : Evidence) :
    review check_93e482a949c5_39 e = finding check_93e482a949c5_39.role true ↔ e.sameCase = true ∧
    e.identity check_93e482a949c5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93e482a949c5_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93e482a949c5_39.office check_93e482a949c5_39.remit = .yes :=
  seen_iff check_93e482a949c5_39 e
example : tests check_93e482a949c5_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第五条（节选）　县级以上地方人民政府审计机关对内部审计工作进行业务指导和监督。
明示公共机构与工作事项核对
-/
def check_d6cd9254226c_5 : Rule :=
  ⟨"县级以上地方人民政府审计机关", "对内部审计工作进行业务指导和监督", .responsible⟩
theorem rule_d6cd9254226c_5 (e : Evidence) :
    review check_d6cd9254226c_5 e = finding check_d6cd9254226c_5.role true ↔ e.sameCase = true ∧
    e.identity check_d6cd9254226c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6cd9254226c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6cd9254226c_5.office check_d6cd9254226c_5.remit = .yes :=
  seen_iff check_d6cd9254226c_5 e
example : tests check_d6cd9254226c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十条（节选）　农业机械主管部门对机电提灌机械产品的生产实行产品质量监督，对产品的销售、维修、推广实行行业管理。
明示公共机构与工作事项核对
-/
def check_b6471b7a2ca4_20 : Rule :=
  ⟨"农业机械主管部门", "对机电提灌机械产品的生产实行产品质量监督，对产品的销售、维修、推广实行行业管理", .responsible⟩
theorem rule_b6471b7a2ca4_20 (e : Evidence) :
    review check_b6471b7a2ca4_20 e = finding check_b6471b7a2ca4_20.role true ↔ e.sameCase = true ∧
    e.identity check_b6471b7a2ca4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6471b7a2ca4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6471b7a2ca4_20.office check_b6471b7a2ca4_20.remit = .yes :=
  seen_iff check_b6471b7a2ca4_20 e
example : tests check_b6471b7a2ca4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十二条（节选）　司法鉴定机构、司法鉴定人在司法行政部门指导下，依法成立司法鉴定行业协会。
明示公共机构与工作事项核对
-/
def check_7268988f6dfc_42 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人在司法行政部门", "指导下，依法成立司法鉴定行业协会", .responsible⟩
theorem rule_7268988f6dfc_42 (e : Evidence) :
    review check_7268988f6dfc_42 e = finding check_7268988f6dfc_42.role true ↔ e.sameCase = true ∧
    e.identity check_7268988f6dfc_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7268988f6dfc_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7268988f6dfc_42.office check_7268988f6dfc_42.remit = .yes :=
  seen_iff check_7268988f6dfc_42 e
example : tests check_7268988f6dfc_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十一条（节选）　嘉陵江流域县级以上地方人民政府有关部门与相邻省、直辖市同级人民政府有关部门建立生态环境违法行为相互告知制度，及时通报违法行为处理情况，预防和处置跨行政区域的污染纠纷。
明示公共机构与工作事项核对
-/
def check_2776517efd7d_91 : Rule :=
  ⟨"嘉陵江流域县级以上地方人民政府有关部门与相邻省、直辖市同级人民政府有关部门", "建立生态环境违法行为相互告知制度，及时通报违法行为处理情况，预防和处置跨行政区域的污染纠纷", .responsible⟩
theorem rule_2776517efd7d_91 (e : Evidence) :
    review check_2776517efd7d_91 e = finding check_2776517efd7d_91.role true ↔ e.sameCase = true ∧
    e.identity check_2776517efd7d_91.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2776517efd7d_91.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2776517efd7d_91.office check_2776517efd7d_91.remit = .yes :=
  seen_iff check_2776517efd7d_91 e
example : tests check_2776517efd7d_91 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十六条（节选）　嘉陵江流域县级以上人民代表大会常务委员会与相邻省、直辖市同级人民代表大会常务委员会建立监督协作机制，协同开展执法检查、视察、专题调研等活动，加强对贯彻实施生态环境法律、法规、政策措施和本条例情况的监督。
明示公共机构与工作事项核对
-/
def check_2776517efd7d_96 : Rule :=
  ⟨"嘉陵江流域县级以上人民代表大会常务委员会与相邻省、直辖市同级人民代表大会常务委员会", "建立监督协作机制，协同开展执法检查、视察、专题调研等活动，加强对贯彻实施生态环境法律、法规、政策措施和本条例情况的监督", .responsible⟩
theorem rule_2776517efd7d_96 (e : Evidence) :
    review check_2776517efd7d_96 e = finding check_2776517efd7d_96.role true ↔ e.sameCase = true ∧
    e.identity check_2776517efd7d_96.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2776517efd7d_96.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2776517efd7d_96.office check_2776517efd7d_96.remit = .yes :=
  seen_iff check_2776517efd7d_96 e
example : tests check_2776517efd7d_96 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第七条（节选）　各级人民政府对在改善安全生产条件、防止生产安全事故、参加抢险救援等方面取得显著成绩以及举报生产安全事故、安全生产违法行为和重大安全隐患的有功人员给予表彰和奖励，对专职从事安全生产监督管理的人员建立必要的激励保障机制。
明示公共机构与工作事项核对
-/
def check_57de30009e03_7 : Rule :=
  ⟨"各级人民政府", "对在改善安全生产条件、防止生产安全事故、参加抢险救援等方面取得显著成绩以及举报生产安全事故、安全生产违法行为和重大安全隐患的有功人员给予表彰和奖励，对专职从事安全生产监督管理的人员建立必要的激励保障机制", .responsible⟩
theorem rule_57de30009e03_7 (e : Evidence) :
    review check_57de30009e03_7 e = finding check_57de30009e03_7.role true ↔ e.sameCase = true ∧
    e.identity check_57de30009e03_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57de30009e03_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57de30009e03_7.office check_57de30009e03_7.remit = .yes :=
  seen_iff check_57de30009e03_7 e
example : tests check_57de30009e03_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十条（节选）　公安机关、人民检察院、人民法院和司法行政部门建立未成年人司法联席会议制度，健全完善工作联动机制，加强工作衔接。
明示公共机构与工作事项核对
-/
def check_fc14fff78fca_80 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "建立未成年人司法联席会议制度，健全完善工作联动机制，加强工作衔接", .responsible⟩
theorem rule_fc14fff78fca_80 (e : Evidence) :
    review check_fc14fff78fca_80 e = finding check_fc14fff78fca_80.role true ↔ e.sameCase = true ∧
    e.identity check_fc14fff78fca_80.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc14fff78fca_80.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc14fff78fca_80.office check_fc14fff78fca_80.remit = .yes :=
  seen_iff check_fc14fff78fca_80 e
example : tests check_fc14fff78fca_80 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第七条（节选）　县级以上地方各级人民政府鼓励和支持开展气象灾害发生机理和气象灾害监测、预报、预警、防御、风险管理等领域的科学研究、技术创新、成果转化，推动新型设备布局和应用，加强人工智能、大数据、物联网等现代技术应用，推动智慧气象服务体系建设，提升气象灾害防御能力。
明示公共机构与工作事项核对
-/
def check_4be96bf117c6_7 : Rule :=
  ⟨"县级以上地方各级人民政府", "鼓励和支持开展气象灾害发生机理和气象灾害监测、预报、预警、防御、风险管理等领域的科学研究、技术创新、成果转化，推动新型设备布局和应用，加强人工智能、大数据、物联网等现代技术应用，推动智慧气象服务体系建设，提升气象灾害防御能力", .responsible⟩
theorem rule_4be96bf117c6_7 (e : Evidence) :
    review check_4be96bf117c6_7 e = finding check_4be96bf117c6_7.role true ↔ e.sameCase = true ∧
    e.identity check_4be96bf117c6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4be96bf117c6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4be96bf117c6_7.office check_4be96bf117c6_7.remit = .yes :=
  seen_iff check_4be96bf117c6_7 e
example : tests check_4be96bf117c6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三条（节选）　县级以上人民政府交通行政主管部门依照法定职责、权限主管本行政区域内水路交通管理工作。
明示公共机构与工作事项核对
-/
def check_5395ba9b949f_3 : Rule :=
  ⟨"县级以上人民政府交通行政主管部门", "依照法定职责、权限主管本行政区域内水路交通管理工作", .responsible⟩
theorem rule_5395ba9b949f_3 (e : Evidence) :
    review check_5395ba9b949f_3 e = finding check_5395ba9b949f_3.role true ↔ e.sameCase = true ∧
    e.identity check_5395ba9b949f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5395ba9b949f_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5395ba9b949f_3.office check_5395ba9b949f_3.remit = .yes :=
  seen_iff check_5395ba9b949f_3 e
example : tests check_5395ba9b949f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十三条（节选）　县级以上地方人民政府根据需要与相邻省、自治区、直辖市同级人民政府建立跨省河湖协作机制，按照国家和省有关规定在规划编制、管理保护、监督执法、信息共享、问题处置等方面进行协作。
明示公共机构与工作事项核对
-/
def check_f73a5d331b4b_33 : Rule :=
  ⟨"县级以上地方人民政府", "根据需要与相邻省、自治区、直辖市同级人民政府建立跨省河湖协作机制，按照国家和省有关规定在规划编制、管理保护、监督执法、信息共享、问题处置等方面进行协作", .responsible⟩
theorem rule_f73a5d331b4b_33 (e : Evidence) :
    review check_f73a5d331b4b_33 e = finding check_f73a5d331b4b_33.role true ↔ e.sameCase = true ∧
    e.identity check_f73a5d331b4b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f73a5d331b4b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f73a5d331b4b_33.office check_f73a5d331b4b_33.remit = .yes :=
  seen_iff check_f73a5d331b4b_33 e
example : tests check_f73a5d331b4b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十条（节选）　开发区等园区的管理机构按照有关规定负责管理区域内的消防工作。
明示公共机构与工作事项核对
-/
def check_f0d06874fe7c_10 : Rule :=
  ⟨"开发区等园区的管理机构", "按照有关规定负责管理区域内的消防工作", .responsible⟩
theorem rule_f0d06874fe7c_10 (e : Evidence) :
    review check_f0d06874fe7c_10 e = finding check_f0d06874fe7c_10.role true ↔ e.sameCase = true ∧
    e.identity check_f0d06874fe7c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f0d06874fe7c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f0d06874fe7c_10.office check_f0d06874fe7c_10.remit = .yes :=
  seen_iff check_f0d06874fe7c_10 e
example : tests check_f0d06874fe7c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十六条（节选）　县级以上地方人民代表大会及其常务委员会依法对本级人民政府、人民法院、人民检察院履行纠纷多元化解工作职责进行监督。
明示公共机构与工作事项核对
-/
def check_626c251a338b_46 : Rule :=
  ⟨"县级以上地方人民代表大会及其常务委员会", "依法对本级人民政府、人民法院、人民检察院履行纠纷多元化解工作职责进行监督", .responsible⟩
theorem rule_626c251a338b_46 (e : Evidence) :
    review check_626c251a338b_46 e = finding check_626c251a338b_46.role true ↔ e.sameCase = true ∧
    e.identity check_626c251a338b_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_626c251a338b_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_626c251a338b_46.office check_626c251a338b_46.remit = .yes :=
  seen_iff check_626c251a338b_46 e
example : tests check_626c251a338b_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十六条（节选）　地方各级人民政府统筹规划适宜老年人的居住、出行等设施建设，构建老年宜居环境标准体系，采取措施积极推进老年宜居环境建设。
明示公共机构与工作事项核对
-/
def check_8a406e4094cf_56 : Rule :=
  ⟨"地方各级人民政府", "统筹规划适宜老年人的居住、出行等设施建设，构建老年宜居环境标准体系，采取措施积极推进老年宜居环境建设", .responsible⟩
theorem rule_8a406e4094cf_56 (e : Evidence) :
    review check_8a406e4094cf_56 e = finding check_8a406e4094cf_56.role true ↔ e.sameCase = true ∧
    e.identity check_8a406e4094cf_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a406e4094cf_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a406e4094cf_56.office check_8a406e4094cf_56.remit = .yes :=
  seen_iff check_8a406e4094cf_56 e
example : tests check_8a406e4094cf_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十九条（节选）　审计机关对被审计单位管理财政收支的信息系统进行检查时，重点调查了解信息系统稳定性、有效性、安全性和数据真实性、完整性、可靠性等方面的控制情况。
明示公共机构与工作事项核对
-/
def check_1efee7485f97_19 : Rule :=
  ⟨"审计机关", "对被审计单位管理财政收支的信息系统进行检查时，重点调查了解信息系统稳定性、有效性、安全性和数据真实性、完整性、可靠性等方面的控制情况", .responsible⟩
theorem rule_1efee7485f97_19 (e : Evidence) :
    review check_1efee7485f97_19 e = finding check_1efee7485f97_19.role true ↔ e.sameCase = true ∧
    e.identity check_1efee7485f97_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1efee7485f97_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1efee7485f97_19.office check_1efee7485f97_19.remit = .yes :=
  seen_iff check_1efee7485f97_19 e
example : tests check_1efee7485f97_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第四条（节选）　县级以上地方人民政府对本行政区域内辐射环境质量负责，将辐射污染防治工作纳入生态环境保护规划和国土空间规划，建立监管机制，提高监管能力。
明示公共机构与工作事项核对
-/
def check_a693e8884dc3_4 : Rule :=
  ⟨"县级以上地方人民政府", "对本行政区域内辐射环境质量负责，将辐射污染防治工作纳入生态环境保护规划和国土空间规划，建立监管机制，提高监管能力", .responsible⟩
theorem rule_a693e8884dc3_4 (e : Evidence) :
    review check_a693e8884dc3_4 e = finding check_a693e8884dc3_4.role true ↔ e.sameCase = true ∧
    e.identity check_a693e8884dc3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a693e8884dc3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a693e8884dc3_4.office check_a693e8884dc3_4.remit = .yes :=
  seen_iff check_a693e8884dc3_4 e
example : tests check_a693e8884dc3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十一条（节选）　县级以上地方人民政府农业农村主管部门会同生态环境等有关部门依托国家和省有关监测网络，开展土壤污染状况调查评估，加强耕地质量调查和监测评价，动态监测高标准农田污染和地力变化状况。
明示公共机构与工作事项核对
-/
def check_fb28649ae4bb_21 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门", "会同生态环境等有关部门依托国家和省有关监测网络，开展土壤污染状况调查评估，加强耕地质量调查和监测评价，动态监测高标准农田污染和地力变化状况", .responsible⟩
theorem rule_fb28649ae4bb_21 (e : Evidence) :
    review check_fb28649ae4bb_21 e = finding check_fb28649ae4bb_21.role true ↔ e.sameCase = true ∧
    e.identity check_fb28649ae4bb_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb28649ae4bb_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb28649ae4bb_21.office check_fb28649ae4bb_21.remit = .yes :=
  seen_iff check_fb28649ae4bb_21 e
example : tests check_fb28649ae4bb_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十七条（节选）　省人民政府及其有关部门支持天府国际机场加密国际航线和航点城市，探索天府国际机场与泸州港、宜宾港、重庆港等内陆水港互动合作，共同推进多式联运体系建设，全面增强航空枢纽衔接转化和集疏运能力。
明示公共机构与工作事项核对
-/
def check_422eb1c415b2_37 : Rule :=
  ⟨"省人民政府及其有关部门", "支持天府国际机场加密国际航线和航点城市，探索天府国际机场与泸州港、宜宾港、重庆港等内陆水港互动合作，共同推进多式联运体系建设，全面增强航空枢纽衔接转化和集疏运能力", .responsible⟩
theorem rule_422eb1c415b2_37 (e : Evidence) :
    review check_422eb1c415b2_37 e = finding check_422eb1c415b2_37.role true ↔ e.sameCase = true ∧
    e.identity check_422eb1c415b2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_422eb1c415b2_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_422eb1c415b2_37.office check_422eb1c415b2_37.remit = .yes :=
  seen_iff check_422eb1c415b2_37 e
example : tests check_422eb1c415b2_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
