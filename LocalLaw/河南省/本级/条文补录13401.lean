import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十三条（节选）　各级人民法院应当依法公正审理涉及经营主体的各类案件，优化办案流程，严格审理期限，提高审判效率，改进执行工作，提高办案质量。
机构身份与应办事项记录
-/
def check_691b26ad3739_73 : Rule :=
  ⟨"各级人民法院", "依法公正审理涉及经营主体的各类案件，优化办案流程，严格审理期限，提高审判效率，改进执行工作，提高办案质量", .duty⟩
theorem rule_691b26ad3739_73 (e : Evidence) :
    review check_691b26ad3739_73 e = finding check_691b26ad3739_73.role true ↔ e.sameCase = true ∧
    e.identity check_691b26ad3739_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_691b26ad3739_73.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_691b26ad3739_73.office check_691b26ad3739_73.remit = .yes :=
  seen_iff check_691b26ad3739_73 e
example : tests check_691b26ad3739_73 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第五条（节选）　供销合作社应当深化综合改革，完善治理机制，弘扬“扁担精神”，持续打造服务农民生产生活和促进现代农业发展的综合平台，当好党和政府密切联系农民群众的桥梁纽带。
机构身份与应办事项记录
-/
def check_c61d383ebe2d_5 : Rule :=
  ⟨"供销合作社", "深化综合改革，完善治理机制，弘扬“扁担精神”，持续打造服务农民生产生活和促进现代农业发展的综合平台，当好党和政府密切联系农民群众的桥梁纽带", .duty⟩
theorem rule_c61d383ebe2d_5 (e : Evidence) :
    review check_c61d383ebe2d_5 e = finding check_c61d383ebe2d_5.role true ↔ e.sameCase = true ∧
    e.identity check_c61d383ebe2d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c61d383ebe2d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c61d383ebe2d_5.office check_c61d383ebe2d_5.remit = .yes :=
  seen_iff check_c61d383ebe2d_5 e
example : tests check_c61d383ebe2d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十三条（节选）　基层供销合作社可以通过多种形式，与村（社区）基层党组织、村民（居民）委员会、农村集体经济组织等合作，为农民（居民）生产生活提供综合服务。
机构身份与可选事项记录
-/
def check_c61d383ebe2d_23 : Rule :=
  ⟨"基层供销合作社", "通过多种形式，与村（社区）基层党组织、村民（居民）委员会、农村集体经济组织等合作，为农民（居民）生产生活提供综合服务", .permission⟩
theorem rule_c61d383ebe2d_23 (e : Evidence) :
    review check_c61d383ebe2d_23 e = finding check_c61d383ebe2d_23.role true ↔ e.sameCase = true ∧
    e.identity check_c61d383ebe2d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c61d383ebe2d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c61d383ebe2d_23.office check_c61d383ebe2d_23.remit = .yes :=
  seen_iff check_c61d383ebe2d_23 e
example : tests check_c61d383ebe2d_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十四条（节选）　各类科技成果转化中介服务机构可以依托行业协会、科协组织，加强技术转移管理人员、技术经纪人、技术经理人等科技成果转化人才队伍建设，建立完善科技成果转化人才评价体系，畅通职业发展和职称晋升通道，开展技术转化专业培训，提高从业人员的专业素质和能力水平。
机构身份与可选事项记录
-/
def check_42ea0b1b1720_34 : Rule :=
  ⟨"各类科技成果转化中介服务机构", "依托行业协会、科协组织，加强技术转移管理人员、技术经纪人、技术经理人等科技成果转化人才队伍建设，建立完善科技成果转化人才评价体系，畅通职业发展和职称晋升通道，开展技术转化专业培训，提高从业人员的专业素质和能力水平", .permission⟩
theorem rule_42ea0b1b1720_34 (e : Evidence) :
    review check_42ea0b1b1720_34 e = finding check_42ea0b1b1720_34.role true ↔ e.sameCase = true ∧
    e.identity check_42ea0b1b1720_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42ea0b1b1720_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42ea0b1b1720_34.office check_42ea0b1b1720_34.remit = .yes :=
  seen_iff check_42ea0b1b1720_34 e
example : tests check_42ea0b1b1720_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第七条（节选）　省地质矿产主管部门主管本行政区域内矿产资源勘查、开采的监督管理工作。
机构身份与职责记录
-/
def check_82a48a07c49f_7 : Rule :=
  ⟨"省地质矿产主管部门", "本行政区域内矿产资源勘查、开采的监督管理工作", .responsible⟩
theorem rule_82a48a07c49f_7 (e : Evidence) :
    review check_82a48a07c49f_7 e = finding check_82a48a07c49f_7.role true ↔ e.sameCase = true ∧
    e.identity check_82a48a07c49f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_82a48a07c49f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_82a48a07c49f_7.office check_82a48a07c49f_7.remit = .yes :=
  seen_iff check_82a48a07c49f_7 e
example : tests check_82a48a07c49f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第二十二条（节选）　省、市气象主管机构负责组织编制本行政区域的综合气候资源区划以及单项气候资源区划，会同有关部门组织编制专业气候资源区划。
机构身份与职责记录
-/
def check_aa763e748043_22 : Rule :=
  ⟨"省、市气象主管机构", "组织编制本行政区域的综合气候资源区划以及单项气候资源区划，会同有关部门组织编制专业气候资源区划", .responsible⟩
theorem rule_aa763e748043_22 (e : Evidence) :
    review check_aa763e748043_22 e = finding check_aa763e748043_22.role true ↔ e.sameCase = true ∧
    e.identity check_aa763e748043_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa763e748043_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa763e748043_22.office check_aa763e748043_22.remit = .yes :=
  seen_iff check_aa763e748043_22 e
example : tests check_aa763e748043_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第三十一条（节选）　省气象主管机构可以会同有关部门，根据气候特点、气候资源探测资料和气候资源区划成果等，推动农产品气候品质认证工作的开展，发展精品农业，打造特色品牌。
机构身份与可选事项记录
-/
def check_aa763e748043_31 : Rule :=
  ⟨"省气象主管机构", "会同有关部门，根据气候特点、气候资源探测资料和气候资源区划成果等，推动农产品气候品质认证工作的开展，发展精品农业，打造特色品牌", .permission⟩
theorem rule_aa763e748043_31 (e : Evidence) :
    review check_aa763e748043_31 e = finding check_aa763e748043_31.role true ↔ e.sameCase = true ∧
    e.identity check_aa763e748043_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa763e748043_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa763e748043_31.office check_aa763e748043_31.remit = .yes :=
  seen_iff check_aa763e748043_31 e
example : tests check_aa763e748043_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十一条（节选）　乡镇人民政府、街道办事处负责本辖区的社会科学普及工作，指导、支持和帮助村民委员会、居民委员会开展多种形式的社会科学普及活动。
机构身份与职责记录
-/
def check_6dc7fcfb8e83_11 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "本辖区的社会科学普及工作，指导、支持和帮助村民委员会、居民委员会开展多种形式的社会科学普及活动", .responsible⟩
theorem rule_6dc7fcfb8e83_11 (e : Evidence) :
    review check_6dc7fcfb8e83_11 e = finding check_6dc7fcfb8e83_11.role true ↔ e.sameCase = true ∧
    e.identity check_6dc7fcfb8e83_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6dc7fcfb8e83_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6dc7fcfb8e83_11.office check_6dc7fcfb8e83_11.remit = .yes :=
  seen_iff check_6dc7fcfb8e83_11 e
example : tests check_6dc7fcfb8e83_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
