import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十八条（节选）　县级以上人民政府应当根据防震减灾工作意见和当地地震活动趋势，组织有关部门加强防震减灾工作。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_18 : Rule :=
  ⟨"县级以上人民政府", "根据防震减灾工作意见和当地地震活动趋势，组织有关部门加强防震减灾工作", .duty⟩
theorem rule_1bc0869c33b6_18 (e : Evidence) :
    review check_1bc0869c33b6_18 e = finding check_1bc0869c33b6_18.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_18.office check_1bc0869c33b6_18.remit = .yes :=
  seen_iff check_1bc0869c33b6_18 e
example : tests check_1bc0869c33b6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十二条（节选）　县级以上人民政府地震工作主管部门负责建设工程抗震设防要求的监督管理工作。
机构身份与职责记录
-/
def check_1bc0869c33b6_22 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "建设工程抗震设防要求的监督管理工作", .responsible⟩
theorem rule_1bc0869c33b6_22 (e : Evidence) :
    review check_1bc0869c33b6_22 e = finding check_1bc0869c33b6_22.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_22.office check_1bc0869c33b6_22.remit = .yes :=
  seen_iff check_1bc0869c33b6_22 e
example : tests check_1bc0869c33b6_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十五条（节选）　县级以上人民政府应当组织开展地震活动断层探测和地震小区划工作。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_25 : Rule :=
  ⟨"县级以上人民政府", "组织开展地震活动断层探测和地震小区划工作", .duty⟩
theorem rule_1bc0869c33b6_25 (e : Evidence) :
    review check_1bc0869c33b6_25 e = finding check_1bc0869c33b6_25.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_25.office check_1bc0869c33b6_25.remit = .yes :=
  seen_iff check_1bc0869c33b6_25 e
example : tests check_1bc0869c33b6_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十一条（节选）　县级以上人民政府应当加强对农村居民住宅和乡村公共设施抗震设防的管理和服务，加强对农村建筑工匠的技术培训，引导和扶持农村居民建设具有抗震性能的房屋。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_31 : Rule :=
  ⟨"县级以上人民政府", "加强对农村居民住宅和乡村公共设施抗震设防的管理和服务，加强对农村建筑工匠的技术培训，引导和扶持农村居民建设具有抗震性能的房屋", .duty⟩
theorem rule_1bc0869c33b6_31 (e : Evidence) :
    review check_1bc0869c33b6_31 e = finding check_1bc0869c33b6_31.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_31.office check_1bc0869c33b6_31.remit = .yes :=
  seen_iff check_1bc0869c33b6_31 e
example : tests check_1bc0869c33b6_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十四条（节选）　县级以上人民政府有关部门应当协调配合，采取有效措施，加强交通、通信、电力、卫生等抗震救灾保障能力建设，保障抗震救灾活动的开展。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_44 : Rule :=
  ⟨"县级以上人民政府有关部门", "协调配合，采取有效措施，加强交通、通信、电力、卫生等抗震救灾保障能力建设，保障抗震救灾活动的开展", .duty⟩
theorem rule_1bc0869c33b6_44 (e : Evidence) :
    review check_1bc0869c33b6_44 e = finding check_1bc0869c33b6_44.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_44.office check_1bc0869c33b6_44.remit = .yes :=
  seen_iff check_1bc0869c33b6_44 e
example : tests check_1bc0869c33b6_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十五条（节选）　地震灾区各级人民政府应当组织有关部门，根据地震灾区实际情况，在确保安全的前提下，采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合等方式，做好受灾群众的过渡性安置工作。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_45 : Rule :=
  ⟨"地震灾区各级人民政府", "组织有关部门，根据地震灾区实际情况，在确保安全的前提下，采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合等方式，做好受灾群众的过渡性安置工作", .duty⟩
theorem rule_1bc0869c33b6_45 (e : Evidence) :
    review check_1bc0869c33b6_45 e = finding check_1bc0869c33b6_45.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_45.office check_1bc0869c33b6_45.remit = .yes :=
  seen_iff check_1bc0869c33b6_45 e
example : tests check_1bc0869c33b6_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第五条（节选）　县级以上人民政府应当加强对本行政区域内非物质文化遗产保护、保存工作的领导，将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，建立健全非物质文化遗产工作协调机制，并将保护、保存工作所需经费列入本级预算，建立健全与经济社会发展相适应的经费保障机制，逐步加大投入。
机构身份与应办事项记录
-/
def check_f7666d3403b1_5 : Rule :=
  ⟨"县级以上人民政府", "加强对本行政区域内非物质文化遗产保护、保存工作的领导，将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，建立健全非物质文化遗产工作协调机制，并将保护、保存工作所需经费列入本级预算，建立健全与经济社会发展相适应的经费保障机制，逐步加大投入", .duty⟩
theorem rule_f7666d3403b1_5 (e : Evidence) :
    review check_f7666d3403b1_5 e = finding check_f7666d3403b1_5.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_5.office check_f7666d3403b1_5.remit = .yes :=
  seen_iff check_f7666d3403b1_5 e
example : tests check_f7666d3403b1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第八条（节选）　县级以上人民政府应当加强对非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识。
机构身份与应办事项记录
-/
def check_f7666d3403b1_8 : Rule :=
  ⟨"县级以上人民政府", "加强对非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识", .duty⟩
theorem rule_f7666d3403b1_8 (e : Evidence) :
    review check_f7666d3403b1_8 e = finding check_f7666d3403b1_8.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_8.office check_f7666d3403b1_8.remit = .yes :=
  seen_iff check_f7666d3403b1_8 e
example : tests check_f7666d3403b1_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十条（节选）　县级以上人民政府文化主管部门负责对本行政区域内的非物质文化遗产进行调查，掌握本行政区域内非物质文化遗产数量、现状、传承、传播等情况。
机构身份与职责记录
-/
def check_f7666d3403b1_10 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "对本行政区域内的非物质文化遗产进行调查，掌握本行政区域内非物质文化遗产数量、现状、传承、传播等情况", .responsible⟩
theorem rule_f7666d3403b1_10 (e : Evidence) :
    review check_f7666d3403b1_10 e = finding check_f7666d3403b1_10.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_10.office check_f7666d3403b1_10.remit = .yes :=
  seen_iff check_f7666d3403b1_10 e
example : tests check_f7666d3403b1_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十五条（节选）　县级以上人民政府应当建立本级非物质文化遗产代表性项目名录，将本行政区域内体现民族优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产项目列入本级非物质文化遗产代表性项目名录，予以保护。
机构身份与应办事项记录
-/
def check_f7666d3403b1_15 : Rule :=
  ⟨"县级以上人民政府", "建立本级非物质文化遗产代表性项目名录，将本行政区域内体现民族优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产项目列入本级非物质文化遗产代表性项目名录，予以保护", .duty⟩
