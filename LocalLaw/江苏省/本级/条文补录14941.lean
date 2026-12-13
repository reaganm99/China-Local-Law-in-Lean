import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第六条（节选）　热线工作机构不代替承办单位、有关机关履行诉求事项办理职能。
明示公共机构与工作事项核对
-/
def check_aa13687ab1fb_6 : Rule :=
  ⟨"热线工作机构不代替承办单位、有关机关", "履行诉求事项办理职能", .responsible⟩
theorem rule_aa13687ab1fb_6 (e : Evidence) :
    review check_aa13687ab1fb_6 e = finding check_aa13687ab1fb_6.role true ↔ e.sameCase = true ∧
    e.identity check_aa13687ab1fb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa13687ab1fb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa13687ab1fb_6.office check_aa13687ab1fb_6.remit = .yes :=
  seen_iff check_aa13687ab1fb_6 e
example : tests check_aa13687ab1fb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第八条（节选）　人力资源社会保障部门会同有关业务主管部门组建由教育、人力资源开发和有关行业领域专家、学者组成的继续教育专家指导小组，从事继续教育的政策、规划、科目指南、项目实施、课程设置和教育培训等方面的研究、咨询及评估工作。
明示公共机构与工作事项核对
-/
def check_f57fb986f099_8 : Rule :=
  ⟨"人力资源社会保障部门", "会同有关业务主管部门组建由教育、人力资源开发和有关行业领域专家、学者组成的继续教育专家指导小组，从事继续教育的政策、规划、科目指南、项目实施、课程设置和教育培训等方面的研究、咨询及评估工作", .responsible⟩
theorem rule_f57fb986f099_8 (e : Evidence) :
    review check_f57fb986f099_8 e = finding check_f57fb986f099_8.role true ↔ e.sameCase = true ∧
    e.identity check_f57fb986f099_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f57fb986f099_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f57fb986f099_8.office check_f57fb986f099_8.remit = .yes :=
  seen_iff check_f57fb986f099_8 e
example : tests check_f57fb986f099_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第九条（节选）　省人大常委会审议决定重大事项前，根据需要将有关草案印发给全体或者相关的省人大代表征求意见。
明示公共机构与工作事项核对
-/
def check_9923312a773f_9 : Rule :=
  ⟨"省人大常委会", "审议决定重大事项前，根据需要将有关草案印发给全体或者相关的省人大代表征求意见", .responsible⟩
theorem rule_9923312a773f_9 (e : Evidence) :
    review check_9923312a773f_9 e = finding check_9923312a773f_9.role true ↔ e.sameCase = true ∧
    e.identity check_9923312a773f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9923312a773f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9923312a773f_9.office check_9923312a773f_9.remit = .yes :=
  seen_iff check_9923312a773f_9 e
example : tests check_9923312a773f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十一条（节选）　省人大常委会开展调研、视察、评议和执法检查等活动时，根据需要邀请相关的省人大代表参加。
明示公共机构与工作事项核对
-/
def check_9923312a773f_11 : Rule :=
  ⟨"省人大常委会", "开展调研、视察、评议和执法检查等活动时，根据需要邀请相关的省人大代表参加", .responsible⟩
theorem rule_9923312a773f_11 (e : Evidence) :
    review check_9923312a773f_11 e = finding check_9923312a773f_11.role true ↔ e.sameCase = true ∧
    e.identity check_9923312a773f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9923312a773f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9923312a773f_11.office check_9923312a773f_11.remit = .yes :=
  seen_iff check_9923312a773f_11 e
example : tests check_9923312a773f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二条（节选）　省人民代表大会行使职权，坚持党的领导、人民当家作主、依法治国有机统一。
明示公共机构与工作事项核对
-/
def check_294b2a91c307_2 : Rule :=
  ⟨"省人民代表大会", "行使职权，坚持党的领导、人民当家作主、依法治国有机统一", .responsible⟩
theorem rule_294b2a91c307_2 (e : Evidence) :
    review check_294b2a91c307_2 e = finding check_294b2a91c307_2.role true ↔ e.sameCase = true ∧
    e.identity check_294b2a91c307_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_294b2a91c307_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_294b2a91c307_2.office check_294b2a91c307_2.remit = .yes :=
  seen_iff check_294b2a91c307_2 e
