import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十二条（节选）　县级以上人民政府发展改革部门指导和协调本行政区域的招标投标工作。
明示公共机构与工作事项核对
-/
def check_dfdc5c01499e_12 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "指导和协调本行政区域的招标投标工作", .responsible⟩
theorem rule_dfdc5c01499e_12 (e : Evidence) :
    review check_dfdc5c01499e_12 e = finding check_dfdc5c01499e_12.role true ↔ e.sameCase = true ∧
    e.identity check_dfdc5c01499e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dfdc5c01499e_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dfdc5c01499e_12.office check_dfdc5c01499e_12.remit = .yes :=
  seen_iff check_dfdc5c01499e_12 e
example : tests check_dfdc5c01499e_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第二十三条（节选）　县级以上人民政府农业行政部门对集体经济组织的审计工作进行指导和监督。
明示公共机构与工作事项核对
-/
def check_32375b969118_23 : Rule :=
  ⟨"县级以上人民政府农业行政部门", "对集体经济组织的审计工作进行指导和监督", .responsible⟩
theorem rule_32375b969118_23 (e : Evidence) :
    review check_32375b969118_23 e = finding check_32375b969118_23.role true ↔ e.sameCase = true ∧
    e.identity check_32375b969118_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32375b969118_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32375b969118_23.office check_32375b969118_23.remit = .yes :=
  seen_iff check_32375b969118_23 e
example : tests check_32375b969118_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十八条（节选）　国有林场管理机构实行场长负责制和场长任期内经济责任审计、森林资源资产离任审计制。
明示公共机构与工作事项核对
-/
def check_d2f6205bd09d_28 : Rule :=
  ⟨"国有林场管理机构", "实行场长负责制和场长任期内经济责任审计、森林资源资产离任审计制", .responsible⟩
theorem rule_d2f6205bd09d_28 (e : Evidence) :
    review check_d2f6205bd09d_28 e = finding check_d2f6205bd09d_28.role true ↔ e.sameCase = true ∧
    e.identity check_d2f6205bd09d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2f6205bd09d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2f6205bd09d_28.office check_d2f6205bd09d_28.remit = .yes :=
  seen_iff check_d2f6205bd09d_28 e
example : tests check_d2f6205bd09d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十四条（节选）　县级以上人民政府对本行政区域内的耕地占补平衡和耕地总量动态平衡负责，组织完成补充耕地年度计划。
明示公共机构与工作事项核对
-/
def check_02ae5f3ccc9d_24 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的耕地占补平衡和耕地总量动态平衡负责，组织完成补充耕地年度计划", .responsible⟩
theorem rule_02ae5f3ccc9d_24 (e : Evidence) :
    review check_02ae5f3ccc9d_24 e = finding check_02ae5f3ccc9d_24.role true ↔ e.sameCase = true ∧
    e.identity check_02ae5f3ccc9d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02ae5f3ccc9d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02ae5f3ccc9d_24.office check_02ae5f3ccc9d_24.remit = .yes :=
  seen_iff check_02ae5f3ccc9d_24 e
example : tests check_02ae5f3ccc9d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示公共机构与工作事项核对
-/
def check_e614d2d8eabb_24 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求", .responsible⟩
theorem rule_e614d2d8eabb_24 (e : Evidence) :
    review check_e614d2d8eabb_24 e = finding check_e614d2d8eabb_24.role true ↔ e.sameCase = true ∧
    e.identity check_e614d2d8eabb_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e614d2d8eabb_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e614d2d8eabb_24.office check_e614d2d8eabb_24.remit = .yes :=
  seen_iff check_e614d2d8eabb_24 e
example : tests check_e614d2d8eabb_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第五条（节选）　县级以上人民政府制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算。
明示公共机构与工作事项核对
-/
def check_8c87335f528a_5 : Rule :=
  ⟨"县级以上人民政府", "制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算", .responsible⟩
theorem rule_8c87335f528a_5 (e : Evidence) :
    review check_8c87335f528a_5 e = finding check_8c87335f528a_5.role true ↔ e.sameCase = true ∧
    e.identity check_8c87335f528a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c87335f528a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c87335f528a_5.office check_8c87335f528a_5.remit = .yes :=
  seen_iff check_8c87335f528a_5 e
example : tests check_8c87335f528a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第三十四条（节选）　上级国家机关支持和帮助民族自治地方体育设施建设，开展健康、文明的民族传统体育活动，进行体育交流和协作。
明示公共机构与工作事项核对
-/
def check_3c5c2a096c79_34 : Rule :=
  ⟨"上级国家机关", "支持和帮助民族自治地方体育设施建设，开展健康、文明的民族传统体育活动，进行体育交流和协作", .responsible⟩