theorem rule_f7666d3403b1_15 (e : Evidence) :
    review check_f7666d3403b1_15 e = finding check_f7666d3403b1_15.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_15.office check_f7666d3403b1_15.remit = .yes :=
  seen_iff check_f7666d3403b1_15 e
example : tests check_f7666d3403b1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十七条（节选）　设区的市、县（市、区）人民政府可以从本级非物质文化遗产代表性项目名录中，向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
机构身份与可选事项记录
-/
def check_f7666d3403b1_17 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "从本级非物质文化遗产代表性项目名录中，向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目", .permission⟩
theorem rule_f7666d3403b1_17 (e : Evidence) :
    review check_f7666d3403b1_17 e = finding check_f7666d3403b1_17.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_17.office check_f7666d3403b1_17.remit = .yes :=
  seen_iff check_f7666d3403b1_17 e
example : tests check_f7666d3403b1_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十条（节选）　县级以上人民政府文化主管部门应当将经过专家评审委员会审议通过的拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。
机构身份与应办事项记录
-/
def check_f7666d3403b1_20 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "将经过专家评审委员会审议通过的拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见", .duty⟩
theorem rule_f7666d3403b1_20 (e : Evidence) :
    review check_f7666d3403b1_20 e = finding check_f7666d3403b1_20.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_20.office check_f7666d3403b1_20.remit = .yes :=
  seen_iff check_f7666d3403b1_20 e
example : tests check_f7666d3403b1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十六条（节选）　县级以上人民政府文化主管部门可以按照国家和本自治区有关规定，从愿意承担非物质文化遗产代表性项目保护义务，具备开展保护工作所需人员、设施、场地等条件的企业事业单位、社会组织中，认定该代表性项目的保护单位。
机构身份与可选事项记录
-/
def check_f7666d3403b1_26 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "按照国家和本自治区有关规定，从愿意承担非物质文化遗产代表性项目保护义务，具备开展保护工作所需人员、设施、场地等条件的企业事业单位、社会组织中，认定该代表性项目的保护单位", .permission⟩
theorem rule_f7666d3403b1_26 (e : Evidence) :
    review check_f7666d3403b1_26 e = finding check_f7666d3403b1_26.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_26.office check_f7666d3403b1_26.remit = .yes :=
  seen_iff check_f7666d3403b1_26 e
example : tests check_f7666d3403b1_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十六条（节选）　县级以上人民政府可以在非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整、具有一定规模和自然生态环境良好的特定区域设立文化生态保护区，实行非物质文化遗产区域性整体保护。
机构身份与可选事项记录
-/
def check_f7666d3403b1_36 : Rule :=
  ⟨"县级以上人民政府", "在非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整、具有一定规模和自然生态环境良好的特定区域设立文化生态保护区，实行非物质文化遗产区域性整体保护", .permission⟩
theorem rule_f7666d3403b1_36 (e : Evidence) :
    review check_f7666d3403b1_36 e = finding check_f7666d3403b1_36.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_36.office check_f7666d3403b1_36.remit = .yes :=
  seen_iff check_f7666d3403b1_36 e
example : tests check_f7666d3403b1_36 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十九条（节选）　文化生态保护区所在地县级以上人民政府应当将文化生态保护区建设纳入本地区公共文化服务体系建设，统筹安排资金用于文化生态保护区的非物质文化遗产保护。
机构身份与应办事项记录
-/
def check_f7666d3403b1_39 : Rule :=
  ⟨"文化生态保护区所在地县级以上人民政府", "将文化生态保护区建设纳入本地区公共文化服务体系建设，统筹安排资金用于文化生态保护区的非物质文化遗产保护", .duty⟩
theorem rule_f7666d3403b1_39 (e : Evidence) :
    review check_f7666d3403b1_39 e = finding check_f7666d3403b1_39.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_39.office check_f7666d3403b1_39.remit = .yes :=
  seen_iff check_f7666d3403b1_39 e
example : tests check_f7666d3403b1_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十六条（节选）　县级以上人民政府应当加强非物质文化遗产展示、传承、交流场所和传承基地建设，根据需要建立非物质文化遗产传习馆（传习所）、专题博物馆或者陈列馆，用于非物质文化遗产项目的宣传、展示、传承和保存。
机构身份与应办事项记录
-/
def check_f7666d3403b1_46 : Rule :=
  ⟨"县级以上人民政府", "加强非物质文化遗产展示、传承、交流场所和传承基地建设，根据需要建立非物质文化遗产传习馆（传习所）、专题博物馆或者陈列馆，用于非物质文化遗产项目的宣传、展示、传承和保存", .duty⟩
theorem rule_f7666d3403b1_46 (e : Evidence) :
    review check_f7666d3403b1_46 e = finding check_f7666d3403b1_46.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_46.office check_f7666d3403b1_46.remit = .yes :=
  seen_iff check_f7666d3403b1_46 e
example : tests check_f7666d3403b1_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十七条（节选）　县级以上人民政府及相关部门应当鼓励和支持公民、法人和其他组织参与非物质文化遗产保护工作，对做出显著贡献的组织和个人按照国家、自治区有关规定予以表彰、奖励。
机构身份与应办事项记录
-/
def check_f7666d3403b1_47 : Rule :=
  ⟨"县级以上人民政府及相关部门", "鼓励和支持公民、法人和其他组织参与非物质文化遗产保护工作，对做出显著贡献的组织和个人按照国家、自治区有关规定予以表彰、奖励", .duty⟩
theorem rule_f7666d3403b1_47 (e : Evidence) :
    review check_f7666d3403b1_47 e = finding check_f7666d3403b1_47.role true ↔ e.sameCase = true ∧
    e.identity check_f7666d3403b1_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7666d3403b1_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7666d3403b1_47.office check_f7666d3403b1_47.remit = .yes :=
  seen_iff check_f7666d3403b1_47 e
example : tests check_f7666d3403b1_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会与人民代表大会其他专门委员会、常务委员会有关工作机构应当建立健全协同工作机制，共同开展预算审查监督工作。
机构身份与应办事项记录
-/
def check_716111822760_4 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会与人民代表大会其他专门委员会、常务委员会有关工作机构", "建立健全协同工作机制，共同开展预算审查监督工作", .duty⟩
theorem rule_716111822760_4 (e : Evidence) :
    review check_716111822760_4 e = finding check_716111822760_4.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_4.office check_716111822760_4.remit = .yes :=
  seen_iff check_716111822760_4 e
example : tests check_716111822760_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第六条（节选）　县级以上人民代表大会及其常务委员会可以采取听取和审议政府专项工作报告、执法检查、视察、专题调研、专题审议、规范性文件备案审查、询问、质询、特定问题调查等方式开展预算审查监督工作。
机构身份与可选事项记录
-/
def check_716111822760_6 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "采取听取和审议政府专项工作报告、执法检查、视察、专题调研、专题审议、规范性文件备案审查、询问、质询、特定问题调查等方式开展预算审查监督工作", .permission⟩
theorem rule_716111822760_6 (e : Evidence) :
    review check_716111822760_6 e = finding check_716111822760_6.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_6.office check_716111822760_6.remit = .yes :=
  seen_iff check_716111822760_6 e