example : tests check_294b2a91c307_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三条（节选）　省人民代表大会行使职权，坚持全过程人民民主，实行民主集中制原则。
明示公共机构与工作事项核对
-/
def check_294b2a91c307_3 : Rule :=
  ⟨"省人民代表大会", "行使职权，坚持全过程人民民主，实行民主集中制原则", .responsible⟩
theorem rule_294b2a91c307_3 (e : Evidence) :
    review check_294b2a91c307_3 e = finding check_294b2a91c307_3.role true ↔ e.sameCase = true ∧
    e.identity check_294b2a91c307_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_294b2a91c307_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_294b2a91c307_3.office check_294b2a91c307_3.remit = .yes :=
  seen_iff check_294b2a91c307_3 e
example : tests check_294b2a91c307_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第四条（节选）　县级以上地方人民政府及其人力资源社会保障等部门依法对企业民主管理进行指导、检查和监督。
明示公共机构与工作事项核对
-/
def check_ae37a3ab3520_4 : Rule :=
  ⟨"县级以上地方人民政府及其人力资源社会保障等部门", "依法对企业民主管理进行指导、检查和监督", .responsible⟩
theorem rule_ae37a3ab3520_4 (e : Evidence) :
    review check_ae37a3ab3520_4 e = finding check_ae37a3ab3520_4.role true ↔ e.sameCase = true ∧
    e.identity check_ae37a3ab3520_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae37a3ab3520_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae37a3ab3520_4.office check_ae37a3ab3520_4.remit = .yes :=
  seen_iff check_ae37a3ab3520_4 e
example : tests check_ae37a3ab3520_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十六条（节选）　执委会会同上海市、浙江省、江苏省有关部门制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群。
明示公共机构与工作事项核对
-/
def check_49cd1e9671ef_36 : Rule :=
  ⟨"执委会会同上海市、浙江省、江苏省有关部门", "制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群", .responsible⟩
theorem rule_49cd1e9671ef_36 (e : Evidence) :
    review check_49cd1e9671ef_36 e = finding check_49cd1e9671ef_36.role true ↔ e.sameCase = true ∧
    e.identity check_49cd1e9671ef_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49cd1e9671ef_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49cd1e9671ef_36.office check_49cd1e9671ef_36.remit = .yes :=
  seen_iff check_49cd1e9671ef_36 e
example : tests check_49cd1e9671ef_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第七条（节选）　县级以上地方人民政府劳动行政部门会同工会和用人单位代表组织组成协调劳动关系委员会，协调处理劳动关系的重大问题。
明示公共机构与工作事项核对
-/
def check_8878110c6bcf_7 : Rule :=
  ⟨"县级以上地方人民政府劳动行政部门", "会同工会和用人单位代表组织组成协调劳动关系委员会，协调处理劳动关系的重大问题", .responsible⟩
theorem rule_8878110c6bcf_7 (e : Evidence) :
    review check_8878110c6bcf_7 e = finding check_8878110c6bcf_7.role true ↔ e.sameCase = true ∧
    e.identity check_8878110c6bcf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8878110c6bcf_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8878110c6bcf_7.office check_8878110c6bcf_7.remit = .yes :=
  seen_iff check_8878110c6bcf_7 e
example : tests check_8878110c6bcf_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十九条（节选）　省医疗保障行政部门按照全国统一的技术标准和规范，建立全省统一、高效、兼容、便捷、安全的医疗保障信息系统。
明示公共机构与工作事项核对
-/
def check_270edf5e71bd_59 : Rule :=
  ⟨"省医疗保障行政部门", "按照全国统一的技术标准和规范，建立全省统一、高效、兼容、便捷、安全的医疗保障信息系统", .responsible⟩
theorem rule_270edf5e71bd_59 (e : Evidence) :
    review check_270edf5e71bd_59 e = finding check_270edf5e71bd_59.role true ↔ e.sameCase = true ∧
    e.identity check_270edf5e71bd_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270edf5e71bd_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270edf5e71bd_59.office check_270edf5e71bd_59.remit = .yes :=
  seen_iff check_270edf5e71bd_59 e
example : tests check_270edf5e71bd_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十八条（节选）　卫生健康行政部门对医疗事故争议进行行政处理的程序，依照有关法律、行政法规的规定执行。
明示公共机构与工作事项核对
-/
def check_140d761491b5_38 : Rule :=
  ⟨"卫生健康行政部门", "对医疗事故争议进行行政处理的程序，依照有关法律、行政法规的规定执行", .responsible⟩