theorem rule_3c5c2a096c79_34 (e : Evidence) :
    review check_3c5c2a096c79_34 e = finding check_3c5c2a096c79_34.role true ↔ e.sameCase = true ∧
    e.identity check_3c5c2a096c79_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c5c2a096c79_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c5c2a096c79_34.office check_3c5c2a096c79_34.remit = .yes :=
  seen_iff check_3c5c2a096c79_34 e
example : tests check_3c5c2a096c79_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十条（节选）　县级以上人民政府发展改革部门会同同级水行政主管部门，根据国家有关规定和水中长期供求规划、用水定额、本行政区域用水状况、水量预测、节水规划以及上一级人民政府水行政主管部门下达的取水控制总量，制定年度用水计划。
明示公共机构与工作事项核对
-/
def check_76fa98a93921_20 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "会同同级水行政主管部门，根据国家有关规定和水中长期供求规划、用水定额、本行政区域用水状况、水量预测、节水规划以及上一级人民政府水行政主管部门下达的取水控制总量，制定年度用水计划", .responsible⟩
theorem rule_76fa98a93921_20 (e : Evidence) :
    review check_76fa98a93921_20 e = finding check_76fa98a93921_20.role true ↔ e.sameCase = true ∧
    e.identity check_76fa98a93921_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76fa98a93921_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76fa98a93921_20.office check_76fa98a93921_20.remit = .yes :=
  seen_iff check_76fa98a93921_20 e
example : tests check_76fa98a93921_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第二十七条（节选）　县级以上人民政府根据本地农业劳动力资源状况，面向市场需要，制定农业富余劳动力转移就业的工作计划和措施，建设劳务输出基地，培育具有地方特色和竞争优势的劳务品牌，发挥示范和辐射作用。
明示公共机构与工作事项核对
-/
def check_4517c8e3a9c4_27 : Rule :=
  ⟨"县级以上人民政府", "根据本地农业劳动力资源状况，面向市场需要，制定农业富余劳动力转移就业的工作计划和措施，建设劳务输出基地，培育具有地方特色和竞争优势的劳务品牌，发挥示范和辐射作用", .responsible⟩
theorem rule_4517c8e3a9c4_27 (e : Evidence) :
    review check_4517c8e3a9c4_27 e = finding check_4517c8e3a9c4_27.role true ↔ e.sameCase = true ∧
    e.identity check_4517c8e3a9c4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4517c8e3a9c4_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4517c8e3a9c4_27.office check_4517c8e3a9c4_27.remit = .yes :=
  seen_iff check_4517c8e3a9c4_27 e
example : tests check_4517c8e3a9c4_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十九条（节选）　开发区管理委员会行使本级人民政府财政计划单列管理职权，收支预算并入本级人民政府财政。
明示公共机构与工作事项核对
-/
def check_0a3fa4418af9_29 : Rule :=
  ⟨"开发区管理委员会", "行使本级人民政府财政计划单列管理职权，收支预算并入本级人民政府财政", .responsible⟩
theorem rule_0a3fa4418af9_29 (e : Evidence) :
    review check_0a3fa4418af9_29 e = finding check_0a3fa4418af9_29.role true ↔ e.sameCase = true ∧
    e.identity check_0a3fa4418af9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a3fa4418af9_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a3fa4418af9_29.office check_0a3fa4418af9_29.remit = .yes :=
  seen_iff check_0a3fa4418af9_29 e
example : tests check_0a3fa4418af9_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十条（节选）　县级以上人民政府政务服务管理机构指导同级政务服务中心建立政务服务特约监督员制度,邀请人大代表、政协委员、企业和群众代表等担任特约监督员,对政务服务工作进行监督,定期听取有关监督建议。
明示公共机构与工作事项核对
-/
def check_8c04426c8c57_50 : Rule :=
  ⟨"县级以上人民政府政务服务管理机构", "指导同级政务服务中心建立政务服务特约监督员制度,邀请人大代表、政协委员、企业和群众代表等担任特约监督员,对政务服务工作进行监督,定期听取有关监督建议", .responsible⟩
theorem rule_8c04426c8c57_50 (e : Evidence) :
    review check_8c04426c8c57_50 e = finding check_8c04426c8c57_50.role true ↔ e.sameCase = true ∧
    e.identity check_8c04426c8c57_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c04426c8c57_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c04426c8c57_50.office check_8c04426c8c57_50.remit = .yes :=
  seen_iff check_8c04426c8c57_50 e