example : tests check_716111822760_6 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第八条（节选）　县级以上人民代表大会及其常务委员会应当组织人大代表参与预算审查监督工作，发挥人大代表在预算审查监督中的主体作用。
机构身份与应办事项记录
-/
def check_716111822760_8 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "组织人大代表参与预算审查监督工作，发挥人大代表在预算审查监督中的主体作用", .duty⟩
theorem rule_716111822760_8 (e : Evidence) :
    review check_716111822760_8 e = finding check_716111822760_8.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_8.office check_716111822760_8.remit = .yes :=
  seen_iff check_716111822760_8 e
example : tests check_716111822760_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第九条（节选）　县级以上人民代表大会及其常务委员会应当建立健全预算审查前听取人大代表和社会各界意见建议的工作机制。
机构身份与应办事项记录
-/
def check_716111822760_9 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "建立健全预算审查前听取人大代表和社会各界意见建议的工作机制", .duty⟩
theorem rule_716111822760_9 (e : Evidence) :
    review check_716111822760_9 e = finding check_716111822760_9.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_9.office check_716111822760_9.remit = .yes :=
  seen_iff check_716111822760_9 e
example : tests check_716111822760_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十条（节选）　县级以上人民代表大会及其常务委员会应当建立健全预算绩效管理监督机制，加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督。
机构身份与应办事项记录
-/
def check_716111822760_10 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "建立健全预算绩效管理监督机制，加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督", .duty⟩
theorem rule_716111822760_10 (e : Evidence) :
    review check_716111822760_10 e = finding check_716111822760_10.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_10.office check_716111822760_10.remit = .yes :=
  seen_iff check_716111822760_10 e
example : tests check_716111822760_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十一条（节选）　县级以上人民代表大会及其常务委员会应当围绕政府债务限额分配、新增债务规模合理性、债券发行和使用等情况，加强审查监督工作。
机构身份与应办事项记录
-/
def check_716111822760_11 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "围绕政府债务限额分配、新增债务规模合理性、债券发行和使用等情况，加强审查监督工作", .duty⟩
theorem rule_716111822760_11 (e : Evidence) :
    review check_716111822760_11 e = finding check_716111822760_11.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_11.office check_716111822760_11.remit = .yes :=
  seen_iff check_716111822760_11 e
example : tests check_716111822760_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十二条（节选）　县级以上人民代表大会常务委员会应当建立健全预算联网监督系统，推进预算联网监督工作，实现预算审查监督网络化和智能化。
机构身份与应办事项记录
-/
def check_716111822760_12 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "建立健全预算联网监督系统，推进预算联网监督工作，实现预算审查监督网络化和智能化", .duty⟩
theorem rule_716111822760_12 (e : Evidence) :
    review check_716111822760_12 e = finding check_716111822760_12.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_12.office check_716111822760_12.remit = .yes :=
  seen_iff check_716111822760_12 e
example : tests check_716111822760_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十四条（节选）　县级以上人民代表大会及其常务委员会应当建立健全预算审查监督制度，加强预算审查监督机构、队伍建设，提升依法履行预算审查监督职责的能力和水平。
机构身份与应办事项记录
-/
def check_716111822760_14 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "建立健全预算审查监督制度，加强预算审查监督机构、队伍建设，提升依法履行预算审查监督职责的能力和水平", .duty⟩
theorem rule_716111822760_14 (e : Evidence) :
    review check_716111822760_14 e = finding check_716111822760_14.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_14.office check_716111822760_14.remit = .yes :=
  seen_iff check_716111822760_14 e
example : tests check_716111822760_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十六条（节选）　县级以上人民政府财政部门应当在本级人民代表大会举行会议的三十日前，将预算草案初步方案提交本级人民代表大会财政经济委员会进行初步审查。
机构身份与应办事项记录
-/
def check_716111822760_16 : Rule :=
  ⟨"县级以上人民政府财政部门", "在本级人民代表大会举行会议的三十日前，将预算草案初步方案提交本级人民代表大会财政经济委员会进行初步审查", .duty⟩
theorem rule_716111822760_16 (e : Evidence) :
    review check_716111822760_16 e = finding check_716111822760_16.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_16.office check_716111822760_16.remit = .yes :=
  seen_iff check_716111822760_16 e
example : tests check_716111822760_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十八条（节选）　县级以上人民代表大会财政经济委员会应当加强对部门预算的审查监督。
机构身份与应办事项记录
-/
def check_716111822760_18 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会", "加强对部门预算的审查监督", .duty⟩
theorem rule_716111822760_18 (e : Evidence) :
    review check_716111822760_18 e = finding check_716111822760_18.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_18.office check_716111822760_18.remit = .yes :=
  seen_iff check_716111822760_18 e
example : tests check_716111822760_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十九条（节选）　县级以上人民代表大会财政经济委员会应当在收到预算草案初步方案之日起十五日内提出初步审查意见，并将初步审查意见交由本级人民政府财政部门研究处理。
机构身份与应办事项记录
-/
def check_716111822760_19 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会", "在收到预算草案初步方案之日起十五日内提出初步审查意见，并将初步审查意见交由本级人民政府财政部门研究处理", .duty⟩
theorem rule_716111822760_19 (e : Evidence) :
    review check_716111822760_19 e = finding check_716111822760_19.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_19.office check_716111822760_19.remit = .yes :=
  seen_iff check_716111822760_19 e
example : tests check_716111822760_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十二条（节选）　县级以上人民政府应当在本级人民代表大会举行会议的五日前，将预算草案正式文本提交本级人民代表大会常务委员会。
机构身份与应办事项记录
-/
def check_716111822760_22 : Rule :=
  ⟨"县级以上人民政府", "在本级人民代表大会举行会议的五日前，将预算草案正式文本提交本级人民代表大会常务委员会", .duty⟩
theorem rule_716111822760_22 (e : Evidence) :
    review check_716111822760_22 e = finding check_716111822760_22.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_22.office check_716111822760_22.remit = .yes :=
  seen_iff check_716111822760_22 e
example : tests check_716111822760_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十六条（节选）　县级以上人民政府应当在每年六月至九月期间向本级人民代表大会常务委员会提交本年度上一阶段的预算执行情况报告。
机构身份与应办事项记录
-/
def check_716111822760_26 : Rule :=
  ⟨"县级以上人民政府", "在每年六月至九月期间向本级人民代表大会常务委员会提交本年度上一阶段的预算执行情况报告", .duty⟩
