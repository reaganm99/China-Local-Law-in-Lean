import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十七条（节选）　城市副中心统筹生产、生活、生态三大空间，构建“一带、一轴、多组团”的城市空间结构，建设“一带、一轴、两环、一心”的绿色空间体系、“一河三城、一道多点”的历史文化保护传承体系，打造水城共融、蓝绿交织、文化传承的城市特色，建设国际一流的和谐宜居现代化城区。
分句明示机构与承办事项
-/
def check_a6bfe7439702_17 : Rule :=
  ⟨"城市副中心", "统筹生产、生活、生态三大空间，构建“一带、一轴、多组团”的城市空间结构，建设“一带、一轴、两环、一心”的绿色空间体系、“一河三城、一道多点”的历史文化保护传承体系，打造水城共融、蓝绿交织、文化传承的城市特色，建设国际一流的和谐宜居现代化城区", .responsible⟩
theorem rule_a6bfe7439702_17 (e : Evidence) :
    review check_a6bfe7439702_17 e = finding check_a6bfe7439702_17.role true ↔ e.sameCase = true ∧
    e.identity check_a6bfe7439702_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6bfe7439702_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6bfe7439702_17.office check_a6bfe7439702_17.remit = .yes :=
  seen_iff check_a6bfe7439702_17 e
example : tests check_a6bfe7439702_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十条（节选）　城市副中心统筹现状条件和发展目标，有机衔接公共服务组团和家园规划，依法调整街道、乡镇行政区划和街道办事处管理边界，优化资源配置和运行机制，提高城市网格化管理水平，建设与城市副中心建设发展相适应的城市治理和公共服务体系。
分句明示机构与承办事项
-/
def check_a6bfe7439702_50 : Rule :=
  ⟨"城市副中心", "统筹现状条件和发展目标，有机衔接公共服务组团和家园规划，依法调整街道、乡镇行政区划和街道办事处管理边界，优化资源配置和运行机制，提高城市网格化管理水平，建设与城市副中心建设发展相适应的城市治理和公共服务体系", .responsible⟩
theorem rule_a6bfe7439702_50 (e : Evidence) :
    review check_a6bfe7439702_50 e = finding check_a6bfe7439702_50.role true ↔ e.sameCase = true ∧
    e.identity check_a6bfe7439702_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6bfe7439702_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6bfe7439702_50.office check_a6bfe7439702_50.remit = .yes :=
  seen_iff check_a6bfe7439702_50 e
example : tests check_a6bfe7439702_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第八条（节选）　市人民政府根据国家基本公共文化服务指导标准，结合本市经济社会发展水平，制定、公布本市基本公共文化服务实施标准并动态调整；
分句明示机构与承办事项
-/
def check_70b7445c1a91_8 : Rule :=
  ⟨"市人民政府", "根据国家基本公共文化服务指导标准，结合本市经济社会发展水平，制定、公布本市基本公共文化服务实施标准并动态调整", .responsible⟩
theorem rule_70b7445c1a91_8 (e : Evidence) :
    review check_70b7445c1a91_8 e = finding check_70b7445c1a91_8.role true ↔ e.sameCase = true ∧
    e.identity check_70b7445c1a91_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70b7445c1a91_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70b7445c1a91_8.office check_70b7445c1a91_8.remit = .yes :=
  seen_iff check_70b7445c1a91_8 e
example : tests check_70b7445c1a91_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第十九条（节选）　公安机关协助做好工作。
分句明示机构与承办事项
-/
def check_c6ae6edc5ea8_19 : Rule :=
  ⟨"公安机关", "协助做好工作", .responsible⟩
theorem rule_c6ae6edc5ea8_19 (e : Evidence) :
    review check_c6ae6edc5ea8_19 e = finding check_c6ae6edc5ea8_19.role true ↔ e.sameCase = true ∧
    e.identity check_c6ae6edc5ea8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c6ae6edc5ea8_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c6ae6edc5ea8_19.office check_c6ae6edc5ea8_19.remit = .yes :=
  seen_iff check_c6ae6edc5ea8_19 e
example : tests check_c6ae6edc5ea8_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十六条（节选）　市规划自然资源、住房城乡建设部门会同发展改革、财政、科技、经济和信息化、商务、城市管理、交通、水务、园林绿化、消防等部门制定更新导则，明确更新导向、技术标准等，指导城市更新规范实施。
分句明示机构与承办事项
-/
def check_491eeed24ef3_16 : Rule :=
  ⟨"市规划自然资源、住房城乡建设部门", "会同发展改革、财政、科技、经济和信息化、商务、城市管理、交通、水务、园林绿化、消防等部门制定更新导则，明确更新导向、技术标准等，指导城市更新规范实施", .responsible⟩