theorem rule_140d761491b5_38 (e : Evidence) :
    review check_140d761491b5_38 e = finding check_140d761491b5_38.role true ↔ e.sameCase = true ∧
    e.identity check_140d761491b5_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_140d761491b5_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_140d761491b5_38.office check_140d761491b5_38.remit = .yes :=
  seen_iff check_140d761491b5_38 e
example : tests check_140d761491b5_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五十七条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡级的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_85a0262c198f_57 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡级的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_85a0262c198f_57 (e : Evidence) :
    review check_85a0262c198f_57 e = finding check_85a0262c198f_57.role true ↔ e.sameCase = true ∧
    e.identity check_85a0262c198f_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85a0262c198f_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85a0262c198f_57.office check_85a0262c198f_57.remit = .yes :=
  seen_iff check_85a0262c198f_57 e
example : tests check_85a0262c198f_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四条（节选）　县级以上地方人民政府负责见义勇为人员奖励和保护工作，将见义勇为人员奖励和保护工作作为社会主义精神文明建设的重要内容，并纳入社会治安综合治理考核。
明示公共机构与工作事项核对
-/
def check_2e4bcff4c1f2_4 : Rule :=
  ⟨"县级以上地方人民政府", "负责见义勇为人员奖励和保护工作，将见义勇为人员奖励和保护工作作为社会主义精神文明建设的重要内容，并纳入社会治安综合治理考核", .responsible⟩
theorem rule_2e4bcff4c1f2_4 (e : Evidence) :
    review check_2e4bcff4c1f2_4 e = finding check_2e4bcff4c1f2_4.role true ↔ e.sameCase = true ∧
    e.identity check_2e4bcff4c1f2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e4bcff4c1f2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e4bcff4c1f2_4.office check_2e4bcff4c1f2_4.remit = .yes :=
  seen_iff check_2e4bcff4c1f2_4 e
example : tests check_2e4bcff4c1f2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十八条（节选）　县人民代表大会常务委员会根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定在街道设立的工作委员会，依照本条例履行职责、开展工作。
明示公共机构与工作事项核对
-/
def check_123c48696ff8_18 : Rule :=
  ⟨"县人民代表大会常务委员会", "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定在街道设立的工作委员会，依照本条例履行职责、开展工作", .responsible⟩
theorem rule_123c48696ff8_18 (e : Evidence) :
    review check_123c48696ff8_18 e = finding check_123c48696ff8_18.role true ↔ e.sameCase = true ∧
    e.identity check_123c48696ff8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_123c48696ff8_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_123c48696ff8_18.office check_123c48696ff8_18.remit = .yes :=
  seen_iff check_123c48696ff8_18 e
example : tests check_123c48696ff8_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十条（节选）　无线电管理部门会同有关部门拓展无线电频谱资源应用场景，促进传统产业优化提升，持续推动人工智能、第六代移动通信、车联网和智能网联汽车、航空航天和低空经济等产业发展，服务构建现代化产业体系。
明示公共机构与工作事项核对
-/
def check_e2af60b177f9_30 : Rule :=
  ⟨"无线电管理部门", "会同有关部门拓展无线电频谱资源应用场景，促进传统产业优化提升，持续推动人工智能、第六代移动通信、车联网和智能网联汽车、航空航天和低空经济等产业发展，服务构建现代化产业体系", .responsible⟩
theorem rule_e2af60b177f9_30 (e : Evidence) :
    review check_e2af60b177f9_30 e = finding check_e2af60b177f9_30.role true ↔ e.sameCase = true ∧
    e.identity check_e2af60b177f9_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2af60b177f9_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2af60b177f9_30.office check_e2af60b177f9_30.remit = .yes :=
  seen_iff check_e2af60b177f9_30 e
example : tests check_e2af60b177f9_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第四十五条（节选）　地方各级人民代表大会和县级以上地方人民代表大会常务委员会依法监督村民委员会选举工作，保障村民依法行使自治权利。
明示公共机构与工作事项核对
-/
def check_64d5cea611c1_45 : Rule :=
  ⟨"地方各级人民代表大会和县级以上地方人民代表大会常务委员会", "依法监督村民委员会选举工作，保障村民依法行使自治权利", .responsible⟩