theorem rule_716111822760_26 (e : Evidence) :
    review check_716111822760_26 e = finding check_716111822760_26.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_26.office check_716111822760_26.remit = .yes :=
  seen_iff check_716111822760_26 e
example : tests check_716111822760_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十八条（节选）　县级以上人民政府财政部门应当按照有关规定，每半年向本级人民代表大会财政经济委员会、常务委员会预算工作委员会书面报告政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况。
机构身份与应办事项记录
-/
def check_716111822760_28 : Rule :=
  ⟨"县级以上人民政府财政部门", "按照有关规定，每半年向本级人民代表大会财政经济委员会、常务委员会预算工作委员会书面报告政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况", .duty⟩
theorem rule_716111822760_28 (e : Evidence) :
    review check_716111822760_28 e = finding check_716111822760_28.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_28.office check_716111822760_28.remit = .yes :=
  seen_iff check_716111822760_28 e
example : tests check_716111822760_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十四条（节选）　县级以上人民代表大会财政经济委员会应当向本级人民代表大会常务委员会提出本级预算调整方案的审查结果报告。
机构身份与应办事项记录
-/
def check_716111822760_34 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会", "向本级人民代表大会常务委员会提出本级预算调整方案的审查结果报告", .duty⟩
theorem rule_716111822760_34 (e : Evidence) :
    review check_716111822760_34 e = finding check_716111822760_34.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_34.office check_716111822760_34.remit = .yes :=
  seen_iff check_716111822760_34 e
example : tests check_716111822760_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十八条（节选）　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算草案的三十日前，将上一年度本级决算草案提交本级人民代表大会财政经济委员会进行初步审查。
机构身份与应办事项记录
-/
def check_716111822760_38 : Rule :=
  ⟨"县级以上人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查和批准本级决算草案的三十日前，将上一年度本级决算草案提交本级人民代表大会财政经济委员会进行初步审查", .duty⟩
theorem rule_716111822760_38 (e : Evidence) :
    review check_716111822760_38 e = finding check_716111822760_38.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_38.office check_716111822760_38.remit = .yes :=
  seen_iff check_716111822760_38 e
example : tests check_716111822760_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十九条（节选）　县级以上人民政府应当在决算报告中说明政府债务规模、结构、使用、偿还、项目实施绩效等情况，在决算草案中报送政府债务决算情况表、专项债务表、政府债务指标情况表等报表。
机构身份与应办事项记录
-/
def check_716111822760_39 : Rule :=
  ⟨"县级以上人民政府", "在决算报告中说明政府债务规模、结构、使用、偿还、项目实施绩效等情况，在决算草案中报送政府债务决算情况表、专项债务表、政府债务指标情况表等报表", .duty⟩
theorem rule_716111822760_39 (e : Evidence) :
    review check_716111822760_39 e = finding check_716111822760_39.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_39.office check_716111822760_39.remit = .yes :=
  seen_iff check_716111822760_39 e
example : tests check_716111822760_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十二条（节选）　县级以上人民政府审计机关应当按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况、决算草案等进行审计监督，重点关注专项资金预算绩效和政策执行等情况，为本级人民代表大会常务委员会开展预算审查监督提供支持服务。
机构身份与应办事项记录
-/
def check_716111822760_42 : Rule :=
  ⟨"县级以上人民政府审计机关", "按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况、决算草案等进行审计监督，重点关注专项资金预算绩效和政策执行等情况，为本级人民代表大会常务委员会开展预算审查监督提供支持服务", .duty⟩
theorem rule_716111822760_42 (e : Evidence) :
    review check_716111822760_42 e = finding check_716111822760_42.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_42.office check_716111822760_42.remit = .yes :=
  seen_iff check_716111822760_42 e
example : tests check_716111822760_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十三条（节选）　县级以上人民政府审计机关应当在本级人民代表大会常务委员会举行会议审查和批准决算草案的二十日前，向本级人民代表大会财政经济委员会、常务委员会预算工作委员会提交上一年度预算执行和其他财政收支的审计工作报告以及相关材料。
机构身份与应办事项记录
-/
def check_716111822760_43 : Rule :=
  ⟨"县级以上人民政府审计机关", "在本级人民代表大会常务委员会举行会议审查和批准决算草案的二十日前，向本级人民代表大会财政经济委员会、常务委员会预算工作委员会提交上一年度预算执行和其他财政收支的审计工作报告以及相关材料", .duty⟩
theorem rule_716111822760_43 (e : Evidence) :
    review check_716111822760_43 e = finding check_716111822760_43.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_43.office check_716111822760_43.remit = .yes :=
  seen_iff check_716111822760_43 e
example : tests check_716111822760_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十七条（节选）　县级以上人民代表大会常务委员会可以对相关主管部门、被审计单位提交的整改情况报告进行满意度测评，测评结果按照有关规定处理。
机构身份与可选事项记录
-/
def check_716111822760_47 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "对相关主管部门、被审计单位提交的整改情况报告进行满意度测评，测评结果按照有关规定处理", .permission⟩
theorem rule_716111822760_47 (e : Evidence) :
    review check_716111822760_47 e = finding check_716111822760_47.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_47.office check_716111822760_47.remit = .yes :=
  seen_iff check_716111822760_47 e
example : tests check_716111822760_47 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十八条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府对预算安排的重点支出、重大投资项目以及政府债务等进行专项审计，并听取和审议关于专项审计的工作报告。
机构身份与可选事项记录
-/
def check_716111822760_48 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "要求本级人民政府对预算安排的重点支出、重大投资项目以及政府债务等进行专项审计，并听取和审议关于专项审计的工作报告", .permission⟩
theorem rule_716111822760_48 (e : Evidence) :
    review check_716111822760_48 e = finding check_716111822760_48.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_48.office check_716111822760_48.remit = .yes :=
  seen_iff check_716111822760_48 e
example : tests check_716111822760_48 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十条（节选）　县级以上人民政府审计机关应当将涉及预算执行、政府债务、财政专项资金、重点支出和重大投资项目的专项审计报告抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会。
机构身份与应办事项记录
-/
def check_716111822760_50 : Rule :=
  ⟨"县级以上人民政府审计机关", "将涉及预算执行、政府债务、财政专项资金、重点支出和重大投资项目的专项审计报告抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会", .duty⟩
theorem rule_716111822760_50 (e : Evidence) :
    review check_716111822760_50 e = finding check_716111822760_50.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_50.office check_716111822760_50.remit = .yes :=
  seen_iff check_716111822760_50 e
example : tests check_716111822760_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十一条（节选）　县级以上人民代表大会常务委员会应当综合运用听取和审议专项工作报告、专题询问、满意度测评等方式，对审计查出问题整改情况开展跟踪监督，推动建立健全整改长效机制。
机构身份与应办事项记录
-/
def check_716111822760_51 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "综合运用听取和审议专项工作报告、专题询问、满意度测评等方式，对审计查出问题整改情况开展跟踪监督，推动建立健全整改长效机制", .duty⟩
theorem rule_716111822760_51 (e : Evidence) :
    review check_716111822760_51 e = finding check_716111822760_51.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_51.office check_716111822760_51.remit = .yes :=
  seen_iff check_716111822760_51 e
