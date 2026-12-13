import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第三十四条（节选）　供电企业负责电动汽车充换电设施从供电设施和受电设施的产权分界点接入公共电网的配套接网工程建设，为电动汽车充换电设施建设提供优质、便捷的配套服务。
机构身份与职责记录
-/
def check_bcdf40d25b74_34 : Rule :=
  ⟨"供电企业", "电动汽车充换电设施从供电设施和受电设施的产权分界点接入公共电网的配套接网工程建设，为电动汽车充换电设施建设提供优质、便捷的配套服务", .responsible⟩
theorem rule_bcdf40d25b74_34 (e : Evidence) :
    review check_bcdf40d25b74_34 e = finding check_bcdf40d25b74_34.role true ↔ e.sameCase = true ∧
    e.identity check_bcdf40d25b74_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bcdf40d25b74_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bcdf40d25b74_34.office check_bcdf40d25b74_34.remit = .yes :=
  seen_iff check_bcdf40d25b74_34 e
example : tests check_bcdf40d25b74_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第五条（节选）　长三角政务服务“一网通办”事项有关责任部门应当及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询。
机构身份与应办事项记录
-/
def check_a03b36f81274_5 : Rule :=
  ⟨"长三角政务服务“一网通办”事项有关责任部门", "及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询", .duty⟩
theorem rule_a03b36f81274_5 (e : Evidence) :
    review check_a03b36f81274_5 e = finding check_a03b36f81274_5.role true ↔ e.sameCase = true ∧
    e.identity check_a03b36f81274_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a03b36f81274_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a03b36f81274_5.office check_a03b36f81274_5.remit = .yes :=
  seen_iff check_a03b36f81274_5 e
example : tests check_a03b36f81274_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第七条（节选）　各级国家机关的负责人应当经常听取人民群众通过信访渠道提出的建议、意见，检查、指导信访工作，及时研究处理反映比较集中的信访事项。
机构身份与应办事项记录
-/
def check_aed97cad5d74_7 : Rule :=
  ⟨"各级国家机关的负责人", "经常听取人民群众通过信访渠道提出的建议、意见，检查、指导信访工作，及时研究处理反映比较集中的信访事项", .duty⟩
theorem rule_aed97cad5d74_7 (e : Evidence) :
    review check_aed97cad5d74_7 e = finding check_aed97cad5d74_7.role true ↔ e.sameCase = true ∧
    e.identity check_aed97cad5d74_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aed97cad5d74_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aed97cad5d74_7.office check_aed97cad5d74_7.remit = .yes :=
  seen_iff check_aed97cad5d74_7 e
example : tests check_aed97cad5d74_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十二条（节选）　乡镇人民政府、街道办事处应当对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反相关法律、法规和国家政策规定，侵害妇女合法权益的内容责令改正。
机构身份与应办事项记录
-/
def check_60170d42a2fb_52 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反相关法律、法规和国家政策规定，侵害妇女合法权益的内容责令改正", .duty⟩
theorem rule_60170d42a2fb_52 (e : Evidence) :
    review check_60170d42a2fb_52 e = finding check_60170d42a2fb_52.role true ↔ e.sameCase = true ∧
    e.identity check_60170d42a2fb_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60170d42a2fb_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60170d42a2fb_52.office check_60170d42a2fb_52.remit = .yes :=
  seen_iff check_60170d42a2fb_52 e
example : tests check_60170d42a2fb_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第五条（节选）　市和区、县文物管理委员会负责协调解决文物保护工作中的重大问题，其日常办事机构设在同级文物行政管理部门。
机构身份与职责记录
-/
def check_016c7267f7f9_5 : Rule :=
  ⟨"市和区、县文物管理委员会", "协调解决文物保护工作中的重大问题，其日常办事机构设在同级文物行政管理部门", .responsible⟩