theorem rule_64d5cea611c1_45 (e : Evidence) :
    review check_64d5cea611c1_45 e = finding check_64d5cea611c1_45.role true ↔ e.sameCase = true ∧
    e.identity check_64d5cea611c1_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64d5cea611c1_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64d5cea611c1_45.office check_64d5cea611c1_45.remit = .yes :=
  seen_iff check_64d5cea611c1_45 e
example : tests check_64d5cea611c1_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第九条（节选）　县级以上地方人民政府及其部门根据气象灾害的具体情况，启动或者终止气象灾害应急预案，并及时向社会公布。
明示公共机构与工作事项核对
-/
def check_4eaed6f18972_9 : Rule :=
  ⟨"县级以上地方人民政府及其部门", "根据气象灾害的具体情况，启动或者终止气象灾害应急预案，并及时向社会公布", .responsible⟩
theorem rule_4eaed6f18972_9 (e : Evidence) :
    review check_4eaed6f18972_9 e = finding check_4eaed6f18972_9.role true ↔ e.sameCase = true ∧
    e.identity check_4eaed6f18972_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4eaed6f18972_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4eaed6f18972_9.office check_4eaed6f18972_9.remit = .yes :=
  seen_iff check_4eaed6f18972_9 e
example : tests check_4eaed6f18972_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第九条（节选）　地方各级人民政府对水利工程每年应组织检查，对损坏的工程设施进行维修、养护、加固或更新。
明示公共机构与工作事项核对
-/
def check_09d692cefa33_9 : Rule :=
  ⟨"地方各级人民政府", "对水利工程每年应组织检查，对损坏的工程设施进行维修、养护、加固或更新", .responsible⟩
theorem rule_09d692cefa33_9 (e : Evidence) :
    review check_09d692cefa33_9 e = finding check_09d692cefa33_9.role true ↔ e.sameCase = true ∧
    e.identity check_09d692cefa33_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_09d692cefa33_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_09d692cefa33_9.office check_09d692cefa33_9.remit = .yes :=
  seen_iff check_09d692cefa33_9 e
example : tests check_09d692cefa33_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十五条（节选）　机关、团体、企业、事业等单位以及村民委员会、居民委员会根据需要，建立志愿消防队或者微型消防站等多种形式的消防组织，加强培训演练，开展群众性自防自救工作。
明示公共机构与工作事项核对
-/
def check_01a9c73ee46d_25 : Rule :=
  ⟨"机关、团体、企业、事业等单位以及村民委员会、居民委员会", "根据需要，建立志愿消防队或者微型消防站等多种形式的消防组织，加强培训演练，开展群众性自防自救工作", .responsible⟩
theorem rule_01a9c73ee46d_25 (e : Evidence) :
    review check_01a9c73ee46d_25 e = finding check_01a9c73ee46d_25.role true ↔ e.sameCase = true ∧
    e.identity check_01a9c73ee46d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01a9c73ee46d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01a9c73ee46d_25.office check_01a9c73ee46d_25.remit = .yes :=
  seen_iff check_01a9c73ee46d_25 e
example : tests check_01a9c73ee46d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六条（节选）　县级以上地方人民代表大会及其常务委员会依法对本级人民政府社会保险基金预决算、收支、管理、投资运营以及监督检查情况实施监督。
明示公共机构与工作事项核对
-/
def check_c4ffbea6240c_6 : Rule :=
  ⟨"县级以上地方人民代表大会及其常务委员会", "依法对本级人民政府社会保险基金预决算、收支、管理、投资运营以及监督检查情况实施监督", .responsible⟩
theorem rule_c4ffbea6240c_6 (e : Evidence) :
    review check_c4ffbea6240c_6 e = finding check_c4ffbea6240c_6.role true ↔ e.sameCase = true ∧
    e.identity check_c4ffbea6240c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4ffbea6240c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4ffbea6240c_6.office check_c4ffbea6240c_6.remit = .yes :=
  seen_iff check_c4ffbea6240c_6 e
example : tests check_c4ffbea6240c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十四条（节选）　省人民政府农业、林业主管部门分别设立农作物品种和林木品种审定委员会，承担本省主要农作物品种和主要林木品种的审定工作。
明示公共机构与工作事项核对
-/
def check_29db3561825c_14 : Rule :=
  ⟨"省人民政府农业、林业主管部门", "分别设立农作物品种和林木品种审定委员会，承担本省主要农作物品种和主要林木品种的审定工作", .responsible⟩