example : tests check_716111822760_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十二条（节选）　县级以上人民政府应当将下一级人民政府报送备案的预算、决算汇总后报本级人民代表大会常务委员会备案。
机构身份与应办事项记录
-/
def check_716111822760_52 : Rule :=
  ⟨"县级以上人民政府", "将下一级人民政府报送备案的预算、决算汇总后报本级人民代表大会常务委员会备案", .duty⟩
theorem rule_716111822760_52 (e : Evidence) :
    review check_716111822760_52 e = finding check_716111822760_52.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_52.office check_716111822760_52.remit = .yes :=
  seen_iff check_716111822760_52 e
example : tests check_716111822760_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十九条（节选）　设区的市、县级人民代表大会常务委员会可以根据本条例的规定，结合本行政区域实际情况，制定预算审查监督具体办法。
机构身份与可选事项记录
-/
def check_716111822760_59 : Rule :=
  ⟨"设区的市、县级人民代表大会常务委员会", "根据本条例的规定，结合本行政区域实际情况，制定预算审查监督具体办法", .permission⟩
theorem rule_716111822760_59 (e : Evidence) :
    review check_716111822760_59 e = finding check_716111822760_59.role true ↔ e.sameCase = true ∧
    e.identity check_716111822760_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_716111822760_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_716111822760_59.office check_716111822760_59.remit = .yes :=
  seen_iff check_716111822760_59 e
example : tests check_716111822760_59 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第九条（节选）　各级人民政府和有关部门应当定期制作和推送预防溺水宣传资料，常态化组织开展预防中小学生溺水宣传教育，增强全社会预防中小学生溺水意识。
机构身份与应办事项记录
-/
def check_2ede376892dc_9 : Rule :=
  ⟨"各级人民政府和有关部门", "定期制作和推送预防溺水宣传资料，常态化组织开展预防中小学生溺水宣传教育，增强全社会预防中小学生溺水意识", .duty⟩
theorem rule_2ede376892dc_9 (e : Evidence) :
    review check_2ede376892dc_9 e = finding check_2ede376892dc_9.role true ↔ e.sameCase = true ∧
    e.identity check_2ede376892dc_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ede376892dc_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ede376892dc_9.office check_2ede376892dc_9.remit = .yes :=
  seen_iff check_2ede376892dc_9 e
example : tests check_2ede376892dc_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第三条（节选）　各级人民政府应当加强对预防和查处窃电行为工作的统一领导，坚持预防为主，综合治理，预防和查处相结合的原则。
机构身份与应办事项记录
-/
def check_e38e2c5daf31_3 : Rule :=
  ⟨"各级人民政府", "加强对预防和查处窃电行为工作的统一领导，坚持预防为主，综合治理，预防和查处相结合的原则", .duty⟩
theorem rule_e38e2c5daf31_3 (e : Evidence) :
    review check_e38e2c5daf31_3 e = finding check_e38e2c5daf31_3.role true ↔ e.sameCase = true ∧
    e.identity check_e38e2c5daf31_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38e2c5daf31_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38e2c5daf31_3.office check_e38e2c5daf31_3.remit = .yes :=
  seen_iff check_e38e2c5daf31_3 e
example : tests check_e38e2c5daf31_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十二条（节选）　县级以上人民政府应当将家庭教育指导服务纳入城乡公共服务体系，开展家庭教育知识宣传，鼓励和支持有关人民团体、企业事业单位、社会组织开展家庭教育指导服务。
机构身份与应办事项记录
-/
def check_7fb4ee274020_12 : Rule :=
  ⟨"县级以上人民政府", "将家庭教育指导服务纳入城乡公共服务体系，开展家庭教育知识宣传，鼓励和支持有关人民团体、企业事业单位、社会组织开展家庭教育指导服务", .duty⟩
theorem rule_7fb4ee274020_12 (e : Evidence) :
    review check_7fb4ee274020_12 e = finding check_7fb4ee274020_12.role true ↔ e.sameCase = true ∧
    e.identity check_7fb4ee274020_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fb4ee274020_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fb4ee274020_12.office check_7fb4ee274020_12.remit = .yes :=
  seen_iff check_7fb4ee274020_12 e
example : tests check_7fb4ee274020_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十八条（节选）　教育行政部门应当会同司法行政部门、共产主义青年团等制定未成年人法治教育工作规划，建立未成年人法治教育评价机制。
机构身份与应办事项记录
-/
def check_7fb4ee274020_18 : Rule :=
  ⟨"教育行政部门", "会同司法行政部门、共产主义青年团等制定未成年人法治教育工作规划，建立未成年人法治教育评价机制", .duty⟩
theorem rule_7fb4ee274020_18 (e : Evidence) :
    review check_7fb4ee274020_18 e = finding check_7fb4ee274020_18.role true ↔ e.sameCase = true ∧
    e.identity check_7fb4ee274020_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fb4ee274020_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fb4ee274020_18.office check_7fb4ee274020_18.remit = .yes :=
  seen_iff check_7fb4ee274020_18 e
example : tests check_7fb4ee274020_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处应当结合实际，组织、指导村（居）民委员会、中小学校，开展课后课堂等有利于未成年人健康成长的校外和假期活动。
机构身份与应办事项记录
-/
def check_7fb4ee274020_19 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "结合实际，组织、指导村（居）民委员会、中小学校，开展课后课堂等有利于未成年人健康成长的校外和假期活动", .duty⟩
theorem rule_7fb4ee274020_19 (e : Evidence) :
    review check_7fb4ee274020_19 e = finding check_7fb4ee274020_19.role true ↔ e.sameCase = true ∧
    e.identity check_7fb4ee274020_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fb4ee274020_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fb4ee274020_19.office check_7fb4ee274020_19.remit = .yes :=
  seen_iff check_7fb4ee274020_19 e
example : tests check_7fb4ee274020_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域的风景名胜区工作的领导，将风景名胜资源的保护、开发和利用纳入国民经济和社会发展计划，组织有关部门依法做好风景名胜区的管理工作。
机构身份与应办事项记录
-/
def check_ad85c9b891b0_4 : Rule :=
  ⟨"县级以上人民政府", "加强对本行政区域的风景名胜区工作的领导，将风景名胜资源的保护、开发和利用纳入国民经济和社会发展计划，组织有关部门依法做好风景名胜区的管理工作", .duty⟩
theorem rule_ad85c9b891b0_4 (e : Evidence) :
    review check_ad85c9b891b0_4 e = finding check_ad85c9b891b0_4.role true ↔ e.sameCase = true ∧
    e.identity check_ad85c9b891b0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad85c9b891b0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad85c9b891b0_4.office check_ad85c9b891b0_4.remit = .yes :=
  seen_iff check_ad85c9b891b0_4 e