theorem rule_016c7267f7f9_5 (e : Evidence) :
    review check_016c7267f7f9_5 e = finding check_016c7267f7f9_5.role true ↔ e.sameCase = true ∧
    e.identity check_016c7267f7f9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_016c7267f7f9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_016c7267f7f9_5.office check_016c7267f7f9_5.remit = .yes :=
  seen_iff check_016c7267f7f9_5 e
example : tests check_016c7267f7f9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十九条（节选）　市场监督管理部门可以根据需要会同有关行政管理部门在商场、市场、旅游景区、社区、学校等生活消费集中区域，以及在相关行业组织内建立消费维权联络点（站），指导开展消费法律、法规、规章和消费知识的宣传，接受消费者咨询、投诉，推动经营者诚信经营。
机构身份与可选事项记录
-/
def check_f4f5dee5a30b_49 : Rule :=
  ⟨"市场监督管理部门", "根据需要会同有关行政管理部门在商场、市场、旅游景区、社区、学校等生活消费集中区域，以及在相关行业组织内建立消费维权联络点（站），指导开展消费法律、法规、规章和消费知识的宣传，接受消费者咨询、投诉，推动经营者诚信经营", .permission⟩
theorem rule_f4f5dee5a30b_49 (e : Evidence) :
    review check_f4f5dee5a30b_49 e = finding check_f4f5dee5a30b_49.role true ↔ e.sameCase = true ∧
    e.identity check_f4f5dee5a30b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4f5dee5a30b_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4f5dee5a30b_49.office check_f4f5dee5a30b_49.remit = .yes :=
  seen_iff check_f4f5dee5a30b_49 e
example : tests check_f4f5dee5a30b_49 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责有关社会救助的对象发现、申请受理、调查核实、审核确认、动态管理等工作。
机构身份与职责记录
-/
def check_f63336d1b683_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "有关社会救助的对象发现、申请受理、调查核实、审核确认、动态管理等工作", .responsible⟩
theorem rule_f63336d1b683_6 (e : Evidence) :
    review check_f63336d1b683_6 e = finding check_f63336d1b683_6.role true ↔ e.sameCase = true ∧
    e.identity check_f63336d1b683_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f63336d1b683_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f63336d1b683_6.office check_f63336d1b683_6.remit = .yes :=
  seen_iff check_f63336d1b683_6 e
example : tests check_f63336d1b683_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六条（节选）　学校或者单位不得以曾患精神障碍为由，侵害精神障碍患者康复后享有的合法权益。
机构身份与禁止事项记录
-/
def check_fa1fa3a5574d_6 : Rule :=
  ⟨"学校或者单位", "以曾患精神障碍为由，侵害精神障碍患者康复后享有的合法权益", .prohibition⟩
theorem rule_fa1fa3a5574d_6 (e : Evidence) :
    review check_fa1fa3a5574d_6 e = finding check_fa1fa3a5574d_6.role true ↔ e.sameCase = true ∧
    e.identity check_fa1fa3a5574d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa1fa3a5574d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa1fa3a5574d_6.office check_fa1fa3a5574d_6.remit = .yes :=
  seen_iff check_fa1fa3a5574d_6 e
example : tests check_fa1fa3a5574d_6 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三条（节选）　市、区党委社会工作部门负责统一领导本行政区域行业协会商会党的工作，统筹协调推进行业协会商会深化改革和转型发展。
机构身份与职责记录
-/
def check_3795c534d58a_3 : Rule :=
  ⟨"市、区党委社会工作部门", "统一领导本行政区域行业协会商会党的工作，统筹协调推进行业协会商会深化改革和转型发展", .responsible⟩
theorem rule_3795c534d58a_3 (e : Evidence) :
    review check_3795c534d58a_3 e = finding check_3795c534d58a_3.role true ↔ e.sameCase = true ∧
    e.identity check_3795c534d58a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3795c534d58a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3795c534d58a_3.office check_3795c534d58a_3.remit = .yes :=
  seen_iff check_3795c534d58a_3 e
example : tests check_3795c534d58a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