example : tests check_8c04426c8c57_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十二条（节选）　县级以上人民政府鼓励引导金融机构为林木种苗生产经营提供信贷支持，将林木种苗生产列入政策性贷款贴息补助范围。
明示公共机构与工作事项核对
-/
def check_bf9b91065aed_32 : Rule :=
  ⟨"县级以上人民政府", "鼓励引导金融机构为林木种苗生产经营提供信贷支持，将林木种苗生产列入政策性贷款贴息补助范围", .responsible⟩
theorem rule_bf9b91065aed_32 (e : Evidence) :
    review check_bf9b91065aed_32 e = finding check_bf9b91065aed_32.role true ↔ e.sameCase = true ∧
    e.identity check_bf9b91065aed_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf9b91065aed_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf9b91065aed_32.office check_bf9b91065aed_32.remit = .yes :=
  seen_iff check_bf9b91065aed_32 e
example : tests check_bf9b91065aed_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十三条（节选）　各级人民政府及有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待民营经济组织。
明示公共机构与工作事项核对
-/
def check_8717252db81a_13 : Rule :=
  ⟨"各级人民政府及有关部门", "依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待民营经济组织", .responsible⟩
theorem rule_8717252db81a_13 (e : Evidence) :
    review check_8717252db81a_13 e = finding check_8717252db81a_13.role true ↔ e.sameCase = true ∧
    e.identity check_8717252db81a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8717252db81a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8717252db81a_13.office check_8717252db81a_13.remit = .yes :=
  seen_iff check_8717252db81a_13 e
example : tests check_8717252db81a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十四条（节选）　省人民政府统筹规划、合理调整科学技术研究开发机构的布局，在重点发展领域统筹建设省级及以上科技创新平台，支持争创和建设国家级科技创新平台，建立和完善科学技术研究开发体系。
明示公共机构与工作事项核对
-/
def check_48c96caf5639_24 : Rule :=
  ⟨"省人民政府", "统筹规划、合理调整科学技术研究开发机构的布局，在重点发展领域统筹建设省级及以上科技创新平台，支持争创和建设国家级科技创新平台，建立和完善科学技术研究开发体系", .responsible⟩
theorem rule_48c96caf5639_24 (e : Evidence) :
    review check_48c96caf5639_24 e = finding check_48c96caf5639_24.role true ↔ e.sameCase = true ∧
    e.identity check_48c96caf5639_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48c96caf5639_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48c96caf5639_24.office check_48c96caf5639_24.remit = .yes :=
  seen_iff check_48c96caf5639_24 e
example : tests check_48c96caf5639_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十三条（节选）　县级以上人民政府实行分级负责的政府储备粮制度。
明示公共机构与工作事项核对
-/
def check_4955515a8833_13 : Rule :=
  ⟨"县级以上人民政府", "实行分级负责的政府储备粮制度", .responsible⟩
theorem rule_4955515a8833_13 (e : Evidence) :
    review check_4955515a8833_13 e = finding check_4955515a8833_13.role true ↔ e.sameCase = true ∧
    e.identity check_4955515a8833_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4955515a8833_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4955515a8833_13.office check_4955515a8833_13.remit = .yes :=
  seen_iff check_4955515a8833_13 e
example : tests check_4955515a8833_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第二条（节选）　县级人大常委会街道工作委员会（以下简称街道人大工委）是县级人大常委会依法在街道设立的工作机构，向县级人大常委会负责并报告工作。
明示公共机构与工作事项核对
-/
def check_50b3d0a9dc2a_2 : Rule :=
  ⟨"县级人大常委会街道工作委员会（以下简称街道人大工委）是县级人大常委会", "依法在街道设立的工作机构，向县级人大常委会负责并报告工作", .responsible⟩
theorem rule_50b3d0a9dc2a_2 (e : Evidence) :
    review check_50b3d0a9dc2a_2 e = finding check_50b3d0a9dc2a_2.role true ↔ e.sameCase = true ∧
    e.identity check_50b3d0a9dc2a_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50b3d0a9dc2a_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50b3d0a9dc2a_2.office check_50b3d0a9dc2a_2.remit = .yes :=
  seen_iff check_50b3d0a9dc2a_2 e