example : tests check_ad85c9b891b0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十九条（节选）　风景名胜区管理机构应当会同有关主管部门对古树名木设置标志牌和保护说明，并予以明示。
机构身份与应办事项记录
-/
def check_ad85c9b891b0_29 : Rule :=
  ⟨"风景名胜区管理机构", "会同有关主管部门对古树名木设置标志牌和保护说明，并予以明示", .duty⟩
theorem rule_ad85c9b891b0_29 (e : Evidence) :
    review check_ad85c9b891b0_29 e = finding check_ad85c9b891b0_29.role true ↔ e.sameCase = true ∧
    e.identity check_ad85c9b891b0_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad85c9b891b0_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad85c9b891b0_29.office check_ad85c9b891b0_29.remit = .yes :=
  seen_iff check_ad85c9b891b0_29 e
example : tests check_ad85c9b891b0_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十二条（节选）　风景名胜区管理机构应当会同有关主管部门对风景名胜区的古建筑、古园林、古树名木、古墓葬、摩崖石刻、革命遗迹、遗址和其它重要的人文景观登记造册，设立保护标志，做好维护和管理工作，落实防火、避雷、防洪、防震、防蛀等措施。
机构身份与应办事项记录
-/
def check_ad85c9b891b0_32 : Rule :=
  ⟨"风景名胜区管理机构", "会同有关主管部门对风景名胜区的古建筑、古园林、古树名木、古墓葬、摩崖石刻、革命遗迹、遗址和其它重要的人文景观登记造册，设立保护标志，做好维护和管理工作，落实防火、避雷、防洪、防震、防蛀等措施", .duty⟩
theorem rule_ad85c9b891b0_32 (e : Evidence) :
    review check_ad85c9b891b0_32 e = finding check_ad85c9b891b0_32.role true ↔ e.sameCase = true ∧
    e.identity check_ad85c9b891b0_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad85c9b891b0_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad85c9b891b0_32.office check_ad85c9b891b0_32.remit = .yes :=
  seen_iff check_ad85c9b891b0_32 e
example : tests check_ad85c9b891b0_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十五条（节选）　风景名胜区内的各有关部门应当建立健全档案制度，对风景名胜区的历史沿革、范围界限、资源状况、环境质量、设施状况、经营活动、游览接待等情况整理归档，依法纳入档案管理。
机构身份与应办事项记录
-/
def check_ad85c9b891b0_35 : Rule :=
  ⟨"风景名胜区内的各有关部门", "建立健全档案制度，对风景名胜区的历史沿革、范围界限、资源状况、环境质量、设施状况、经营活动、游览接待等情况整理归档，依法纳入档案管理", .duty⟩
theorem rule_ad85c9b891b0_35 (e : Evidence) :
    review check_ad85c9b891b0_35 e = finding check_ad85c9b891b0_35.role true ↔ e.sameCase = true ∧
    e.identity check_ad85c9b891b0_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad85c9b891b0_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad85c9b891b0_35.office check_ad85c9b891b0_35.remit = .yes :=
  seen_iff check_ad85c9b891b0_35 e
example : tests check_ad85c9b891b0_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责对本行政区域内的食品小作坊、小餐饮和食品摊贩的食品生产经营活动实施监督管理。
机构身份与职责记录
-/
def check_a5651f64cedf_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "对本行政区域内的食品小作坊、小餐饮和食品摊贩的食品生产经营活动实施监督管理", .responsible⟩
theorem rule_a5651f64cedf_4 (e : Evidence) :
    review check_a5651f64cedf_4 e = finding check_a5651f64cedf_4.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_4.office check_a5651f64cedf_4.remit = .yes :=
  seen_iff check_a5651f64cedf_4 e
example : tests check_a5651f64cedf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第五条（节选）　县级以上人民政府应当按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小餐饮和食品摊贩生产经营的集中场所、街区，并配套建设相应的给水、排污等设施。
机构身份与应办事项记录
-/
def check_a5651f64cedf_5 : Rule :=
  ⟨"县级以上人民政府", "按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小餐饮和食品摊贩生产经营的集中场所、街区，并配套建设相应的给水、排污等设施", .duty⟩
theorem rule_a5651f64cedf_5 (e : Evidence) :
    review check_a5651f64cedf_5 e = finding check_a5651f64cedf_5.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_5.office check_a5651f64cedf_5.remit = .yes :=
  seen_iff check_a5651f64cedf_5 e
example : tests check_a5651f64cedf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第七条（节选）　有关行业协会应当加强行业自律，建立健全行业规范和奖惩机制，推动行业诚信建设，引导、规范食品小作坊、小餐饮和食品摊贩依法生产经营，促进本行业食品安全水平提升。
机构身份与应办事项记录
-/
def check_a5651f64cedf_7 : Rule :=
  ⟨"有关行业协会", "加强行业自律，建立健全行业规范和奖惩机制，推动行业诚信建设，引导、规范食品小作坊、小餐饮和食品摊贩依法生产经营，促进本行业食品安全水平提升", .duty⟩
theorem rule_a5651f64cedf_7 (e : Evidence) :
    review check_a5651f64cedf_7 e = finding check_a5651f64cedf_7.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_7.office check_a5651f64cedf_7.remit = .yes :=
  seen_iff check_a5651f64cedf_7 e
example : tests check_a5651f64cedf_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十九条（节选）　县级以上人民政府应当将食品小作坊、小餐饮和食品摊贩的监督管理纳入本行政区域食品安全年度监督管理计划，并组织实施。
机构身份与应办事项记录
-/
def check_a5651f64cedf_29 : Rule :=
  ⟨"县级以上人民政府", "将食品小作坊、小餐饮和食品摊贩的监督管理纳入本行政区域食品安全年度监督管理计划，并组织实施", .duty⟩
theorem rule_a5651f64cedf_29 (e : Evidence) :
    review check_a5651f64cedf_29 e = finding check_a5651f64cedf_29.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_29.office check_a5651f64cedf_29.remit = .yes :=
  seen_iff check_a5651f64cedf_29 e
example : tests check_a5651f64cedf_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十条（节选）　县级以上人民政府市场监督管理部门应当按照食品安全年度监督管理计划，制定实施方案，加强对食品小作坊、小餐饮和食品摊贩的日常监督检查，依法查处违法行为。
机构身份与应办事项记录
-/
def check_a5651f64cedf_30 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "按照食品安全年度监督管理计划，制定实施方案，加强对食品小作坊、小餐饮和食品摊贩的日常监督检查，依法查处违法行为", .duty⟩
theorem rule_a5651f64cedf_30 (e : Evidence) :
    review check_a5651f64cedf_30 e = finding check_a5651f64cedf_30.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_30.office check_a5651f64cedf_30.remit = .yes :=
  seen_iff check_a5651f64cedf_30 e