theorem rule_491eeed24ef3_16 (e : Evidence) :
    review check_491eeed24ef3_16 e = finding check_491eeed24ef3_16.role true ↔ e.sameCase = true ∧
    e.identity check_491eeed24ef3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_491eeed24ef3_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_491eeed24ef3_16.office check_491eeed24ef3_16.remit = .yes :=
  seen_iff check_491eeed24ef3_16 e
example : tests check_491eeed24ef3_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第六条（节选）　市、区安全生产委员会在同级人民政府领导下，研究部署、指导协调、督促落实本行政区域内的安全生产工作。
分句明示机构与承办事项
-/
def check_714a6aeecc12_6 : Rule :=
  ⟨"市、区安全生产委员会在同级人民政府", "领导下，研究部署、指导协调、督促落实本行政区域内的安全生产工作", .responsible⟩
theorem rule_714a6aeecc12_6 (e : Evidence) :
    review check_714a6aeecc12_6 e = finding check_714a6aeecc12_6.role true ↔ e.sameCase = true ∧
    e.identity check_714a6aeecc12_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_714a6aeecc12_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_714a6aeecc12_6.office check_714a6aeecc12_6.remit = .yes :=
  seen_iff check_714a6aeecc12_6 e
example : tests check_714a6aeecc12_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十条（节选）　市和区、县人民政府教育督导机构在本级人民政府领导下负责组织实施本行政区域内的义务教育督导工作，并接受上级教育督导机构的指导。
分句明示机构与承办事项
-/
def check_92bcc0147d61_50 : Rule :=
  ⟨"市和区、县人民政府教育督导机构在本级人民政府", "领导下负责组织实施本行政区域内的义务教育督导工作，并接受上级教育督导机构的指导", .responsible⟩
theorem rule_92bcc0147d61_50 (e : Evidence) :
    review check_92bcc0147d61_50 e = finding check_92bcc0147d61_50.role true ↔ e.sameCase = true ∧
    e.identity check_92bcc0147d61_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92bcc0147d61_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92bcc0147d61_50.office check_92bcc0147d61_50.remit = .yes :=
  seen_iff check_92bcc0147d61_50 e
example : tests check_92bcc0147d61_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第六条（节选）　村民委员会协助乡、民族乡、镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_7a1c3c943ebe_6 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇人民政府开展工作", .responsible⟩
theorem rule_7a1c3c943ebe_6 (e : Evidence) :
    review check_7a1c3c943ebe_6 e = finding check_7a1c3c943ebe_6.role true ↔ e.sameCase = true ∧
    e.identity check_7a1c3c943ebe_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a1c3c943ebe_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a1c3c943ebe_6.office check_7a1c3c943ebe_6.remit = .yes :=
  seen_iff check_7a1c3c943ebe_6 e
example : tests check_7a1c3c943ebe_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第五条（节选）　市和区人民政府领导道路交通安全管理工作，组织有关部门确定管理目标，增加对道路交通安全基础设施和科技管理手段的投入；
分句明示机构与承办事项
-/
def check_b63be49b9f98_5 : Rule :=
  ⟨"市和区人民政府", "领导道路交通安全管理工作，组织有关部门确定管理目标，增加对道路交通安全基础设施和科技管理手段的投入", .responsible⟩
theorem rule_b63be49b9f98_5 (e : Evidence) :
    review check_b63be49b9f98_5 e = finding check_b63be49b9f98_5.role true ↔ e.sameCase = true ∧
    e.identity check_b63be49b9f98_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b63be49b9f98_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b63be49b9f98_5.office check_b63be49b9f98_5.remit = .yes :=
  seen_iff check_b63be49b9f98_5 e
example : tests check_b63be49b9f98_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第八条（节选）　市和区发展改革、财政、生态环境、规划和自然资源、城市管理、园林绿化、农业农村、市场监督管理、公安、城市管理综合执法、文物、文化和旅游、教育等有关部门按照各自职责做好河湖保护的相关工作。
分句明示机构与承办事项
-/
def check_67ba9cb96090_8 : Rule :=
  ⟨"市和区发展改革、财政、生态环境、规划和自然资源、城市管理、园林绿化、农业农村、市场监督管理、公安、城市管理综合执法、文物、文化和旅游、教育等有关部门", "按照各自职责做好河湖保护的相关工作", .responsible⟩
