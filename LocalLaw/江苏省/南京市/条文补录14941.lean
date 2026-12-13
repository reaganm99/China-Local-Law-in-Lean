import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二条（节选）　市人民代表大会行使职权，坚持党的领导、人民当家作主、依法治国有机统一。
明示公共机构与工作事项核对
-/
def check_7790d977aa8b_2 : Rule :=
  ⟨"市人民代表大会", "行使职权，坚持党的领导、人民当家作主、依法治国有机统一", .responsible⟩
theorem rule_7790d977aa8b_2 (e : Evidence) :
    review check_7790d977aa8b_2 e = finding check_7790d977aa8b_2.role true ↔ e.sameCase = true ∧
    e.identity check_7790d977aa8b_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7790d977aa8b_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7790d977aa8b_2.office check_7790d977aa8b_2.remit = .yes :=
  seen_iff check_7790d977aa8b_2 e
example : tests check_7790d977aa8b_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三条（节选）　市人民代表大会行使职权，坚持实行民主集中制原则，践行全过程人民民主。
明示公共机构与工作事项核对
-/
def check_7790d977aa8b_3 : Rule :=
  ⟨"市人民代表大会", "行使职权，坚持实行民主集中制原则，践行全过程人民民主", .responsible⟩
theorem rule_7790d977aa8b_3 (e : Evidence) :
    review check_7790d977aa8b_3 e = finding check_7790d977aa8b_3.role true ↔ e.sameCase = true ∧
    e.identity check_7790d977aa8b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7790d977aa8b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7790d977aa8b_3.office check_7790d977aa8b_3.remit = .yes :=
  seen_iff check_7790d977aa8b_3 e
example : tests check_7790d977aa8b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十三条（节选）　生态环境行政主管部门会同大数据管理、发展和改革、教育、科学技术、工业和信息化、公安、规划和自然资源、城乡建设、水务、城市管理、绿化园林、农业农村、商务、卫生健康、应急管理等行政主管部门，建设全市固体废物信息平台，加强信息共享和协作，提升固体废物产生、收集、贮存、运输、利用、处置等全过程信息化管理服务水平。
明示公共机构与工作事项核对
-/
def check_121b064c85d5_13 : Rule :=
  ⟨"生态环境行政主管部门", "会同大数据管理、发展和改革、教育、科学技术、工业和信息化、公安、规划和自然资源、城乡建设、水务、城市管理、绿化园林、农业农村、商务、卫生健康、应急管理等行政主管部门，建设全市固体废物信息平台，加强信息共享和协作，提升固体废物产生、收集、贮存、运输、利用、处置等全过程信息化管理服务水平", .responsible⟩
theorem rule_121b064c85d5_13 (e : Evidence) :
    review check_121b064c85d5_13 e = finding check_121b064c85d5_13.role true ↔ e.sameCase = true ∧
    e.identity check_121b064c85d5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_121b064c85d5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_121b064c85d5_13.office check_121b064c85d5_13.remit = .yes :=
  seen_iff check_121b064c85d5_13 e
example : tests check_121b064c85d5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十六条（节选）　市城市管理行政主管部门会同市公安、住房和城乡建设、环境保护等行政主管部门建立建筑垃圾联合整治管理机制，研究分析建筑垃圾运输动态情况，指导协调全市建筑垃圾运输管理执法工作，督查考核各区、县建筑垃圾运输整治情况，指挥全市建筑垃圾运输重大整治行动。
明示公共机构与工作事项核对
-/
def check_d8a6dd6de064_26 : Rule :=
  ⟨"市城市管理行政主管部门", "会同市公安、住房和城乡建设、环境保护等行政主管部门建立建筑垃圾联合整治管理机制，研究分析建筑垃圾运输动态情况，指导协调全市建筑垃圾运输管理执法工作，督查考核各区、县建筑垃圾运输整治情况，指挥全市建筑垃圾运输重大整治行动", .responsible⟩
theorem rule_d8a6dd6de064_26 (e : Evidence) :
    review check_d8a6dd6de064_26 e = finding check_d8a6dd6de064_26.role true ↔ e.sameCase = true ∧
    e.identity check_d8a6dd6de064_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d8a6dd6de064_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d8a6dd6de064_26.office check_d8a6dd6de064_26.remit = .yes :=
  seen_iff check_d8a6dd6de064_26 e
example : tests check_d8a6dd6de064_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第八条（节选）　应急管理行政主管部门负责本行政区域内安全生产工作的综合监督管理，指导、协调、监督安全生产工作。
明示公共机构与工作事项核对
-/
def check_6ccc1caf355f_8 : Rule :=
  ⟨"应急管理行政主管部门", "负责本行政区域内安全生产工作的综合监督管理，指导、协调、监督安全生产工作", .responsible⟩