example : tests check_a5651f64cedf_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十三条（节选）　县级以上人民政府市场监督管理部门应当建立食品小作坊、小餐饮和食品摊贩食品安全信用档案，记录其登记或者备案、日常监督检查结果、违法行为查处等情况，并依照有关规定向社会公布。
机构身份与应办事项记录
-/
def check_a5651f64cedf_33 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "建立食品小作坊、小餐饮和食品摊贩食品安全信用档案，记录其登记或者备案、日常监督检查结果、违法行为查处等情况，并依照有关规定向社会公布", .duty⟩
theorem rule_a5651f64cedf_33 (e : Evidence) :
    review check_a5651f64cedf_33 e = finding check_a5651f64cedf_33.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_33.office check_a5651f64cedf_33.remit = .yes :=
  seen_iff check_a5651f64cedf_33 e
example : tests check_a5651f64cedf_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十四条（节选）　县级以上人民政府市场监督管理部门应当通过免费举办培训班、发放食品安全知识图册和宣传单等多种形式，加强对食品小作坊、小餐饮和食品摊贩从业人员的法律知识和业务知识培训，提高其食品安全责任意识。
机构身份与应办事项记录
-/
def check_a5651f64cedf_34 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "通过免费举办培训班、发放食品安全知识图册和宣传单等多种形式，加强对食品小作坊、小餐饮和食品摊贩从业人员的法律知识和业务知识培训，提高其食品安全责任意识", .duty⟩
theorem rule_a5651f64cedf_34 (e : Evidence) :
    review check_a5651f64cedf_34 e = finding check_a5651f64cedf_34.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_34.office check_a5651f64cedf_34.remit = .yes :=
  seen_iff check_a5651f64cedf_34 e
example : tests check_a5651f64cedf_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十五条（节选）　县级以上人民政府市场监督管理部门应当建立健全食品小作坊、小餐饮和食品摊贩信息管理系统，实现食品安全信息公开和信息资源共享，通过互联网、广播、电视、报刊等媒体，准确、及时、客观地公布食品小作坊、小餐饮和食品摊贩食品安全的相关信息。
机构身份与应办事项记录
-/
def check_a5651f64cedf_35 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "建立健全食品小作坊、小餐饮和食品摊贩信息管理系统，实现食品安全信息公开和信息资源共享，通过互联网、广播、电视、报刊等媒体，准确、及时、客观地公布食品小作坊、小餐饮和食品摊贩食品安全的相关信息", .duty⟩
theorem rule_a5651f64cedf_35 (e : Evidence) :
    review check_a5651f64cedf_35 e = finding check_a5651f64cedf_35.role true ↔ e.sameCase = true ∧
    e.identity check_a5651f64cedf_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5651f64cedf_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5651f64cedf_35.office check_a5651f64cedf_35.remit = .yes :=
  seen_iff check_a5651f64cedf_35 e
example : tests check_a5651f64cedf_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十七条（节选）　高新区所在地的市人民政府应当按照规划的要求，统筹高新区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_17 : Rule :=
  ⟨"高新区所在地的市人民政府", "按照规划的要求，统筹高新区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用", .duty⟩
theorem rule_11b5f0992d8d_17 (e : Evidence) :
    review check_11b5f0992d8d_17 e = finding check_11b5f0992d8d_17.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_17.office check_11b5f0992d8d_17.remit = .yes :=
  seen_iff check_11b5f0992d8d_17 e
example : tests check_11b5f0992d8d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十九条（节选）　高新区管理委员会应当扶持、组织高新区内的企业申请认定高新技术企业，并对其进行适当奖励。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_19 : Rule :=
  ⟨"高新区管理委员会", "扶持、组织高新区内的企业申请认定高新技术企业，并对其进行适当奖励", .duty⟩
theorem rule_11b5f0992d8d_19 (e : Evidence) :
    review check_11b5f0992d8d_19 e = finding check_11b5f0992d8d_19.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_19.office check_11b5f0992d8d_19.remit = .yes :=
  seen_iff check_11b5f0992d8d_19 e
example : tests check_11b5f0992d8d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十条（节选）　高新区管理委员会应当引导高新区内的服务机构向专业化、规模化和规范化方向发展，充分发挥服务机构在科技咨询、成果评估、产权交易等方面的服务功能。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_20 : Rule :=
  ⟨"高新区管理委员会", "引导高新区内的服务机构向专业化、规模化和规范化方向发展，充分发挥服务机构在科技咨询、成果评估、产权交易等方面的服务功能", .duty⟩
theorem rule_11b5f0992d8d_20 (e : Evidence) :
    review check_11b5f0992d8d_20 e = finding check_11b5f0992d8d_20.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_20.office check_11b5f0992d8d_20.remit = .yes :=
  seen_iff check_11b5f0992d8d_20 e
example : tests check_11b5f0992d8d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十八条（节选）　各级专利、商标、版权等行政管理部门应当指导和帮助高新区内的企业提高知识产权意识、建立健全知识产权管理制度，实施知识产权战略，增强知识产权创造、运用、保护和管理的能力和水平。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_28 : Rule :=
  ⟨"各级专利、商标、版权等行政管理部门", "指导和帮助高新区内的企业提高知识产权意识、建立健全知识产权管理制度，实施知识产权战略，增强知识产权创造、运用、保护和管理的能力和水平", .duty⟩
theorem rule_11b5f0992d8d_28 (e : Evidence) :
    review check_11b5f0992d8d_28 e = finding check_11b5f0992d8d_28.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_28.office check_11b5f0992d8d_28.remit = .yes :=
  seen_iff check_11b5f0992d8d_28 e
example : tests check_11b5f0992d8d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十条（节选）　高新区管理委员会应当以政府部分注资的方式，鼓励各市场主体在高新区内投资建立风险投资机构和企业信用担保机构。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_30 : Rule :=
  ⟨"高新区管理委员会", "以政府部分注资的方式，鼓励各市场主体在高新区内投资建立风险投资机构和企业信用担保机构", .duty⟩
theorem rule_11b5f0992d8d_30 (e : Evidence) :
    review check_11b5f0992d8d_30 e = finding check_11b5f0992d8d_30.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_30.office check_11b5f0992d8d_30.remit = .yes :=
  seen_iff check_11b5f0992d8d_30 e
example : tests check_11b5f0992d8d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十一条（节选）　金融监督管理、发展改革、科技、财政、自然资源、税务、市场监督管理等有关部门应当健全高新技术企业上市联动机制，加强对高新技术企业上市的联合审核、综合协调和指导服务，支持高新技术企业上市。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_31 : Rule :=
  ⟨"金融监督管理、发展改革、科技、财政、自然资源、税务、市场监督管理等有关部门", "健全高新技术企业上市联动机制，加强对高新技术企业上市的联合审核、综合协调和指导服务，支持高新技术企业上市", .duty⟩