example : tests check_50b3d0a9dc2a_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十一条（节选）　赤水河流域县级以上人民政府根据需要，与邻省同级人民政府协同推进生态农业、红色旅游、康养服务等产业发展。
明示公共机构与工作事项核对
-/
def check_346715be7abf_71 : Rule :=
  ⟨"赤水河流域县级以上人民政府", "根据需要，与邻省同级人民政府协同推进生态农业、红色旅游、康养服务等产业发展", .responsible⟩
theorem rule_346715be7abf_71 (e : Evidence) :
    review check_346715be7abf_71 e = finding check_346715be7abf_71.role true ↔ e.sameCase = true ∧
    e.identity check_346715be7abf_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_346715be7abf_71.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_346715be7abf_71.office check_346715be7abf_71.remit = .yes :=
  seen_iff check_346715be7abf_71 e
example : tests check_346715be7abf_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第八条（节选）　县级以上人民政府审计部门依法对预算执行、决算、其他财政收支进行审计监督。
明示公共机构与工作事项核对
-/
def check_143ab9313683_8 : Rule :=
  ⟨"县级以上人民政府审计部门", "依法对预算执行、决算、其他财政收支进行审计监督", .responsible⟩
theorem rule_143ab9313683_8 (e : Evidence) :
    review check_143ab9313683_8 e = finding check_143ab9313683_8.role true ↔ e.sameCase = true ∧
    e.identity check_143ab9313683_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_143ab9313683_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_143ab9313683_8.office check_143ab9313683_8.remit = .yes :=
  seen_iff check_143ab9313683_8 e
example : tests check_143ab9313683_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第九条（节选）　省人民政府卫生健康主管部门会同市场监督管理、农业农村等有关部门，根据国家和本省食品安全风险监测工作需要，制定和实施食品安全风险监测能力建设规划，建立食品安全风险监测体系。
明示公共机构与工作事项核对
-/
def check_fe71c29d6ed8_9 : Rule :=
  ⟨"省人民政府卫生健康主管部门", "会同市场监督管理、农业农村等有关部门，根据国家和本省食品安全风险监测工作需要，制定和实施食品安全风险监测能力建设规划，建立食品安全风险监测体系", .responsible⟩
theorem rule_fe71c29d6ed8_9 (e : Evidence) :
    review check_fe71c29d6ed8_9 e = finding check_fe71c29d6ed8_9.role true ↔ e.sameCase = true ∧
    e.identity check_fe71c29d6ed8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe71c29d6ed8_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe71c29d6ed8_9.office check_fe71c29d6ed8_9.remit = .yes :=
  seen_iff check_fe71c29d6ed8_9 e
example : tests check_fe71c29d6ed8_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第十二条（节选）　省人民政府卫生健康主管部门会同有关部门规定并公布食品从业人员健康检查项目等事项。
明示公共机构与工作事项核对
-/
def check_fe71c29d6ed8_12 : Rule :=
  ⟨"省人民政府卫生健康主管部门", "会同有关部门规定并公布食品从业人员健康检查项目等事项", .responsible⟩
theorem rule_fe71c29d6ed8_12 (e : Evidence) :
    review check_fe71c29d6ed8_12 e = finding check_fe71c29d6ed8_12.role true ↔ e.sameCase = true ∧
    e.identity check_fe71c29d6ed8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe71c29d6ed8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe71c29d6ed8_12.office check_fe71c29d6ed8_12.remit = .yes :=
  seen_iff check_fe71c29d6ed8_12 e
example : tests check_fe71c29d6ed8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第十三条（节选）　省人民政府市场监督管理部门统筹、协调、指导食品抽检合格备份样品合理利用工作，建立食品抽检合格备份样品合理利用工作机制，提升食品抽检合格备份样品再利用效率。
明示公共机构与工作事项核对
-/
def check_fe71c29d6ed8_13 : Rule :=
  ⟨"省人民政府市场监督管理部门", "统筹、协调、指导食品抽检合格备份样品合理利用工作，建立食品抽检合格备份样品合理利用工作机制，提升食品抽检合格备份样品再利用效率", .responsible⟩
theorem rule_fe71c29d6ed8_13 (e : Evidence) :
    review check_fe71c29d6ed8_13 e = finding check_fe71c29d6ed8_13.role true ↔ e.sameCase = true ∧
    e.identity check_fe71c29d6ed8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe71c29d6ed8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe71c29d6ed8_13.office check_fe71c29d6ed8_13.remit = .yes :=
  seen_iff check_fe71c29d6ed8_13 e
example : tests check_fe71c29d6ed8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
