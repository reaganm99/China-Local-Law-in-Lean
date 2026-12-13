import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十七条（节选）　各级人民政府应当坚持以社会主义核心价值观为引领，大力弘扬民族精神和时代精神，弘扬中华民族传统美德，组织开展新时代文明实践活动，加强农村精神文明建设和公民道德建设，继承发展中华优秀传统文化，引导村民尊法学法守法用法、强化法治意识和观念，培育文明乡风、良好家风、淳朴民风，提高乡村社会文明程度。
机构身份与应办事项记录
-/
def check_3d4c7a530326_37 : Rule :=
  ⟨"各级人民政府", "坚持以社会主义核心价值观为引领，大力弘扬民族精神和时代精神，弘扬中华民族传统美德，组织开展新时代文明实践活动，加强农村精神文明建设和公民道德建设，继承发展中华优秀传统文化，引导村民尊法学法守法用法、强化法治意识和观念，培育文明乡风、良好家风、淳朴民风，提高乡村社会文明程度", .duty⟩
theorem rule_3d4c7a530326_37 (e : Evidence) :
    review check_3d4c7a530326_37 e = finding check_3d4c7a530326_37.role true ↔ e.sameCase = true ∧
    e.identity check_3d4c7a530326_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d4c7a530326_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d4c7a530326_37.office check_3d4c7a530326_37.remit = .yes :=
  seen_iff check_3d4c7a530326_37 e
example : tests check_3d4c7a530326_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第五十二条（节选）　市、州和县级人民政府可以认定本级传统村落，其保护和发展参照本条例执行。
机构身份与可选事项记录
-/
def check_bc7c48a1e45f_52 : Rule :=
  ⟨"市、州和县级人民政府", "认定本级传统村落，其保护和发展参照本条例执行", .permission⟩
theorem rule_bc7c48a1e45f_52 (e : Evidence) :
    review check_bc7c48a1e45f_52 e = finding check_bc7c48a1e45f_52.role true ↔ e.sameCase = true ∧
    e.identity check_bc7c48a1e45f_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc7c48a1e45f_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc7c48a1e45f_52.office check_bc7c48a1e45f_52.remit = .yes :=
  seen_iff check_bc7c48a1e45f_52 e
example : tests check_bc7c48a1e45f_52 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十条（节选）　供销合作社负责组织实施新农村现代流通服务网络工程建设和综合服务体系建设，培育农产品批发交易市场，重点发展农资现代经营服务网络、农村日用消费品现代经营网络、农副产品现代流通网络、再生资源回收利用网络、农村信息化服务网络。
机构身份与职责记录
-/
def check_8cb4a4378733_20 : Rule :=
  ⟨"供销合作社", "组织实施新农村现代流通服务网络工程建设和综合服务体系建设，培育农产品批发交易市场，重点发展农资现代经营服务网络、农村日用消费品现代经营网络、农副产品现代流通网络、再生资源回收利用网络、农村信息化服务网络", .responsible⟩
theorem rule_8cb4a4378733_20 (e : Evidence) :
    review check_8cb4a4378733_20 e = finding check_8cb4a4378733_20.role true ↔ e.sameCase = true ∧
    e.identity check_8cb4a4378733_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cb4a4378733_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cb4a4378733_20.office check_8cb4a4378733_20.remit = .yes :=
  seen_iff check_8cb4a4378733_20 e
example : tests check_8cb4a4378733_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十三条（节选）　基层供销合作社应当自主经营，自负盈亏，依法纳税，加强内部管理，完善经营机制，开拓城乡市场，拓宽为农服务领域，增强为农服务功能。
机构身份与应办事项记录
-/
def check_8cb4a4378733_23 : Rule :=
  ⟨"基层供销合作社", "自主经营，自负盈亏，依法纳税，加强内部管理，完善经营机制，开拓城乡市场，拓宽为农服务领域，增强为农服务功能", .duty⟩
theorem rule_8cb4a4378733_23 (e : Evidence) :
    review check_8cb4a4378733_23 e = finding check_8cb4a4378733_23.role true ↔ e.sameCase = true ∧
    e.identity check_8cb4a4378733_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cb4a4378733_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cb4a4378733_23.office check_8cb4a4378733_23.remit = .yes :=
  seen_iff check_8cb4a4378733_23 e
example : tests check_8cb4a4378733_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反相关法律、法规和国家政策规定，侵害妇女权益的内容责令改正。
机构身份与应办事项记录
-/
def check_8c87335f528a_33 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反相关法律、法规和国家政策规定，侵害妇女权益的内容责令改正", .duty⟩
theorem rule_8c87335f528a_33 (e : Evidence) :
    review check_8c87335f528a_33 e = finding check_8c87335f528a_33.role true ↔ e.sameCase = true ∧
    e.identity check_8c87335f528a_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c87335f528a_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c87335f528a_33.office check_8c87335f528a_33.remit = .yes :=
  seen_iff check_8c87335f528a_33 e
example : tests check_8c87335f528a_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第三条（节选）　县级以上人民政府及其侨务工作机构负责本行政区域内的侨务工作，组织协调有关部门做好保护归侨、侨眷合法权益的工作。
机构身份与职责记录
-/
def check_a0ab15c35129_3 : Rule :=
  ⟨"县级以上人民政府及其侨务工作机构", "本行政区域内的侨务工作，组织协调有关部门做好保护归侨、侨眷合法权益的工作", .responsible⟩
theorem rule_a0ab15c35129_3 (e : Evidence) :
    review check_a0ab15c35129_3 e = finding check_a0ab15c35129_3.role true ↔ e.sameCase = true ∧
    e.identity check_a0ab15c35129_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a0ab15c35129_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a0ab15c35129_3.office check_a0ab15c35129_3.remit = .yes :=
  seen_iff check_a0ab15c35129_3 e
example : tests check_a0ab15c35129_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六条（节选）　县级以上人民政府住房城乡建设主管部门和其他有关部门不得违反法定程序审批建设项目或者擅自简化基本建设程序。
机构身份与禁止事项记录
-/
def check_314e16b7b217_6 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门和其他有关部门", "违反法定程序审批建设项目或者擅自简化基本建设程序", .prohibition⟩
theorem rule_314e16b7b217_6 (e : Evidence) :
    review check_314e16b7b217_6 e = finding check_314e16b7b217_6.role true ↔ e.sameCase = true ∧
    e.identity check_314e16b7b217_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_314e16b7b217_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_314e16b7b217_6.office check_314e16b7b217_6.remit = .yes :=
  seen_iff check_314e16b7b217_6 e
example : tests check_314e16b7b217_6 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十七条（节选）　各级人民政府可以聘请热心公益的社会各界人士，担任生态文明建设监督员，对生态文明建设提出意见和建议，及时发现、劝阻、报告不符合生态文明建设要求的行为。
机构身份与可选事项记录
-/
def check_7dcdcdea39ef_67 : Rule :=
  ⟨"各级人民政府", "聘请热心公益的社会各界人士，担任生态文明建设监督员，对生态文明建设提出意见和建议，及时发现、劝阻、报告不符合生态文明建设要求的行为", .permission⟩
theorem rule_7dcdcdea39ef_67 (e : Evidence) :
    review check_7dcdcdea39ef_67 e = finding check_7dcdcdea39ef_67.role true ↔ e.sameCase = true ∧
    e.identity check_7dcdcdea39ef_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dcdcdea39ef_67.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dcdcdea39ef_67.office check_7dcdcdea39ef_67.remit = .yes :=
  seen_iff check_7dcdcdea39ef_67 e
example : tests check_7dcdcdea39ef_67 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