theorem rule_11b5f0992d8d_31 (e : Evidence) :
    review check_11b5f0992d8d_31 e = finding check_11b5f0992d8d_31.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_31.office check_11b5f0992d8d_31.remit = .yes :=
  seen_iff check_11b5f0992d8d_31 e
example : tests check_11b5f0992d8d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十二条（节选）　高新区管理委员会可以利用专项资金、贴息等方式，引导各类金融机构对高新技术企业获得国家、自治区以及所在地的市科技、发展改革、工业和信息化等行政部门立项的科技项目给予信贷支持。
机构身份与可选事项记录
-/
def check_11b5f0992d8d_32 : Rule :=
  ⟨"高新区管理委员会", "利用专项资金、贴息等方式，引导各类金融机构对高新技术企业获得国家、自治区以及所在地的市科技、发展改革、工业和信息化等行政部门立项的科技项目给予信贷支持", .permission⟩
theorem rule_11b5f0992d8d_32 (e : Evidence) :
    review check_11b5f0992d8d_32 e = finding check_11b5f0992d8d_32.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_32.office check_11b5f0992d8d_32.remit = .yes :=
  seen_iff check_11b5f0992d8d_32 e
example : tests check_11b5f0992d8d_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十四条（节选）　各级人民政府应当积极利用政府采购政策，支持高新区的自主创新活动。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_34 : Rule :=
  ⟨"各级人民政府", "积极利用政府采购政策，支持高新区的自主创新活动", .duty⟩
theorem rule_11b5f0992d8d_34 (e : Evidence) :
    review check_11b5f0992d8d_34 e = finding check_11b5f0992d8d_34.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_34.office check_11b5f0992d8d_34.remit = .yes :=
  seen_iff check_11b5f0992d8d_34 e
example : tests check_11b5f0992d8d_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十六条（节选）　各级人民政府及其有关部门应当将其依法履行职责、服务高新区创新创业的情况，纳入年度绩效考核管理。
机构身份与应办事项记录
-/
def check_11b5f0992d8d_36 : Rule :=
  ⟨"各级人民政府及其有关部门", "将其依法履行职责、服务高新区创新创业的情况，纳入年度绩效考核管理", .duty⟩
theorem rule_11b5f0992d8d_36 (e : Evidence) :
    review check_11b5f0992d8d_36 e = finding check_11b5f0992d8d_36.role true ↔ e.sameCase = true ∧
    e.identity check_11b5f0992d8d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b5f0992d8d_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b5f0992d8d_36.office check_11b5f0992d8d_36.remit = .yes :=
  seen_iff check_11b5f0992d8d_36 e
example : tests check_11b5f0992d8d_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四条（节选）　县级以上人民政府应当加强对高速公路工作的组织领导，将高速公路发展纳入国民经济和社会发展规划，协调解决高速公路建设和管理等重大问题。
机构身份与应办事项记录
-/
def check_a940fc36abe8_4 : Rule :=
  ⟨"县级以上人民政府", "加强对高速公路工作的组织领导，将高速公路发展纳入国民经济和社会发展规划，协调解决高速公路建设和管理等重大问题", .duty⟩
theorem rule_a940fc36abe8_4 (e : Evidence) :
    review check_a940fc36abe8_4 e = finding check_a940fc36abe8_4.role true ↔ e.sameCase = true ∧
    e.identity check_a940fc36abe8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a940fc36abe8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a940fc36abe8_4.office check_a940fc36abe8_4.remit = .yes :=
  seen_iff check_a940fc36abe8_4 e
example : tests check_a940fc36abe8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十三条（节选）　县级以上人民政府应当对依法批准用地的高速公路核发不动产权属证书。
机构身份与应办事项记录
-/
def check_a940fc36abe8_13 : Rule :=
  ⟨"县级以上人民政府", "对依法批准用地的高速公路核发不动产权属证书", .duty⟩
theorem rule_a940fc36abe8_13 (e : Evidence) :
    review check_a940fc36abe8_13 e = finding check_a940fc36abe8_13.role true ↔ e.sameCase = true ∧
    e.identity check_a940fc36abe8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a940fc36abe8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a940fc36abe8_13.office check_a940fc36abe8_13.remit = .yes :=
  seen_iff check_a940fc36abe8_13 e
example : tests check_a940fc36abe8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十四条（节选）　高速公路管理机构应当建立健全高速公路管理档案，对高速公路、高速公路用地、高速公路附属设施调查核实、登记造册。
机构身份与应办事项记录
-/
def check_a940fc36abe8_14 : Rule :=
  ⟨"高速公路管理机构", "建立健全高速公路管理档案，对高速公路、高速公路用地、高速公路附属设施调查核实、登记造册", .duty⟩
theorem rule_a940fc36abe8_14 (e : Evidence) :
    review check_a940fc36abe8_14 e = finding check_a940fc36abe8_14.role true ↔ e.sameCase = true ∧
    e.identity check_a940fc36abe8_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a940fc36abe8_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a940fc36abe8_14.office check_a940fc36abe8_14.remit = .yes :=
  seen_iff check_a940fc36abe8_14 e
example : tests check_a940fc36abe8_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十六条（节选）　高速公路经营者应当根据交通流量，设置、开放足够数量的收费道口，采取有效措施保证车辆快速通过，避免收费站出现拥堵。
机构身份与应办事项记录
-/
def check_a940fc36abe8_26 : Rule :=
  ⟨"高速公路经营者", "根据交通流量，设置、开放足够数量的收费道口，采取有效措施保证车辆快速通过，避免收费站出现拥堵", .duty⟩
theorem rule_a940fc36abe8_26 (e : Evidence) :
    review check_a940fc36abe8_26 e = finding check_a940fc36abe8_26.role true ↔ e.sameCase = true ∧
    e.identity check_a940fc36abe8_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a940fc36abe8_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a940fc36abe8_26.office check_a940fc36abe8_26.remit = .yes :=
  seen_iff check_a940fc36abe8_26 e
example : tests check_a940fc36abe8_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十七条（节选）　高速公路管理机构负责全区高速公路年度养护计划的统筹、协调。
机构身份与职责记录
-/
def check_a940fc36abe8_27 : Rule :=
  ⟨"高速公路管理机构", "全区高速公路年度养护计划的统筹、协调", .responsible⟩
theorem rule_a940fc36abe8_27 (e : Evidence) :
    review check_a940fc36abe8_27 e = finding check_a940fc36abe8_27.role true ↔ e.sameCase = true ∧
    e.identity check_a940fc36abe8_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a940fc36abe8_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a940fc36abe8_27.office check_a940fc36abe8_27.remit = .yes :=
  seen_iff check_a940fc36abe8_27 e
example : tests check_a940fc36abe8_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