theorem rule_67ba9cb96090_8 (e : Evidence) :
    review check_67ba9cb96090_8 e = finding check_67ba9cb96090_8.role true ↔ e.sameCase = true ∧
    e.identity check_67ba9cb96090_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67ba9cb96090_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67ba9cb96090_8.office check_67ba9cb96090_8.remit = .yes :=
  seen_iff check_67ba9cb96090_8 e
example : tests check_67ba9cb96090_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四条（节选）　市、区人民政府领导本行政区域内的消防工作，制定消防事业发展专项规划并纳入国民经济和社会发展规划，确定本级人民政府有关部门和下级人民政府的消防安全职责，将消防事业经费纳入财政预算，并随着经济社会发展逐步增加。
分句明示机构与承办事项
-/
def check_e9ae54ac125c_4 : Rule :=
  ⟨"市、区人民政府", "领导本行政区域内的消防工作，制定消防事业发展专项规划并纳入国民经济和社会发展规划，确定本级人民政府有关部门和下级人民政府的消防安全职责，将消防事业经费纳入财政预算，并随着经济社会发展逐步增加", .responsible⟩
theorem rule_e9ae54ac125c_4 (e : Evidence) :
    review check_e9ae54ac125c_4 e = finding check_e9ae54ac125c_4.role true ↔ e.sameCase = true ∧
    e.identity check_e9ae54ac125c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9ae54ac125c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9ae54ac125c_4.office check_e9ae54ac125c_4.remit = .yes :=
  seen_iff check_e9ae54ac125c_4 e
example : tests check_e9ae54ac125c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十条（节选）　市、区人民政府防火安全委员会组织、指导、监督本级人民政府有关部门和下级人民政府履行消防工作职责，协调消防基础设施建设、消防组织建设等重大事项，督促重大火灾隐患整改。
分句明示机构与承办事项
-/
def check_e9ae54ac125c_10 : Rule :=
  ⟨"市、区人民政府防火安全委员会组织、指导、监督本级人民政府有关部门和下级人民政府", "履行消防工作职责，协调消防基础设施建设、消防组织建设等重大事项，督促重大火灾隐患整改", .responsible⟩
theorem rule_e9ae54ac125c_10 (e : Evidence) :
    review check_e9ae54ac125c_10 e = finding check_e9ae54ac125c_10.role true ↔ e.sameCase = true ∧
    e.identity check_e9ae54ac125c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9ae54ac125c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9ae54ac125c_10.office check_e9ae54ac125c_10.remit = .yes :=
  seen_iff check_e9ae54ac125c_10 e
example : tests check_e9ae54ac125c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十三条（节选）　规划和自然资源、住房城乡建设等部门依法履行建设工程消防设计审查、消防验收、备案和抽查等消防安全职责，查处相关违法行为。
分句明示机构与承办事项
-/
def check_e9ae54ac125c_13 : Rule :=
  ⟨"规划和自然资源、住房城乡建设等部门", "依法履行建设工程消防设计审查、消防验收、备案和抽查等消防安全职责，查处相关违法行为", .responsible⟩
theorem rule_e9ae54ac125c_13 (e : Evidence) :
    review check_e9ae54ac125c_13 e = finding check_e9ae54ac125c_13.role true ↔ e.sameCase = true ∧
    e.identity check_e9ae54ac125c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9ae54ac125c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9ae54ac125c_13.office check_e9ae54ac125c_13.remit = .yes :=
  seen_iff check_e9ae54ac125c_13 e
example : tests check_e9ae54ac125c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第十五条（节选）　道路运输管理机构依法对道路客货运输驾驶员、道路危险货物运输从业人员、道路运输经理人实行从业资格管理，采取措施提高从业人员的安全和服务水平。
分句明示机构与承办事项
-/
def check_80728dd05c7f_15 : Rule :=
  ⟨"道路运输管理机构", "依法对道路客货运输驾驶员、道路危险货物运输从业人员、道路运输经理人实行从业资格管理，采取措施提高从业人员的安全和服务水平", .responsible⟩
theorem rule_80728dd05c7f_15 (e : Evidence) :
    review check_80728dd05c7f_15 e = finding check_80728dd05c7f_15.role true ↔ e.sameCase = true ∧
    e.identity check_80728dd05c7f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80728dd05c7f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80728dd05c7f_15.office check_80728dd05c7f_15.remit = .yes :=
  seen_iff check_80728dd05c7f_15 e
example : tests check_80728dd05c7f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