theorem rule_29db3561825c_14 (e : Evidence) :
    review check_29db3561825c_14 e = finding check_29db3561825c_14.role true ↔ e.sameCase = true ∧
    e.identity check_29db3561825c_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29db3561825c_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29db3561825c_14.office check_29db3561825c_14.remit = .yes :=
  seen_iff check_29db3561825c_14 e
example : tests check_29db3561825c_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十八条（节选）　省人民政府农业主管部门建立本省审定品种的提交国家农作物品种标准样品库的标准样品备份库。
明示公共机构与工作事项核对
-/
def check_29db3561825c_38 : Rule :=
  ⟨"省人民政府农业主管部门", "建立本省审定品种的提交国家农作物品种标准样品库的标准样品备份库", .responsible⟩
theorem rule_29db3561825c_38 (e : Evidence) :
    review check_29db3561825c_38 e = finding check_29db3561825c_38.role true ↔ e.sameCase = true ∧
    e.identity check_29db3561825c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29db3561825c_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29db3561825c_38.office check_29db3561825c_38.remit = .yes :=
  seen_iff check_29db3561825c_38 e
example : tests check_29db3561825c_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十条（节选）　省人民政府统筹规划、合理调整科学技术研究开发机构的布局，建立和完善科学技术研究开发体系。
明示公共机构与工作事项核对
-/
def check_1ee820d50066_30 : Rule :=
  ⟨"省人民政府", "统筹规划、合理调整科学技术研究开发机构的布局，建立和完善科学技术研究开发体系", .responsible⟩
theorem rule_1ee820d50066_30 (e : Evidence) :
    review check_1ee820d50066_30 e = finding check_1ee820d50066_30.role true ↔ e.sameCase = true ∧
    e.identity check_1ee820d50066_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ee820d50066_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ee820d50066_30.office check_1ee820d50066_30.remit = .yes :=
  seen_iff check_1ee820d50066_30 e
example : tests check_1ee820d50066_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第五十二条（节选）　市场监管等部门按照各自职责分工，依法对粮食加工、销售等经营活动中扰乱市场秩序和违法违规交易等行为进行查处，对粮食加工、销售以及成品粮储存中涉及的食品安全进行监督检查。
明示公共机构与工作事项核对
-/
def check_41ab8e815aa6_52 : Rule :=
  ⟨"市场监管等部门", "按照各自职责分工，依法对粮食加工、销售等经营活动中扰乱市场秩序和违法违规交易等行为进行查处，对粮食加工、销售以及成品粮储存中涉及的食品安全进行监督检查", .responsible⟩
theorem rule_41ab8e815aa6_52 (e : Evidence) :
    review check_41ab8e815aa6_52 e = finding check_41ab8e815aa6_52.role true ↔ e.sameCase = true ∧
    e.identity check_41ab8e815aa6_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ab8e815aa6_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ab8e815aa6_52.office check_41ab8e815aa6_52.remit = .yes :=
  seen_iff check_41ab8e815aa6_52 e
example : tests check_41ab8e815aa6_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十三条（节选）　省工业和信息化、市场监管等部门统筹推进本省软件产业标准体系建设，建立和完善软件产业基础通用标准、关键技术标准、融合应用标准、安全评估标准和成本度量标准等，指导和支持有关单位采用先进的软件产业相关标准。
明示公共机构与工作事项核对
-/
def check_07f71b14e6f5_13 : Rule :=
  ⟨"省工业和信息化、市场监管等部门", "统筹推进本省软件产业标准体系建设，建立和完善软件产业基础通用标准、关键技术标准、融合应用标准、安全评估标准和成本度量标准等，指导和支持有关单位采用先进的软件产业相关标准", .responsible⟩
theorem rule_07f71b14e6f5_13 (e : Evidence) :
    review check_07f71b14e6f5_13 e = finding check_07f71b14e6f5_13.role true ↔ e.sameCase = true ∧
    e.identity check_07f71b14e6f5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07f71b14e6f5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07f71b14e6f5_13.office check_07f71b14e6f5_13.remit = .yes :=
  seen_iff check_07f71b14e6f5_13 e
example : tests check_07f71b14e6f5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