theorem rule_6ccc1caf355f_8 (e : Evidence) :
    review check_6ccc1caf355f_8 e = finding check_6ccc1caf355f_8.role true ↔ e.sameCase = true ∧
    e.identity check_6ccc1caf355f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ccc1caf355f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ccc1caf355f_8.office check_6ccc1caf355f_8.remit = .yes :=
  seen_iff check_6ccc1caf355f_8 e
example : tests check_6ccc1caf355f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划，建立健全资金投入和保障机制，保障消防工作与经济社会发展相适应。
明示公共机构与工作事项核对
-/
def check_46663b52e1c9_4 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划，建立健全资金投入和保障机制，保障消防工作与经济社会发展相适应", .responsible⟩
theorem rule_46663b52e1c9_4 (e : Evidence) :
    review check_46663b52e1c9_4 e = finding check_46663b52e1c9_4.role true ↔ e.sameCase = true ∧
    e.identity check_46663b52e1c9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46663b52e1c9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46663b52e1c9_4.office check_46663b52e1c9_4.remit = .yes :=
  seen_iff check_46663b52e1c9_4 e
example : tests check_46663b52e1c9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第九条（节选）　市、区和江北新区消防安全委员会根据本级人民政府消防工作职责协调解决本地区消防工作中的重大问题，督促成员单位落实本系统、本行业的消防工作职责。
明示公共机构与工作事项核对
-/
def check_46663b52e1c9_9 : Rule :=
  ⟨"市、区和江北新区消防安全委员会", "根据本级人民政府消防工作职责协调解决本地区消防工作中的重大问题，督促成员单位落实本系统、本行业的消防工作职责", .responsible⟩
theorem rule_46663b52e1c9_9 (e : Evidence) :
    review check_46663b52e1c9_9 e = finding check_46663b52e1c9_9.role true ↔ e.sameCase = true ∧
    e.identity check_46663b52e1c9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46663b52e1c9_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46663b52e1c9_9.office check_46663b52e1c9_9.remit = .yes :=
  seen_iff check_46663b52e1c9_9 e
example : tests check_46663b52e1c9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四十九条（节选）　市人民政府支持创建综合性国家科学中心和区域科技创新中心，深化科技体制综合改革，发挥科教资源优势，增强自主创新能力，提高产业协同水平，发挥辐射带动作用。
明示公共机构与工作事项核对
-/
def check_3287e27298cb_49 : Rule :=
  ⟨"市人民政府", "支持创建综合性国家科学中心和区域科技创新中心，深化科技体制综合改革，发挥科教资源优势，增强自主创新能力，提高产业协同水平，发挥辐射带动作用", .responsible⟩
theorem rule_3287e27298cb_49 (e : Evidence) :
    review check_3287e27298cb_49 e = finding check_3287e27298cb_49.role true ↔ e.sameCase = true ∧
    e.identity check_3287e27298cb_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3287e27298cb_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3287e27298cb_49.office check_3287e27298cb_49.remit = .yes :=
  seen_iff check_3287e27298cb_49 e
example : tests check_3287e27298cb_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十二条（节选）　江北新区管理机构负责直管区、共建区范围内的管线重大事故应急预案的编制和实施，并定期组织开展执法和专项整治工作。
明示公共机构与工作事项核对
-/
def check_6713cf1183f8_42 : Rule :=
  ⟨"江北新区管理机构", "负责直管区、共建区范围内的管线重大事故应急预案的编制和实施，并定期组织开展执法和专项整治工作", .responsible⟩
theorem rule_6713cf1183f8_42 (e : Evidence) :
    review check_6713cf1183f8_42 e = finding check_6713cf1183f8_42.role true ↔ e.sameCase = true ∧
    e.identity check_6713cf1183f8_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6713cf1183f8_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6713cf1183f8_42.office check_6713cf1183f8_42.remit = .yes :=
  seen_iff check_6713cf1183f8_42 e
example : tests check_6713cf1183f8_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十六条（节选）　文化和旅游行政主管部门对未依法履行修缮、保养及其安全管理义务的保护责任人，通过警示提醒、约谈、指导等方式，督促其依法履行职责。
明示公共机构与工作事项核对
-/
def check_95c5d8b0a110_26 : Rule :=
  ⟨"文化和旅游行政主管部门", "对未依法履行修缮、保养及其安全管理义务的保护责任人，通过警示提醒、约谈、指导等方式，督促其依法履行职责", .responsible⟩
theorem rule_95c5d8b0a110_26 (e : Evidence) :
    review check_95c5d8b0a110_26 e = finding check_95c5d8b0a110_26.role true ↔ e.sameCase = true ∧
    e.identity check_95c5d8b0a110_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95c5d8b0a110_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95c5d8b0a110_26.office check_95c5d8b0a110_26.remit = .yes :=
  seen_iff check_95c5d8b0a110_26 e
example : tests check_95c5d8b0a110_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
