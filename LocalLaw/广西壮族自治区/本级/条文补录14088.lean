import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第七条（节选）　钦州市人民政府应当建立完善协调服务产业园区的工作机制，解决产业园区开发建设的重大问题，保障和支持产业园区发展。
机构身份与应办事项记录
-/
def check_d28d182bb973_7 : Rule :=
  ⟨"钦州市人民政府", "建立完善协调服务产业园区的工作机制，解决产业园区开发建设的重大问题，保障和支持产业园区发展", .duty⟩
theorem rule_d28d182bb973_7 (e : Evidence) :
    review check_d28d182bb973_7 e = finding check_d28d182bb973_7.role true ↔ e.sameCase = true ∧
    e.identity check_d28d182bb973_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d28d182bb973_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d28d182bb973_7.office check_d28d182bb973_7.remit = .yes :=
  seen_iff check_d28d182bb973_7 e
example : tests check_d28d182bb973_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十一条（节选）　符合条件的金融机构可以在产业园区依法设立合资证券公司、合资证券投资咨询公司和合资基金管理公司。
机构身份与可选事项记录
-/
def check_d28d182bb973_41 : Rule :=
  ⟨"符合条件的金融机构", "在产业园区依法设立合资证券公司、合资证券投资咨询公司和合资基金管理公司", .permission⟩
theorem rule_d28d182bb973_41 (e : Evidence) :
    review check_d28d182bb973_41 e = finding check_d28d182bb973_41.role true ↔ e.sameCase = true ∧
    e.identity check_d28d182bb973_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d28d182bb973_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d28d182bb973_41.office check_d28d182bb973_41.remit = .yes :=
  seen_iff check_d28d182bb973_41 e
example : tests check_d28d182bb973_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第八条（节选）　北部湾经济区各设区的市人民政府可以参照自治区北部湾经济区规划建设管理机构的职责，确定本级设立的北部湾经济区管理机构及其职能配置和职责分工。
机构身份与可选事项记录
-/
def check_2448ebc1a6ee_8 : Rule :=
  ⟨"北部湾经济区各设区的市人民政府", "参照自治区北部湾经济区规划建设管理机构的职责，确定本级设立的北部湾经济区管理机构及其职能配置和职责分工", .permission⟩
theorem rule_2448ebc1a6ee_8 (e : Evidence) :
    review check_2448ebc1a6ee_8 e = finding check_2448ebc1a6ee_8.role true ↔ e.sameCase = true ∧
    e.identity check_2448ebc1a6ee_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2448ebc1a6ee_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2448ebc1a6ee_8.office check_2448ebc1a6ee_8.remit = .yes :=
  seen_iff check_2448ebc1a6ee_8 e
example : tests check_2448ebc1a6ee_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十三条（节选）　北部湾经济区县级以上人民政府应当建立完善招商引资项目代办服务、投诉举报等平台，为投资者提供投资政策咨询、手续办理和纠纷投诉服务。
机构身份与应办事项记录
-/
def check_2448ebc1a6ee_13 : Rule :=
  ⟨"北部湾经济区县级以上人民政府", "建立完善招商引资项目代办服务、投诉举报等平台，为投资者提供投资政策咨询、手续办理和纠纷投诉服务", .duty⟩
theorem rule_2448ebc1a6ee_13 (e : Evidence) :
    review check_2448ebc1a6ee_13 e = finding check_2448ebc1a6ee_13.role true ↔ e.sameCase = true ∧
    e.identity check_2448ebc1a6ee_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2448ebc1a6ee_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2448ebc1a6ee_13.office check_2448ebc1a6ee_13.remit = .yes :=
  seen_iff check_2448ebc1a6ee_13 e
example : tests check_2448ebc1a6ee_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三条（节选）　县级以上人民政府应当将专利工作纳入国民经济和社会发展规划，制定促进、保护专利的政策和措施，鼓励和支持专利的创造和应用，协调处理专利工作中的重大问题，为专利工作提供必要的条件和保障。
机构身份与应办事项记录
-/
def check_eff5ff5e8164_3 : Rule :=
  ⟨"县级以上人民政府", "将专利工作纳入国民经济和社会发展规划，制定促进、保护专利的政策和措施，鼓励和支持专利的创造和应用，协调处理专利工作中的重大问题，为专利工作提供必要的条件和保障", .duty⟩
theorem rule_eff5ff5e8164_3 (e : Evidence) :
    review check_eff5ff5e8164_3 e = finding check_eff5ff5e8164_3.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_3.office check_eff5ff5e8164_3.remit = .yes :=
  seen_iff check_eff5ff5e8164_3 e
example : tests check_eff5ff5e8164_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第四条（节选）　专利管理部门负责本行政区域内的专利工作。
机构身份与职责记录
-/
def check_eff5ff5e8164_4 : Rule :=
  ⟨"专利管理部门", "本行政区域内的专利工作", .responsible⟩
theorem rule_eff5ff5e8164_4 (e : Evidence) :
    review check_eff5ff5e8164_4 e = finding check_eff5ff5e8164_4.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_4.office check_eff5ff5e8164_4.remit = .yes :=
  seen_iff check_eff5ff5e8164_4 e
example : tests check_eff5ff5e8164_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第五条（节选）　县级以上人民政府及其有关部门应当加强专利的宣传和普及教育，提高全社会的专利意识。
机构身份与应办事项记录
-/
def check_eff5ff5e8164_5 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强专利的宣传和普及教育，提高全社会的专利意识", .duty⟩
theorem rule_eff5ff5e8164_5 (e : Evidence) :
    review check_eff5ff5e8164_5 e = finding check_eff5ff5e8164_5.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_5.office check_eff5ff5e8164_5.remit = .yes :=
  seen_iff check_eff5ff5e8164_5 e
example : tests check_eff5ff5e8164_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当加强对专利工作的指导和服务，鼓励和支持企业、科研机构、高等院校制定专利发展战略，扶持符合经济社会发展需要的专利创造和产业化项目，鼓励个人进行发明创造并申请专利。
机构身份与应办事项记录
-/
def check_eff5ff5e8164_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强对专利工作的指导和服务，鼓励和支持企业、科研机构、高等院校制定专利发展战略，扶持符合经济社会发展需要的专利创造和产业化项目，鼓励个人进行发明创造并申请专利", .duty⟩
theorem rule_eff5ff5e8164_7 (e : Evidence) :
    review check_eff5ff5e8164_7 e = finding check_eff5ff5e8164_7.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_7.office check_eff5ff5e8164_7.remit = .yes :=
  seen_iff check_eff5ff5e8164_7 e
example : tests check_eff5ff5e8164_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十一条（节选）　被授予专利权的单位应当给予职务发明创造的发明人、设计人报酬。
机构身份与应办事项记录
-/
def check_eff5ff5e8164_11 : Rule :=
  ⟨"被授予专利权的单位", "给予职务发明创造的发明人、设计人报酬", .duty⟩
theorem rule_eff5ff5e8164_11 (e : Evidence) :
    review check_eff5ff5e8164_11 e = finding check_eff5ff5e8164_11.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_11.office check_eff5ff5e8164_11.remit = .yes :=
  seen_iff check_eff5ff5e8164_11 e
example : tests check_eff5ff5e8164_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十五条（节选）　专利管理部门以及县级以上人民政府有关部门应当完善专利技术转移机制，指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用。
机构身份与应办事项记录
-/
def check_eff5ff5e8164_15 : Rule :=
  ⟨"专利管理部门以及县级以上人民政府有关部门", "完善专利技术转移机制，指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用", .duty⟩
theorem rule_eff5ff5e8164_15 (e : Evidence) :
    review check_eff5ff5e8164_15 e = finding check_eff5ff5e8164_15.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_15.office check_eff5ff5e8164_15.remit = .yes :=
  seen_iff check_eff5ff5e8164_15 e
example : tests check_eff5ff5e8164_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十六条（节选）　县级以上人民政府可以安排经费对专利技术产业化贷款项目进行贴息。
机构身份与可选事项记录
-/
def check_eff5ff5e8164_16 : Rule :=
  ⟨"县级以上人民政府", "安排经费对专利技术产业化贷款项目进行贴息", .permission⟩
theorem rule_eff5ff5e8164_16 (e : Evidence) :
    review check_eff5ff5e8164_16 e = finding check_eff5ff5e8164_16.role true ↔ e.sameCase = true ∧
    e.identity check_eff5ff5e8164_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eff5ff5e8164_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eff5ff5e8164_16.office check_eff5ff5e8164_16.remit = .yes :=
  seen_iff check_eff5ff5e8164_16 e
example : tests check_eff5ff5e8164_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第二条（节选）　各级人民政府及其有关行政主管部门应当坚持平等准入、公平竞争原则，鼓励、支持、引导和保护个体经济发展。
机构身份与应办事项记录
-/
def check_7dfbe8463b86_2 : Rule :=
  ⟨"各级人民政府及其有关行政主管部门", "坚持平等准入、公平竞争原则，鼓励、支持、引导和保护个体经济发展", .duty⟩
theorem rule_7dfbe8463b86_2 (e : Evidence) :
    review check_7dfbe8463b86_2 e = finding check_7dfbe8463b86_2.role true ↔ e.sameCase = true ∧
    e.identity check_7dfbe8463b86_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dfbe8463b86_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dfbe8463b86_2.office check_7dfbe8463b86_2.remit = .yes :=
  seen_iff check_7dfbe8463b86_2 e
example : tests check_7dfbe8463b86_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第三条（节选）　县级以上人民政府有关行政主管部门应当在职责范围内为个体工商户经营活动提供服务，依法监督管理。
机构身份与应办事项记录
-/
def check_7dfbe8463b86_3 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门", "在职责范围内为个体工商户经营活动提供服务，依法监督管理", .duty⟩
theorem rule_7dfbe8463b86_3 (e : Evidence) :
    review check_7dfbe8463b86_3 e = finding check_7dfbe8463b86_3.role true ↔ e.sameCase = true ∧
    e.identity check_7dfbe8463b86_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dfbe8463b86_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dfbe8463b86_3.office check_7dfbe8463b86_3.remit = .yes :=
  seen_iff check_7dfbe8463b86_3 e
example : tests check_7dfbe8463b86_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十二条（节选）　个体劳动者协会应当依照其章程，接受个体工商户的投诉、咨询，协调处理有关投诉事项，做好服务工作，并加强自律管理。
机构身份与应办事项记录
-/
def check_7dfbe8463b86_12 : Rule :=
  ⟨"个体劳动者协会", "依照其章程，接受个体工商户的投诉、咨询，协调处理有关投诉事项，做好服务工作，并加强自律管理", .duty⟩
theorem rule_7dfbe8463b86_12 (e : Evidence) :
    review check_7dfbe8463b86_12 e = finding check_7dfbe8463b86_12.role true ↔ e.sameCase = true ∧
    e.identity check_7dfbe8463b86_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dfbe8463b86_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dfbe8463b86_12.office check_7dfbe8463b86_12.remit = .yes :=
  seen_iff check_7dfbe8463b86_12 e
example : tests check_7dfbe8463b86_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四条（节选）　县级以上人民政府应当统筹推进中小企业促进工作，将中小企业促进工作纳入国民经济和社会发展规划，制定促进中小企业发展的政策措施，建立中小企业促进工作综合协调机制，协调解决中小企业发展中的有关重大问题。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_4 : Rule :=
  ⟨"县级以上人民政府", "统筹推进中小企业促进工作，将中小企业促进工作纳入国民经济和社会发展规划，制定促进中小企业发展的政策措施，建立中小企业促进工作综合协调机制，协调解决中小企业发展中的有关重大问题", .duty⟩
theorem rule_1d5c2d7c2c8b_4 (e : Evidence) :
    review check_1d5c2d7c2c8b_4 e = finding check_1d5c2d7c2c8b_4.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_4.office check_1d5c2d7c2c8b_4.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_4 e
example : tests check_1d5c2d7c2c8b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当及时公布惠企政策，做好政策宣传，主动精准向中小企业推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及中小企业。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "及时公布惠企政策，做好政策宣传，主动精准向中小企业推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及中小企业", .duty⟩
theorem rule_1d5c2d7c2c8b_9 (e : Evidence) :
    review check_1d5c2d7c2c8b_9 e = finding check_1d5c2d7c2c8b_9.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_9.office check_1d5c2d7c2c8b_9.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_9 e
example : tests check_1d5c2d7c2c8b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十条（节选）　县级以上人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_10 : Rule :=
  ⟨"县级以上人民政府", "根据实际情况，在本级财政预算中安排中小企业发展专项资金", .duty⟩
theorem rule_1d5c2d7c2c8b_10 (e : Evidence) :
    review check_1d5c2d7c2c8b_10 e = finding check_1d5c2d7c2c8b_10.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_10.office check_1d5c2d7c2c8b_10.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_10 e
example : tests check_1d5c2d7c2c8b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十一条（节选）　县级以上人民政府可以根据实际需要设立中小企业发展基金，主要用于引导和带动社会资本支持初创期中小企业，促进创业创新。
机构身份与可选事项记录
-/
def check_1d5c2d7c2c8b_11 : Rule :=
  ⟨"县级以上人民政府", "根据实际需要设立中小企业发展基金，主要用于引导和带动社会资本支持初创期中小企业，促进创业创新", .permission⟩
theorem rule_1d5c2d7c2c8b_11 (e : Evidence) :
    review check_1d5c2d7c2c8b_11 e = finding check_1d5c2d7c2c8b_11.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_11.office check_1d5c2d7c2c8b_11.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_11 e
example : tests check_1d5c2d7c2c8b_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十三条（节选）　税务机关应当指导和帮助中小企业享受税收优惠，依法对符合条件的小型微型企业按照规定实行缓征、减征、免征企业所得税、增值税等措施，优化办税流程。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_13 : Rule :=
  ⟨"税务机关", "指导和帮助中小企业享受税收优惠，依法对符合条件的小型微型企业按照规定实行缓征、减征、免征企业所得税、增值税等措施，优化办税流程", .duty⟩
theorem rule_1d5c2d7c2c8b_13 (e : Evidence) :
    review check_1d5c2d7c2c8b_13 e = finding check_1d5c2d7c2c8b_13.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_13.office check_1d5c2d7c2c8b_13.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_13 e
example : tests check_1d5c2d7c2c8b_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十四条（节选）　县级以上人民政府应当建立完善便捷、高效、畅通、持续的政府部门、金融机构、中小企业融资对接机制，构建以需求为核心、供需无缝衔接的产融服务体系，有效解决中小企业融资难、融资贵、融资慢问题。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_14 : Rule :=
  ⟨"县级以上人民政府", "建立完善便捷、高效、畅通、持续的政府部门、金融机构、中小企业融资对接机制，构建以需求为核心、供需无缝衔接的产融服务体系，有效解决中小企业融资难、融资贵、融资慢问题", .duty⟩
theorem rule_1d5c2d7c2c8b_14 (e : Evidence) :
    review check_1d5c2d7c2c8b_14 e = finding check_1d5c2d7c2c8b_14.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_14.office check_1d5c2d7c2c8b_14.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_14 e
example : tests check_1d5c2d7c2c8b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当建立健全中小企业信贷激励机制，运用风险补偿、增信、贴息等措施，引导金融机构通过创新信贷产品和服务、提供优惠利率等方式，加大对中小企业的信贷支持力度，改善中小企业融资环境。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全中小企业信贷激励机制，运用风险补偿、增信、贴息等措施，引导金融机构通过创新信贷产品和服务、提供优惠利率等方式，加大对中小企业的信贷支持力度，改善中小企业融资环境", .duty⟩
theorem rule_1d5c2d7c2c8b_16 (e : Evidence) :
    review check_1d5c2d7c2c8b_16 e = finding check_1d5c2d7c2c8b_16.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_16.office check_1d5c2d7c2c8b_16.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_16 e
example : tests check_1d5c2d7c2c8b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十八条（节选）　县级以上人民政府有关部门应当培育中小企业上市资源，推荐优质企业申报上市（挂牌）后备企业资源库。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_18 : Rule :=
  ⟨"县级以上人民政府有关部门", "培育中小企业上市资源，推荐优质企业申报上市（挂牌）后备企业资源库", .duty⟩
theorem rule_1d5c2d7c2c8b_18 (e : Evidence) :
    review check_1d5c2d7c2c8b_18 e = finding check_1d5c2d7c2c8b_18.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_18.office check_1d5c2d7c2c8b_18.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_18 e
example : tests check_1d5c2d7c2c8b_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十一条（节选）　县级以上人民政府应当加大对政府性融资担保的扶持力度，支持政府性融资担保机构完善信用评价和风险防控体系，创新风险防控方式，优化风险防控机制，简化审核手续，提供续保便利，降低担保费率，切实增加中小企业融资担保业务规模。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_21 : Rule :=
  ⟨"县级以上人民政府", "加大对政府性融资担保的扶持力度，支持政府性融资担保机构完善信用评价和风险防控体系，创新风险防控方式，优化风险防控机制，简化审核手续，提供续保便利，降低担保费率，切实增加中小企业融资担保业务规模", .duty⟩
theorem rule_1d5c2d7c2c8b_21 (e : Evidence) :
    review check_1d5c2d7c2c8b_21 e = finding check_1d5c2d7c2c8b_21.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_21.office check_1d5c2d7c2c8b_21.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_21 e
example : tests check_1d5c2d7c2c8b_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十三条（节选）　县级以上人民政府应当改善企业创业环境，制定和完善创业扶持政策，建立健全促进创业带动就业的保障制度，支持创办各类中小企业。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_23 : Rule :=
  ⟨"县级以上人民政府", "改善企业创业环境，制定和完善创业扶持政策，建立健全促进创业带动就业的保障制度，支持创办各类中小企业", .duty⟩
theorem rule_1d5c2d7c2c8b_23 (e : Evidence) :
    review check_1d5c2d7c2c8b_23 e = finding check_1d5c2d7c2c8b_23.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_23.office check_1d5c2d7c2c8b_23.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_23 e
example : tests check_1d5c2d7c2c8b_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当支持面向中小企业的创业创新示范基地、孵化基地、科技园区和众创空间等创业创新载体建设，按照规定落实税费优惠政策，降低中小企业初创成本，提高入驻企业孵化成功率。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持面向中小企业的创业创新示范基地、孵化基地、科技园区和众创空间等创业创新载体建设，按照规定落实税费优惠政策，降低中小企业初创成本，提高入驻企业孵化成功率", .duty⟩
theorem rule_1d5c2d7c2c8b_26 (e : Evidence) :
    review check_1d5c2d7c2c8b_26 e = finding check_1d5c2d7c2c8b_26.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_26.office check_1d5c2d7c2c8b_26.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_26 e
example : tests check_1d5c2d7c2c8b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当组织推进企业商事登记便利化，简化中小企业注册登记手续，依法优化注销登记程序，推行简易注销登记，为中小企业提供规范、高效、便利的服务。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "组织推进企业商事登记便利化，简化中小企业注册登记手续，依法优化注销登记程序，推行简易注销登记，为中小企业提供规范、高效、便利的服务", .duty⟩
theorem rule_1d5c2d7c2c8b_27 (e : Evidence) :
    review check_1d5c2d7c2c8b_27 e = finding check_1d5c2d7c2c8b_27.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_27.office check_1d5c2d7c2c8b_27.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_27 e
example : tests check_1d5c2d7c2c8b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十八条（节选）　县级以上人民政府应当加大中小企业梯度培育力度，构建促进专精特新中小企业发展壮大机制，制定分层分类的扶持政策，建立中小企业公共服务中心等公共服务平台，为中小企业提供全周期、全方位、多层次的服务，推动创新型中小企业、专精特新中小企业、专精特新“小巨人”企业高质量发展。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_28 : Rule :=
  ⟨"县级以上人民政府", "加大中小企业梯度培育力度，构建促进专精特新中小企业发展壮大机制，制定分层分类的扶持政策，建立中小企业公共服务中心等公共服务平台，为中小企业提供全周期、全方位、多层次的服务，推动创新型中小企业、专精特新中小企业、专精特新“小巨人”企业高质量发展", .duty⟩
theorem rule_1d5c2d7c2c8b_28 (e : Evidence) :
    review check_1d5c2d7c2c8b_28 e = finding check_1d5c2d7c2c8b_28.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_28.office check_1d5c2d7c2c8b_28.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_28 e
example : tests check_1d5c2d7c2c8b_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当采取提供研发资助、支持建立创新服务机构等措施，鼓励中小企业按照市场需求，推进技术、产品、管理模式、商业模式等创新。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取提供研发资助、支持建立创新服务机构等措施，鼓励中小企业按照市场需求，推进技术、产品、管理模式、商业模式等创新", .duty⟩
theorem rule_1d5c2d7c2c8b_29 (e : Evidence) :
    review check_1d5c2d7c2c8b_29 e = finding check_1d5c2d7c2c8b_29.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_29.office check_1d5c2d7c2c8b_29.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_29 e
example : tests check_1d5c2d7c2c8b_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当聚焦重点行业领域，定期组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，支持培育大中小企业融通创新平台和基地，推动大型企业与中小企业加强创新链、产业链、供应链、数据链等方面合作，发挥大型企业引领作用，促进大中小企业融通发展。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "聚焦重点行业领域，定期组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，支持培育大中小企业融通创新平台和基地，推动大型企业与中小企业加强创新链、产业链、供应链、数据链等方面合作，发挥大型企业引领作用，促进大中小企业融通发展", .duty⟩
theorem rule_1d5c2d7c2c8b_31 (e : Evidence) :
    review check_1d5c2d7c2c8b_31 e = finding check_1d5c2d7c2c8b_31.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_31.office check_1d5c2d7c2c8b_31.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_31 e
example : tests check_1d5c2d7c2c8b_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十二条（节选）　知识产权主管部门应当为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_32 : Rule :=
  ⟨"知识产权主管部门", "为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平", .duty⟩
theorem rule_1d5c2d7c2c8b_32 (e : Evidence) :
    review check_1d5c2d7c2c8b_32 e = finding check_1d5c2d7c2c8b_32.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_32.office check_1d5c2d7c2c8b_32.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_32 e
example : tests check_1d5c2d7c2c8b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当推广先进的质量管理标准和方法，鼓励和支持中小企业提升质量标准意识、建立先进质量管理体系、加强质量管理数字化建设、提高产品质量水平、推动产品质量分级、防控质量风险，支持中小企业申报政府质量奖。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_34 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推广先进的质量管理标准和方法，鼓励和支持中小企业提升质量标准意识、建立先进质量管理体系、加强质量管理数字化建设、提高产品质量水平、推动产品质量分级、防控质量风险，支持中小企业申报政府质量奖", .duty⟩
theorem rule_1d5c2d7c2c8b_34 (e : Evidence) :
    review check_1d5c2d7c2c8b_34 e = finding check_1d5c2d7c2c8b_34.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_34.office check_1d5c2d7c2c8b_34.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_34 e
example : tests check_1d5c2d7c2c8b_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当为中小企业搭建展示、交易、交流、合作平台，组织中小企业参加中国—东盟博览会等展览展销活动，引导开展线上线下、全渠道、定制化、精准化营销创新，帮助中小企业建立供需对接渠道，提高市场开拓能力，并按照国家和自治区有关规定给予资金支持。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_37 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "为中小企业搭建展示、交易、交流、合作平台，组织中小企业参加中国—东盟博览会等展览展销活动，引导开展线上线下、全渠道、定制化、精准化营销创新，帮助中小企业建立供需对接渠道，提高市场开拓能力，并按照国家和自治区有关规定给予资金支持", .duty⟩
theorem rule_1d5c2d7c2c8b_37 (e : Evidence) :
    review check_1d5c2d7c2c8b_37 e = finding check_1d5c2d7c2c8b_37.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_37.office check_1d5c2d7c2c8b_37.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_37 e
example : tests check_1d5c2d7c2c8b_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当在进出口经营、法律咨询、知识产权保护、技术性贸易措施、产品认证、原产地证明等方面，为中小企业提供指导和帮助，支持中小企业开拓国际市场，加大对东盟国家、区域全面经济伙伴关系协定成员国、共建“一带一路”国家和地区等的市场开拓力度，提高中小企业在国际市场的竞争力。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_38 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在进出口经营、法律咨询、知识产权保护、技术性贸易措施、产品认证、原产地证明等方面，为中小企业提供指导和帮助，支持中小企业开拓国际市场，加大对东盟国家、区域全面经济伙伴关系协定成员国、共建“一带一路”国家和地区等的市场开拓力度，提高中小企业在国际市场的竞争力", .duty⟩
theorem rule_1d5c2d7c2c8b_38 (e : Evidence) :
    review check_1d5c2d7c2c8b_38 e = finding check_1d5c2d7c2c8b_38.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_38.office check_1d5c2d7c2c8b_38.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_38 e
example : tests check_1d5c2d7c2c8b_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十九条（节选）　县级以上人民政府及其工业和信息化、商务、市场监督管理等有关部门应当支持中小企业自主品牌培育，实施品牌发展战略，引导中小企业开展品牌培育管理体系建设，对符合规定条件的中小企业给予资金等支持。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_39 : Rule :=
  ⟨"县级以上人民政府及其工业和信息化、商务、市场监督管理等有关部门", "支持中小企业自主品牌培育，实施品牌发展战略，引导中小企业开展品牌培育管理体系建设，对符合规定条件的中小企业给予资金等支持", .duty⟩
theorem rule_1d5c2d7c2c8b_39 (e : Evidence) :
    review check_1d5c2d7c2c8b_39 e = finding check_1d5c2d7c2c8b_39.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_39.office check_1d5c2d7c2c8b_39.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_39 e
example : tests check_1d5c2d7c2c8b_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十一条（节选）　县级以上人民政府应当根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_41 : Rule :=
  ⟨"县级以上人民政府", "根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务", .duty⟩
theorem rule_1d5c2d7c2c8b_41 (e : Evidence) :
    review check_1d5c2d7c2c8b_41 e = finding check_1d5c2d7c2c8b_41.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_41.office check_1d5c2d7c2c8b_41.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_41 e
example : tests check_1d5c2d7c2c8b_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十三条（节选）　县级以上人民政府工业和信息化、科技、人力资源社会保障、商务、市场监督管理等有关部门应当按照各自职责有计划地组织中小企业各类人员参加培训，提高企业营销、管理和技术水平。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_43 : Rule :=
  ⟨"县级以上人民政府工业和信息化、科技、人力资源社会保障、商务、市场监督管理等有关部门", "按照各自职责有计划地组织中小企业各类人员参加培训，提高企业营销、管理和技术水平", .duty⟩
theorem rule_1d5c2d7c2c8b_43 (e : Evidence) :
    review check_1d5c2d7c2c8b_43 e = finding check_1d5c2d7c2c8b_43.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_43.office check_1d5c2d7c2c8b_43.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_43 e
example : tests check_1d5c2d7c2c8b_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门应当建立健全中小企业帮扶纾困和风险应对机制。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_44 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全中小企业帮扶纾困和风险应对机制", .duty⟩
theorem rule_1d5c2d7c2c8b_44 (e : Evidence) :
    review check_1d5c2d7c2c8b_44 e = finding check_1d5c2d7c2c8b_44.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_44.office check_1d5c2d7c2c8b_44.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_44 e
example : tests check_1d5c2d7c2c8b_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十七条（节选）　县级以上人民政府应当建立健全中小企业诉求响应处置机制，依托一体化政务服务平台和政务服务便民热线等方式，听取中小企业的问题诉求，对侵害中小企业合法权益的投诉举报及时受理、依法查处、限时办结并及时反馈。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_47 : Rule :=
  ⟨"县级以上人民政府", "建立健全中小企业诉求响应处置机制，依托一体化政务服务平台和政务服务便民热线等方式，听取中小企业的问题诉求，对侵害中小企业合法权益的投诉举报及时受理、依法查处、限时办结并及时反馈", .duty⟩
theorem rule_1d5c2d7c2c8b_47 (e : Evidence) :
    review check_1d5c2d7c2c8b_47 e = finding check_1d5c2d7c2c8b_47.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_47.office check_1d5c2d7c2c8b_47.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_47 e
example : tests check_1d5c2d7c2c8b_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十九条（节选）　司法行政部门应当完善公共法律服务体系，整合法律服务资源，为促进中小企业健康发展提供法律服务。
机构身份与应办事项记录
-/
def check_1d5c2d7c2c8b_49 : Rule :=
  ⟨"司法行政部门", "完善公共法律服务体系，整合法律服务资源，为促进中小企业健康发展提供法律服务", .duty⟩
theorem rule_1d5c2d7c2c8b_49 (e : Evidence) :
    review check_1d5c2d7c2c8b_49 e = finding check_1d5c2d7c2c8b_49.role true ↔ e.sameCase = true ∧
    e.identity check_1d5c2d7c2c8b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5c2d7c2c8b_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5c2d7c2c8b_49.office check_1d5c2d7c2c8b_49.remit = .yes :=
  seen_iff check_1d5c2d7c2c8b_49 e
example : tests check_1d5c2d7c2c8b_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会及其主席团应当维护社会主义法治统一，保证中央政令畅通，保证宪法、法律、法规在本行政区域的实施。
机构身份与应办事项记录
-/
def check_d4a1151fe19d_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团", "维护社会主义法治统一，保证中央政令畅通，保证宪法、法律、法规在本行政区域的实施", .duty⟩
theorem rule_d4a1151fe19d_4 (e : Evidence) :
    review check_d4a1151fe19d_4 e = finding check_d4a1151fe19d_4.role true ↔ e.sameCase = true ∧
    e.identity check_d4a1151fe19d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4a1151fe19d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4a1151fe19d_4.office check_d4a1151fe19d_4.remit = .yes :=
  seen_iff check_d4a1151fe19d_4 e
example : tests check_d4a1151fe19d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十九条（节选）　乡、民族乡、镇人民政府应当将年度民生实事候选项目纳入工作报告，提请本级人民代表大会审议，并提供项目的基本情况。
机构身份与应办事项记录
-/
def check_d4a1151fe19d_19 : Rule :=
  ⟨"乡、民族乡、镇人民政府", "将年度民生实事候选项目纳入工作报告，提请本级人民代表大会审议，并提供项目的基本情况", .duty⟩
theorem rule_d4a1151fe19d_19 (e : Evidence) :
    review check_d4a1151fe19d_19 e = finding check_d4a1151fe19d_19.role true ↔ e.sameCase = true ∧
    e.identity check_d4a1151fe19d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4a1151fe19d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4a1151fe19d_19.office check_d4a1151fe19d_19.remit = .yes :=
  seen_iff check_d4a1151fe19d_19 e
example : tests check_d4a1151fe19d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十条（节选）　乡、民族乡、镇人民代表大会主席团应当配备至少一名专职工作人员。
机构身份与应办事项记录
-/
def check_d4a1151fe19d_30 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团", "配备至少一名专职工作人员", .duty⟩
theorem rule_d4a1151fe19d_30 (e : Evidence) :
    review check_d4a1151fe19d_30 e = finding check_d4a1151fe19d_30.role true ↔ e.sameCase = true ∧
    e.identity check_d4a1151fe19d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4a1151fe19d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4a1151fe19d_30.office check_d4a1151fe19d_30.remit = .yes :=
  seen_iff check_d4a1151fe19d_30 e
example : tests check_d4a1151fe19d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十四条（节选）　县级人民代表大会及其常务委员会应当加强对乡、民族乡、镇人民代表大会及其主席团工作的指导，县级人民代表大会常务委员会每年统筹安排一至两个关系本地区群众切身利益和社会普遍关注的问题，与乡、民族乡、镇人民代表大会联合开展监督或者视察、调研活动。
机构身份与应办事项记录
-/
def check_d4a1151fe19d_34 : Rule :=
  ⟨"县级人民代表大会及其常务委员会", "加强对乡、民族乡、镇人民代表大会及其主席团工作的指导，县级人民代表大会常务委员会每年统筹安排一至两个关系本地区群众切身利益和社会普遍关注的问题，与乡、民族乡、镇人民代表大会联合开展监督或者视察、调研活动", .duty⟩
theorem rule_d4a1151fe19d_34 (e : Evidence) :
    review check_d4a1151fe19d_34 e = finding check_d4a1151fe19d_34.role true ↔ e.sameCase = true ∧
    e.identity check_d4a1151fe19d_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4a1151fe19d_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4a1151fe19d_34.office check_d4a1151fe19d_34.remit = .yes :=
  seen_iff check_d4a1151fe19d_34 e
example : tests check_d4a1151fe19d_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十五条（节选）　乡、民族乡、镇人民代表大会主席团应当加强信息化建设，运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
机构身份与应办事项记录
-/
def check_d4a1151fe19d_35 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团", "加强信息化建设，运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务", .duty⟩
theorem rule_d4a1151fe19d_35 (e : Evidence) :
    review check_d4a1151fe19d_35 e = finding check_d4a1151fe19d_35.role true ↔ e.sameCase = true ∧
    e.identity check_d4a1151fe19d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4a1151fe19d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4a1151fe19d_35.office check_d4a1151fe19d_35.remit = .yes :=
  seen_iff check_d4a1151fe19d_35 e
example : tests check_d4a1151fe19d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五条（节选）　县级以上人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，研究制定政策措施，统筹解决乡村振兴促进工作中的重大问题，建立乡村振兴挂点帮扶制度、考核评价制度、工作年度报告制度和监督检查制度，组织推进乡村振兴战略的实施。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_5 : Rule :=
  ⟨"县级以上人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，研究制定政策措施，统筹解决乡村振兴促进工作中的重大问题，建立乡村振兴挂点帮扶制度、考核评价制度、工作年度报告制度和监督检查制度，组织推进乡村振兴战略的实施", .duty⟩
theorem rule_0abd633ae6c7_5 (e : Evidence) :
    review check_0abd633ae6c7_5 e = finding check_0abd633ae6c7_5.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_5.office check_0abd633ae6c7_5.remit = .yes :=
  seen_iff check_0abd633ae6c7_5 e
example : tests check_0abd633ae6c7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、业务指导、推动落实和监督检查，乡村振兴主管部门负责巩固拓展脱贫攻坚成果、推进实施乡村振兴战略有关具体工作，其他有关部门在各自职责范围内承担乡村振兴促进的有关职责，共同做好乡村振兴促进工作。
机构身份与职责记录
-/
def check_0abd633ae6c7_6 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、业务指导、推动落实和监督检查，乡村振兴主管部门负责巩固拓展脱贫攻坚成果、推进实施乡村振兴战略有关具体工作，其他有关部门在各自职责范围内承担乡村振兴促进的有关职责，共同做好乡村振兴促进工作", .responsible⟩
theorem rule_0abd633ae6c7_6 (e : Evidence) :
    review check_0abd633ae6c7_6 e = finding check_0abd633ae6c7_6.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_6.office check_0abd633ae6c7_6.remit = .yes :=
  seen_iff check_0abd633ae6c7_6 e
example : tests check_0abd633ae6c7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七条（节选）　村（居）民委员会、农村集体经济组织应当在乡镇党委和村党组织的领导下，依法办理本村（居）民委员会公共事务和公益事业，保障村（居）民合法权益，调动村（居）民参与乡村振兴的积极性、主动性、创造性，发挥村（居）民在乡村振兴中的主体作用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_7 : Rule :=
  ⟨"村（居）民委员会、农村集体经济组织", "在乡镇党委和村党组织的领导下，依法办理本村（居）民委员会公共事务和公益事业，保障村（居）民合法权益，调动村（居）民参与乡村振兴的积极性、主动性、创造性，发挥村（居）民在乡村振兴中的主体作用", .duty⟩
theorem rule_0abd633ae6c7_7 (e : Evidence) :
    review check_0abd633ae6c7_7 e = finding check_0abd633ae6c7_7.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_7.office check_0abd633ae6c7_7.remit = .yes :=
  seen_iff check_0abd633ae6c7_7 e
example : tests check_0abd633ae6c7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八条（节选）　设区的市、县（市、区）人民政府应当按照国家和自治区乡村振兴战略规划的总体部署编制本地区乡村振兴规划或者实施方案。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_8 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "按照国家和自治区乡村振兴战略规划的总体部署编制本地区乡村振兴规划或者实施方案", .duty⟩
theorem rule_0abd633ae6c7_8 (e : Evidence) :
    review check_0abd633ae6c7_8 e = finding check_0abd633ae6c7_8.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_8.office check_0abd633ae6c7_8.remit = .yes :=
  seen_iff check_0abd633ae6c7_8 e
example : tests check_0abd633ae6c7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第九条（节选）　各级人民政府应当鼓励、支持和引导人民团体、社会组织、企业事业单位、个人等社会各方面参与和服务乡村振兴，建立政府、市场、社会协同推进的机制。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_9 : Rule :=
  ⟨"各级人民政府", "鼓励、支持和引导人民团体、社会组织、企业事业单位、个人等社会各方面参与和服务乡村振兴，建立政府、市场、社会协同推进的机制", .duty⟩
theorem rule_0abd633ae6c7_9 (e : Evidence) :
    review check_0abd633ae6c7_9 e = finding check_0abd633ae6c7_9.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_9.office check_0abd633ae6c7_9.remit = .yes :=
  seen_iff check_0abd633ae6c7_9 e
example : tests check_0abd633ae6c7_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十一条（节选）　县级以上人民政府应当深化农业供给侧结构性改革，实施特色农业强优工程，统筹布局农产品生产、加工、流通配套建设，构建现代农业产业体系、生产体系、经营体系，引导形成以农民为主体、企业带动和社会参与相结合的乡村产业发展格局，推动农村一二三产业融合发展，持续提高农业创新力、竞争力和全要素生产率。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_11 : Rule :=
  ⟨"县级以上人民政府", "深化农业供给侧结构性改革，实施特色农业强优工程，统筹布局农产品生产、加工、流通配套建设，构建现代农业产业体系、生产体系、经营体系，引导形成以农民为主体、企业带动和社会参与相结合的乡村产业发展格局，推动农村一二三产业融合发展，持续提高农业创新力、竞争力和全要素生产率", .duty⟩
theorem rule_0abd633ae6c7_11 (e : Evidence) :
    review check_0abd633ae6c7_11 e = finding check_0abd633ae6c7_11.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_11.office check_0abd633ae6c7_11.remit = .yes :=
  seen_iff check_0abd633ae6c7_11 e
example : tests check_0abd633ae6c7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十二条（节选）　县级以上人民政府应当健全粮食生产激励和粮食安全保障机制，坚持藏粮于地、藏粮于技，落实粮食安全责任，加强粮食生产考核，稳定播种面积，推广优质高产品种和先进适用技术，加快推进粮食产业转型升级，稳定粮食综合生产能力。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_12 : Rule :=
  ⟨"县级以上人民政府", "健全粮食生产激励和粮食安全保障机制，坚持藏粮于地、藏粮于技，落实粮食安全责任，加强粮食生产考核，稳定播种面积，推广优质高产品种和先进适用技术，加快推进粮食产业转型升级，稳定粮食综合生产能力", .duty⟩
theorem rule_0abd633ae6c7_12 (e : Evidence) :
    review check_0abd633ae6c7_12 e = finding check_0abd633ae6c7_12.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_12.office check_0abd633ae6c7_12.remit = .yes :=
  seen_iff check_0abd633ae6c7_12 e
example : tests check_0abd633ae6c7_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十四条（节选）　各级人民政府应当做好建设、维护与完善农用地水利、田间道路等基础设施的规划或者计划并加强组织实施，持续推进农业基础设施建设，推动农村土地整理和高标准农田建设，完善农用地生产功能，改造中低产农用地，推进农用地科学安全利用，确保耕地质量提高。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_14 : Rule :=
  ⟨"各级人民政府", "做好建设、维护与完善农用地水利、田间道路等基础设施的规划或者计划并加强组织实施，持续推进农业基础设施建设，推动农村土地整理和高标准农田建设，完善农用地生产功能，改造中低产农用地，推进农用地科学安全利用，确保耕地质量提高", .duty⟩
theorem rule_0abd633ae6c7_14 (e : Evidence) :
    review check_0abd633ae6c7_14 e = finding check_0abd633ae6c7_14.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_14.office check_0abd633ae6c7_14.remit = .yes :=
  seen_iff check_0abd633ae6c7_14 e
example : tests check_0abd633ae6c7_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十七条（节选）　县级以上人民政府应当健全农业科技创新体系，深化农业产业技术创新，加强农业科技创新平台建设，制定并实施农业科技创新计划，加强新品种、新技术、新装备、新产品等农业关键技术攻关。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_17 : Rule :=
  ⟨"县级以上人民政府", "健全农业科技创新体系，深化农业产业技术创新，加强农业科技创新平台建设，制定并实施农业科技创新计划，加强新品种、新技术、新装备、新产品等农业关键技术攻关", .duty⟩
theorem rule_0abd633ae6c7_17 (e : Evidence) :
    review check_0abd633ae6c7_17 e = finding check_0abd633ae6c7_17.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_17.office check_0abd633ae6c7_17.remit = .yes :=
  seen_iff check_0abd633ae6c7_17 e
example : tests check_0abd633ae6c7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十八条（节选）　县级以上人民政府应当支持适宜本地特点的农业机械设备研发生产和推广应用，加强农业用地宜机化改造，提高主要农作物生产全程机械化水平以及设施农业、林果业、畜牧业、渔业和农产品初加工的装备水平，扶持全程机械化综合农事服务组织发展，加快建设智慧农机系统，拓展农业机械化精准作业，推动农机农艺融合、机械化信息化智能化融合，提高农业机械化和农机农艺社会化服务水平。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_18 : Rule :=
  ⟨"县级以上人民政府", "支持适宜本地特点的农业机械设备研发生产和推广应用，加强农业用地宜机化改造，提高主要农作物生产全程机械化水平以及设施农业、林果业、畜牧业、渔业和农产品初加工的装备水平，扶持全程机械化综合农事服务组织发展，加快建设智慧农机系统，拓展农业机械化精准作业，推动农机农艺融合、机械化信息化智能化融合，提高农业机械化和农机农艺社会化服务水平", .duty⟩
theorem rule_0abd633ae6c7_18 (e : Evidence) :
    review check_0abd633ae6c7_18 e = finding check_0abd633ae6c7_18.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_18.office check_0abd633ae6c7_18.remit = .yes :=
  seen_iff check_0abd633ae6c7_18 e
example : tests check_0abd633ae6c7_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十九条（节选）　县级以上人民政府应当引导和支持发展智慧农业，推动数字农业工厂、数字农业基地建设，加大传统基础设施的数字化改造，加大涉农信息服务提供力度，加强农民数字素养与技能培训，推进农业生产数字化转型升级。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_19 : Rule :=
  ⟨"县级以上人民政府", "引导和支持发展智慧农业，推动数字农业工厂、数字农业基地建设，加大传统基础设施的数字化改造，加大涉农信息服务提供力度，加强农民数字素养与技能培训，推进农业生产数字化转型升级", .duty⟩
theorem rule_0abd633ae6c7_19 (e : Evidence) :
    review check_0abd633ae6c7_19 e = finding check_0abd633ae6c7_19.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_19.office check_0abd633ae6c7_19.remit = .yes :=
  seen_iff check_0abd633ae6c7_19 e
example : tests check_0abd633ae6c7_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十一条（节选）　各级人民政府应当坚持保护与开发有机结合，整合乡村文化和旅游资源，发展乡村特色文化旅游产业，开发文化遗产旅游产品，做强乡村特色文化旅游品牌，打造乡村特色文化旅游精品，推出民族区域文化特色鲜明、旅游产品差异性明显的乡村旅游和休闲农业发展的新模式、新业态，推动区域文化、农业、旅游、康养、教育、体育等资源融合发展。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_21 : Rule :=
  ⟨"各级人民政府", "坚持保护与开发有机结合，整合乡村文化和旅游资源，发展乡村特色文化旅游产业，开发文化遗产旅游产品，做强乡村特色文化旅游品牌，打造乡村特色文化旅游精品，推出民族区域文化特色鲜明、旅游产品差异性明显的乡村旅游和休闲农业发展的新模式、新业态，推动区域文化、农业、旅游、康养、教育、体育等资源融合发展", .duty⟩
theorem rule_0abd633ae6c7_21 (e : Evidence) :
    review check_0abd633ae6c7_21 e = finding check_0abd633ae6c7_21.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_21.office check_0abd633ae6c7_21.remit = .yes :=
  seen_iff check_0abd633ae6c7_21 e
example : tests check_0abd633ae6c7_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十二条（节选）　沿海县级以上人民政府应当统筹布局现代海洋生态渔业发展空间，推进海洋牧场、人工鱼礁、现代渔业产业园区等建设，加大对渔港和避风锚地等设施建设和管理维护的投入，完善渔港经营和管护机制，推动牧场渔业、设施渔业等新业态科学发展。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_22 : Rule :=
  ⟨"沿海县级以上人民政府", "统筹布局现代海洋生态渔业发展空间，推进海洋牧场、人工鱼礁、现代渔业产业园区等建设，加大对渔港和避风锚地等设施建设和管理维护的投入，完善渔港经营和管护机制，推动牧场渔业、设施渔业等新业态科学发展", .duty⟩
theorem rule_0abd633ae6c7_22 (e : Evidence) :
    review check_0abd633ae6c7_22 e = finding check_0abd633ae6c7_22.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_22.office check_0abd633ae6c7_22.remit = .yes :=
  seen_iff check_0abd633ae6c7_22 e
example : tests check_0abd633ae6c7_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十三条（节选）　县级以上人民政府应当鼓励和支持特色农产品优势区建设标准化生产基地、加工基地、仓储物流基地，推进农产品产地加工发展，加强农产品商品化处理，支持发展适合家庭农场、农民专业合作社经营的农产品加工产业，发展农产品精深加工产业，培育农产品加工龙头企业、规模以上农产品加工企业，推动农产品加工企业向园区聚集、向精深加工发展，推动农产品加工集聚区建设。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_23 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持特色农产品优势区建设标准化生产基地、加工基地、仓储物流基地，推进农产品产地加工发展，加强农产品商品化处理，支持发展适合家庭农场、农民专业合作社经营的农产品加工产业，发展农产品精深加工产业，培育农产品加工龙头企业、规模以上农产品加工企业，推动农产品加工企业向园区聚集、向精深加工发展，推动农产品加工集聚区建设", .duty⟩
theorem rule_0abd633ae6c7_23 (e : Evidence) :
    review check_0abd633ae6c7_23 e = finding check_0abd633ae6c7_23.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_23.office check_0abd633ae6c7_23.remit = .yes :=
  seen_iff check_0abd633ae6c7_23 e
example : tests check_0abd633ae6c7_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十四条（节选）　县级以上人民政府应当建立农产品公共服务平台，加强农产品市场流通体系和冷链物流体系建设，支持农产品主产区冷库建设和田头储藏设施建设，健全农产品流通体系，发展新型流通业态，拓展农产品电子商务销售渠道，加快建设贯通县乡村的电子商务体系和寄递物流体系，培育和壮大乡村电子商务市场和寄递物流服务行业，推动农产品流通企业与新型农业经营主体融合发展，推动农产品销售。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_24 : Rule :=
  ⟨"县级以上人民政府", "建立农产品公共服务平台，加强农产品市场流通体系和冷链物流体系建设，支持农产品主产区冷库建设和田头储藏设施建设，健全农产品流通体系，发展新型流通业态，拓展农产品电子商务销售渠道，加快建设贯通县乡村的电子商务体系和寄递物流体系，培育和壮大乡村电子商务市场和寄递物流服务行业，推动农产品流通企业与新型农业经营主体融合发展，推动农产品销售", .duty⟩
theorem rule_0abd633ae6c7_24 (e : Evidence) :
    review check_0abd633ae6c7_24 e = finding check_0abd633ae6c7_24.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_24.office check_0abd633ae6c7_24.remit = .yes :=
  seen_iff check_0abd633ae6c7_24 e
example : tests check_0abd633ae6c7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当加强农产品标准体系建设，制定农产品分级标准，指导农产品生产者按照标准生产。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强农产品标准体系建设，制定农产品分级标准，指导农产品生产者按照标准生产", .duty⟩
theorem rule_0abd633ae6c7_25 (e : Evidence) :
    review check_0abd633ae6c7_25 e = finding check_0abd633ae6c7_25.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_25.office check_0abd633ae6c7_25.remit = .yes :=
  seen_iff check_0abd633ae6c7_25 e
example : tests check_0abd633ae6c7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十七条（节选）　各级人民政府应当深化供销合作社综合改革，推进供销合作社组织体系和服务机制创新，拓展供销合作社经营服务领域，支持供销合作社加强与农民利益联结，按照合作制原则，采取多种形式吸纳农民和各类新型农业经营主体入社，并完善市场运作机制，强化供销合作社为农服务功能，发挥其为农服务综合性合作经济组织的作用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_27 : Rule :=
  ⟨"各级人民政府", "深化供销合作社综合改革，推进供销合作社组织体系和服务机制创新，拓展供销合作社经营服务领域，支持供销合作社加强与农民利益联结，按照合作制原则，采取多种形式吸纳农民和各类新型农业经营主体入社，并完善市场运作机制，强化供销合作社为农服务功能，发挥其为农服务综合性合作经济组织的作用", .duty⟩
theorem rule_0abd633ae6c7_27 (e : Evidence) :
    review check_0abd633ae6c7_27 e = finding check_0abd633ae6c7_27.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_27.office check_0abd633ae6c7_27.remit = .yes :=
  seen_iff check_0abd633ae6c7_27 e
example : tests check_0abd633ae6c7_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十九条（节选）　沿边县级以上人民政府应当支持边境地区边民、边民互助组、个体工商户、企业开展互市贸易，推进互市贸易进口商品落地加工，通过出口特色优势农产品和高附加值农产品、销售东盟进口特色商品等贸易往来方式，促进边境地区经济贸易发展。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_29 : Rule :=
  ⟨"沿边县级以上人民政府", "支持边境地区边民、边民互助组、个体工商户、企业开展互市贸易，推进互市贸易进口商品落地加工，通过出口特色优势农产品和高附加值农产品、销售东盟进口特色商品等贸易往来方式，促进边境地区经济贸易发展", .duty⟩
theorem rule_0abd633ae6c7_29 (e : Evidence) :
    review check_0abd633ae6c7_29 e = finding check_0abd633ae6c7_29.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_29.office check_0abd633ae6c7_29.remit = .yes :=
  seen_iff check_0abd633ae6c7_29 e
example : tests check_0abd633ae6c7_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十七条（节选）　乡镇人民政府和村（居）民委员会、农村集体经济组织应当为返乡入乡人员和各类人才提供必要的生产生活服务。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_37 : Rule :=
  ⟨"乡镇人民政府和村（居）民委员会、农村集体经济组织", "为返乡入乡人员和各类人才提供必要的生产生活服务", .duty⟩
theorem rule_0abd633ae6c7_37 (e : Evidence) :
    review check_0abd633ae6c7_37 e = finding check_0abd633ae6c7_37.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_37.office check_0abd633ae6c7_37.remit = .yes :=
  seen_iff check_0abd633ae6c7_37 e
example : tests check_0abd633ae6c7_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十八条（节选）　各级人民政府应当坚持以社会主义核心价值观为引领，激发乡村文化创新创造活力，开展新时代文明实践活动，加强农村精神文明建设和农民思想道德建设，培育文明乡风、良好家风、淳朴民风，提升农民精神风貌和乡村社会文明程度。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_38 : Rule :=
  ⟨"各级人民政府", "坚持以社会主义核心价值观为引领，激发乡村文化创新创造活力，开展新时代文明实践活动，加强农村精神文明建设和农民思想道德建设，培育文明乡风、良好家风、淳朴民风，提升农民精神风貌和乡村社会文明程度", .duty⟩
theorem rule_0abd633ae6c7_38 (e : Evidence) :
    review check_0abd633ae6c7_38 e = finding check_0abd633ae6c7_38.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_38.office check_0abd633ae6c7_38.remit = .yes :=
  seen_iff check_0abd633ae6c7_38 e
example : tests check_0abd633ae6c7_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十九条（节选）　各级人民政府应当健全乡村公共文化服务体系，完善公共文化基础设施，推动公共文化资源向乡村倾斜，统筹县级图书馆和文化馆、乡镇综合文化站、农家书屋、乡村文化广场和公共体育设施、乡村公共数字文化等方面建设，推动公共文化资源共享和服务质量提升。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_39 : Rule :=
  ⟨"各级人民政府", "健全乡村公共文化服务体系，完善公共文化基础设施，推动公共文化资源向乡村倾斜，统筹县级图书馆和文化馆、乡镇综合文化站、农家书屋、乡村文化广场和公共体育设施、乡村公共数字文化等方面建设，推动公共文化资源共享和服务质量提升", .duty⟩
theorem rule_0abd633ae6c7_39 (e : Evidence) :
    review check_0abd633ae6c7_39 e = finding check_0abd633ae6c7_39.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_39.office check_0abd633ae6c7_39.remit = .yes :=
  seen_iff check_0abd633ae6c7_39 e
example : tests check_0abd633ae6c7_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十条（节选）　各级人民政府应当发挥村规民约和基层社会组织作用，推进移风易俗，弘扬时代新风，破除陈规陋习，抵制封建迷信，创建文明村镇、文明家庭，引导广大村民崇尚科学文明、健康生活，建设文明乡村。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_40 : Rule :=
  ⟨"各级人民政府", "发挥村规民约和基层社会组织作用，推进移风易俗，弘扬时代新风，破除陈规陋习，抵制封建迷信，创建文明村镇、文明家庭，引导广大村民崇尚科学文明、健康生活，建设文明乡村", .duty⟩
theorem rule_0abd633ae6c7_40 (e : Evidence) :
    review check_0abd633ae6c7_40 e = finding check_0abd633ae6c7_40.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_40.office check_0abd633ae6c7_40.remit = .yes :=
  seen_iff check_0abd633ae6c7_40 e
example : tests check_0abd633ae6c7_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十一条（节选）　乡镇人民政府应当鼓励农村基层群众性自治组织引导村民依法制定村规民约。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_41 : Rule :=
  ⟨"乡镇人民政府", "鼓励农村基层群众性自治组织引导村民依法制定村规民约", .duty⟩
theorem rule_0abd633ae6c7_41 (e : Evidence) :
    review check_0abd633ae6c7_41 e = finding check_0abd633ae6c7_41.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_41.office check_0abd633ae6c7_41.remit = .yes :=
  seen_iff check_0abd633ae6c7_41 e
example : tests check_0abd633ae6c7_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十二条（节选）　各级人民政府应当传承、发展、提升乡村传统文化，挖掘农业文化、少数民族文化的内涵，发挥其在凝聚人心、教育群众、淳化民风等方面的作用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_42 : Rule :=
  ⟨"各级人民政府", "传承、发展、提升乡村传统文化，挖掘农业文化、少数民族文化的内涵，发挥其在凝聚人心、教育群众、淳化民风等方面的作用", .duty⟩
theorem rule_0abd633ae6c7_42 (e : Evidence) :
    review check_0abd633ae6c7_42 e = finding check_0abd633ae6c7_42.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_42.office check_0abd633ae6c7_42.remit = .yes :=
  seen_iff check_0abd633ae6c7_42 e
example : tests check_0abd633ae6c7_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十三条（节选）　各级人民政府应当坚持绿色发展理念，统筹山水林田湖草沙一体化保护和系统治理，加强农村污染防治和生态保护，加快建立健全源头治理和末端治理机制，推行绿色低碳生产生活方式，改善农村人居环境，建设生态宜居美丽乡村。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_43 : Rule :=
  ⟨"各级人民政府", "坚持绿色发展理念，统筹山水林田湖草沙一体化保护和系统治理，加强农村污染防治和生态保护，加快建立健全源头治理和末端治理机制，推行绿色低碳生产生活方式，改善农村人居环境，建设生态宜居美丽乡村", .duty⟩
theorem rule_0abd633ae6c7_43 (e : Evidence) :
    review check_0abd633ae6c7_43 e = finding check_0abd633ae6c7_43.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_43.office check_0abd633ae6c7_43.remit = .yes :=
  seen_iff check_0abd633ae6c7_43 e
example : tests check_0abd633ae6c7_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十七条（节选）　县（市、区）、乡镇人民政府应当组织村民委员会、农村集体经济组织根据人口规模、经济发展等因素，统筹规划村内公共服务设施，按照村民意愿有序开展公共文化体育设施、养老服务设施、无障碍设施、公共照明设施、集贸市场、婚丧节庆场地、公益性墓地等公共服务设施的建设，并建立健全运行管护长效机制。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_47 : Rule :=
  ⟨"县（市、区）、乡镇人民政府", "组织村民委员会、农村集体经济组织根据人口规模、经济发展等因素，统筹规划村内公共服务设施，按照村民意愿有序开展公共文化体育设施、养老服务设施、无障碍设施、公共照明设施、集贸市场、婚丧节庆场地、公益性墓地等公共服务设施的建设，并建立健全运行管护长效机制", .duty⟩
theorem rule_0abd633ae6c7_47 (e : Evidence) :
    review check_0abd633ae6c7_47 e = finding check_0abd633ae6c7_47.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_47.office check_0abd633ae6c7_47.remit = .yes :=
  seen_iff check_0abd633ae6c7_47 e
example : tests check_0abd633ae6c7_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十八条（节选）　各级人民政府应当加强村容村貌整治，推进乡村清洁和绿化行动，开展美丽乡村和美丽庭院建设，美化绿化乡村，综合提升田、水、路、林、村风貌。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_48 : Rule :=
  ⟨"各级人民政府", "加强村容村貌整治，推进乡村清洁和绿化行动，开展美丽乡村和美丽庭院建设，美化绿化乡村，综合提升田、水、路、林、村风貌", .duty⟩
theorem rule_0abd633ae6c7_48 (e : Evidence) :
    review check_0abd633ae6c7_48 e = finding check_0abd633ae6c7_48.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_48.office check_0abd633ae6c7_48.remit = .yes :=
  seen_iff check_0abd633ae6c7_48 e
example : tests check_0abd633ae6c7_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十九条（节选）　各级人民政府应当建立和落实农村住房建设质量安全管理和服务制度。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_49 : Rule :=
  ⟨"各级人民政府", "建立和落实农村住房建设质量安全管理和服务制度", .duty⟩
theorem rule_0abd633ae6c7_49 (e : Evidence) :
    review check_0abd633ae6c7_49 e = finding check_0abd633ae6c7_49.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_49.office check_0abd633ae6c7_49.remit = .yes :=
  seen_iff check_0abd633ae6c7_49 e
example : tests check_0abd633ae6c7_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十条（节选）　各级人民政府应当建立健全乡村生活垃圾分类投放、收集、运输、处置管理制度，统筹建设生活垃圾处理设施、再生资源回收网点、分拣中心等，完善城乡一体的垃圾处理体系，促进生活垃圾减量化处理、资源化利用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_50 : Rule :=
  ⟨"各级人民政府", "建立健全乡村生活垃圾分类投放、收集、运输、处置管理制度，统筹建设生活垃圾处理设施、再生资源回收网点、分拣中心等，完善城乡一体的垃圾处理体系，促进生活垃圾减量化处理、资源化利用", .duty⟩
theorem rule_0abd633ae6c7_50 (e : Evidence) :
    review check_0abd633ae6c7_50 e = finding check_0abd633ae6c7_50.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_50.office check_0abd633ae6c7_50.remit = .yes :=
  seen_iff check_0abd633ae6c7_50 e
example : tests check_0abd633ae6c7_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十一条（节选）　县级以上人民政府应当推动社会治理和服务重心向基层下移，加强乡镇人民政府社会治理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_51 : Rule :=
  ⟨"县级以上人民政府", "推动社会治理和服务重心向基层下移，加强乡镇人民政府社会治理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心", .duty⟩
theorem rule_0abd633ae6c7_51 (e : Evidence) :
    review check_0abd633ae6c7_51 e = finding check_0abd633ae6c7_51.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_51.office check_0abd633ae6c7_51.remit = .yes :=
  seen_iff check_0abd633ae6c7_51 e
example : tests check_0abd633ae6c7_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十三条（节选）　各级人民政府应当规范乡村宅基地审批和乡村建设规划许可管理，严格落实一户一宅或者户有所居规定，依法整治违法违规建房，加强既有房屋整治，健全乡村房屋建设管理长效机制，引导村民按照村庄规划集约建房。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_53 : Rule :=
  ⟨"各级人民政府", "规范乡村宅基地审批和乡村建设规划许可管理，严格落实一户一宅或者户有所居规定，依法整治违法违规建房，加强既有房屋整治，健全乡村房屋建设管理长效机制，引导村民按照村庄规划集约建房", .duty⟩
theorem rule_0abd633ae6c7_53 (e : Evidence) :
    review check_0abd633ae6c7_53 e = finding check_0abd633ae6c7_53.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_53.office check_0abd633ae6c7_53.remit = .yes :=
  seen_iff check_0abd633ae6c7_53 e
example : tests check_0abd633ae6c7_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十四条（节选）　县（市、区）、乡镇人民政府应当加强农村基层群众性自治组织规范化、制度化建设，推广农村基层群众性自治组织依法自治事项清单、依法协助政府工作事项清单制度，完善农村民主选举、民主协商、民主决策、民主管理、民主监督制度，发挥自治章程、村规民约和公序良俗在乡村治理中的作用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_54 : Rule :=
  ⟨"县（市、区）、乡镇人民政府", "加强农村基层群众性自治组织规范化、制度化建设，推广农村基层群众性自治组织依法自治事项清单、依法协助政府工作事项清单制度，完善农村民主选举、民主协商、民主决策、民主管理、民主监督制度，发挥自治章程、村规民约和公序良俗在乡村治理中的作用", .duty⟩
theorem rule_0abd633ae6c7_54 (e : Evidence) :
    review check_0abd633ae6c7_54 e = finding check_0abd633ae6c7_54.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_54.office check_0abd633ae6c7_54.remit = .yes :=
  seen_iff check_0abd633ae6c7_54 e
example : tests check_0abd633ae6c7_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十五条（节选）　各级人民政府应当加大对村级的财政投入力度，深化农村集体产权制度改革，明晰农村集体产权归属，增强集体经济发展活力，构建有效维护农村集体经济组织成员权利的治理体系，维护农民集体成员权利，创新农村集体经济组织形式和运行机制，加强农村集体资产、资金、资源的监督管理，发挥农村集体经济组织在管理集体资产、合理开发集体资源、服务集体成员等方面的作用。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_55 : Rule :=
  ⟨"各级人民政府", "加大对村级的财政投入力度，深化农村集体产权制度改革，明晰农村集体产权归属，增强集体经济发展活力，构建有效维护农村集体经济组织成员权利的治理体系，维护农民集体成员权利，创新农村集体经济组织形式和运行机制，加强农村集体资产、资金、资源的监督管理，发挥农村集体经济组织在管理集体资产、合理开发集体资源、服务集体成员等方面的作用", .duty⟩
theorem rule_0abd633ae6c7_55 (e : Evidence) :
    review check_0abd633ae6c7_55 e = finding check_0abd633ae6c7_55.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_55.office check_0abd633ae6c7_55.remit = .yes :=
  seen_iff check_0abd633ae6c7_55 e
example : tests check_0abd633ae6c7_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十八条（节选）　各级人民政府和村（居）民委员会应当积极推进民族团结进步，铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_58 : Rule :=
  ⟨"各级人民政府和村（居）民委员会", "积极推进民族团结进步，铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", .duty⟩
theorem rule_0abd633ae6c7_58 (e : Evidence) :
    review check_0abd633ae6c7_58 e = finding check_0abd633ae6c7_58.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_58.office check_0abd633ae6c7_58.remit = .yes :=
  seen_iff check_0abd633ae6c7_58 e
example : tests check_0abd633ae6c7_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十条（节选）　县级以上人民政府应当健全城乡融合发展机制，统筹县域城镇和村庄的规划建设，加强县域综合服务能力，发挥乡镇服务农民的功能。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_60 : Rule :=
  ⟨"县级以上人民政府", "健全城乡融合发展机制，统筹县域城镇和村庄的规划建设，加强县域综合服务能力，发挥乡镇服务农民的功能", .duty⟩
theorem rule_0abd633ae6c7_60 (e : Evidence) :
    review check_0abd633ae6c7_60 e = finding check_0abd633ae6c7_60.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_60.office check_0abd633ae6c7_60.remit = .yes :=
  seen_iff check_0abd633ae6c7_60 e
example : tests check_0abd633ae6c7_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十一条（节选）　县级人民政府和乡镇人民政府应当合理确定县域村庄布局和规模，组织结合当地实际依法编制村庄规划，推进村庄规划建设管理全覆盖，并加强村庄规划实施管理，分类有序推进村庄建设。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_61 : Rule :=
  ⟨"县级人民政府和乡镇人民政府", "合理确定县域村庄布局和规模，组织结合当地实际依法编制村庄规划，推进村庄规划建设管理全覆盖，并加强村庄规划实施管理，分类有序推进村庄建设", .duty⟩
theorem rule_0abd633ae6c7_61 (e : Evidence) :
    review check_0abd633ae6c7_61 e = finding check_0abd633ae6c7_61.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_61.office check_0abd633ae6c7_61.remit = .yes :=
  seen_iff check_0abd633ae6c7_61 e
example : tests check_0abd633ae6c7_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十五条（节选）　县级以上人民政府应当建立健全城乡一体的公共就业创业服务体系，推进建设城乡均等的公共就业创业平台，强化各类政策协同，落实就业服务、人才激励、教育培训、资金奖补、金融支持、社会保险、用地保障等就业创业扶持政策，促进乡村居民就业创业、返乡下乡人员创新创业，依法保障就业创业者各项合法权益。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_65 : Rule :=
  ⟨"县级以上人民政府", "建立健全城乡一体的公共就业创业服务体系，推进建设城乡均等的公共就业创业平台，强化各类政策协同，落实就业服务、人才激励、教育培训、资金奖补、金融支持、社会保险、用地保障等就业创业扶持政策，促进乡村居民就业创业、返乡下乡人员创新创业，依法保障就业创业者各项合法权益", .duty⟩
theorem rule_0abd633ae6c7_65 (e : Evidence) :
    review check_0abd633ae6c7_65 e = finding check_0abd633ae6c7_65.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_65.office check_0abd633ae6c7_65.remit = .yes :=
  seen_iff check_0abd633ae6c7_65 e
example : tests check_0abd633ae6c7_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十六条（节选）　县级以上人民政府及其有关部门应当优先发展乡村教育事业，推进城乡教育高质量发展，统筹城乡基础教育学校布局，加强乡村学校建设，推进县域内城乡义务教育一体化，提高乡村义务教育学校标准化建设水平和教育质量，推进城乡义务教育优质均衡发展。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_66 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "优先发展乡村教育事业，推进城乡教育高质量发展，统筹城乡基础教育学校布局，加强乡村学校建设，推进县域内城乡义务教育一体化，提高乡村义务教育学校标准化建设水平和教育质量，推进城乡义务教育优质均衡发展", .duty⟩
theorem rule_0abd633ae6c7_66 (e : Evidence) :
    review check_0abd633ae6c7_66 e = finding check_0abd633ae6c7_66.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_66.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_66.office check_0abd633ae6c7_66.remit = .yes :=
  seen_iff check_0abd633ae6c7_66 e
example : tests check_0abd633ae6c7_66 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十七条（节选）　县级以上人民政府应当逐步建立城乡一体化养老服务体系，统筹规划建设城乡养老服务场所和设施，与城乡基本公共服务、城乡特困人员供养服务等相互配合，形成城乡基本养老服务网络。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_67 : Rule :=
  ⟨"县级以上人民政府", "逐步建立城乡一体化养老服务体系，统筹规划建设城乡养老服务场所和设施，与城乡基本公共服务、城乡特困人员供养服务等相互配合，形成城乡基本养老服务网络", .duty⟩
theorem rule_0abd633ae6c7_67 (e : Evidence) :
    review check_0abd633ae6c7_67 e = finding check_0abd633ae6c7_67.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_67.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_67.office check_0abd633ae6c7_67.remit = .yes :=
  seen_iff check_0abd633ae6c7_67 e
example : tests check_0abd633ae6c7_67 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十八条（节选）　县级以上人民政府及其有关部门应当推进户籍制度改革，全面实行居住证制度，促进在城镇稳定就业和生活的农业转移人口有序实现市民化，保障进城农民各项权利，允许进城落户农民依法、自愿、有偿转让或者退出宅基地使用权、土地承包权、集体收益分配权。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_68 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推进户籍制度改革，全面实行居住证制度，促进在城镇稳定就业和生活的农业转移人口有序实现市民化，保障进城农民各项权利，允许进城落户农民依法、自愿、有偿转让或者退出宅基地使用权、土地承包权、集体收益分配权", .duty⟩
theorem rule_0abd633ae6c7_68 (e : Evidence) :
    review check_0abd633ae6c7_68 e = finding check_0abd633ae6c7_68.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_68.office check_0abd633ae6c7_68.remit = .yes :=
  seen_iff check_0abd633ae6c7_68 e
example : tests check_0abd633ae6c7_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十条（节选）　县级以上人民政府应当建立健全实施乡村振兴战略财政投入保障制度，优先保障财政投入用于乡村振兴，确保公共财政投入持续增加、与乡村振兴目标任务相适应。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_70 : Rule :=
  ⟨"县级以上人民政府", "建立健全实施乡村振兴战略财政投入保障制度，优先保障财政投入用于乡村振兴，确保公共财政投入持续增加、与乡村振兴目标任务相适应", .duty⟩
theorem rule_0abd633ae6c7_70 (e : Evidence) :
    review check_0abd633ae6c7_70 e = finding check_0abd633ae6c7_70.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_70.office check_0abd633ae6c7_70.remit = .yes :=
  seen_iff check_0abd633ae6c7_70 e
example : tests check_0abd633ae6c7_70 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十二条（节选）　县级以上人民政府应当按照国家和自治区有关规定调整土地出让收益城乡分配格局，逐步提高土地出让收益用于农业农村比例，集中用于支持乡村振兴。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_72 : Rule :=
  ⟨"县级以上人民政府", "按照国家和自治区有关规定调整土地出让收益城乡分配格局，逐步提高土地出让收益用于农业农村比例，集中用于支持乡村振兴", .duty⟩
theorem rule_0abd633ae6c7_72 (e : Evidence) :
    review check_0abd633ae6c7_72 e = finding check_0abd633ae6c7_72.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_72.office check_0abd633ae6c7_72.remit = .yes :=
  seen_iff check_0abd633ae6c7_72 e
example : tests check_0abd633ae6c7_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十三条（节选）　县级以上人民政府及其有关部门应当建立健全农村金融服务体系，建立完善金融支持乡村振兴风险分担机制、农村信用信息整合和共享机制、考核评估机制。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_73 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全农村金融服务体系，建立完善金融支持乡村振兴风险分担机制、农村信用信息整合和共享机制、考核评估机制", .duty⟩
theorem rule_0abd633ae6c7_73 (e : Evidence) :
    review check_0abd633ae6c7_73 e = finding check_0abd633ae6c7_73.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_73.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_73.office check_0abd633ae6c7_73.remit = .yes :=
  seen_iff check_0abd633ae6c7_73 e
example : tests check_0abd633ae6c7_73 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十四条（节选）　县级以上人民政府应当采取保费补贴等措施支持农业保险发展。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_74 : Rule :=
  ⟨"县级以上人民政府", "采取保费补贴等措施支持农业保险发展", .duty⟩
theorem rule_0abd633ae6c7_74 (e : Evidence) :
    review check_0abd633ae6c7_74 e = finding check_0abd633ae6c7_74.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_74.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_74.office check_0abd633ae6c7_74.remit = .yes :=
  seen_iff check_0abd633ae6c7_74 e
example : tests check_0abd633ae6c7_74 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十六条（节选）　各级人民政府应当于每年年底前统计下一年度村民住宅建设用地指标需求，编制村民住宅建设用地指标需求计划，并逐级上报。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_76 : Rule :=
  ⟨"各级人民政府", "于每年年底前统计下一年度村民住宅建设用地指标需求，编制村民住宅建设用地指标需求计划，并逐级上报", .duty⟩
theorem rule_0abd633ae6c7_76 (e : Evidence) :
    review check_0abd633ae6c7_76 e = finding check_0abd633ae6c7_76.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_76.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_76.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_76.office check_0abd633ae6c7_76.remit = .yes :=
  seen_iff check_0abd633ae6c7_76 e
example : tests check_0abd633ae6c7_76 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十九条（节选）　各级人民政府主要负责人应当将推进乡村振兴战略实绩列入年终述职内容。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_79 : Rule :=
  ⟨"各级人民政府主要负责人", "将推进乡村振兴战略实绩列入年终述职内容", .duty⟩
theorem rule_0abd633ae6c7_79 (e : Evidence) :
    review check_0abd633ae6c7_79 e = finding check_0abd633ae6c7_79.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_79.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_79.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_79.office check_0abd633ae6c7_79.remit = .yes :=
  seen_iff check_0abd633ae6c7_79 e
example : tests check_0abd633ae6c7_79 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十条（节选）　县级以上人民代表大会常务委员会应当定期通过听取和审议专项工作报告、开展执法检查、询问、质询等方式，对乡村振兴促进工作进行监督。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_80 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "定期通过听取和审议专项工作报告、开展执法检查、询问、质询等方式，对乡村振兴促进工作进行监督", .duty⟩
theorem rule_0abd633ae6c7_80 (e : Evidence) :
    review check_0abd633ae6c7_80 e = finding check_0abd633ae6c7_80.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_80.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_80.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_80.office check_0abd633ae6c7_80.remit = .yes :=
  seen_iff check_0abd633ae6c7_80 e
example : tests check_0abd633ae6c7_80 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十二条（节选）　县级以上人民政府发展改革、财政、农业农村、审计等部门应当按照各自职责对农业农村投入优先保障机制的落实情况、乡村振兴资金使用情况以及项目实施情况、防灾减灾救灾资金使用情况及其绩效等进行监督检查，对发现的问题依法予以处理。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_82 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、农业农村、审计等部门", "按照各自职责对农业农村投入优先保障机制的落实情况、乡村振兴资金使用情况以及项目实施情况、防灾减灾救灾资金使用情况及其绩效等进行监督检查，对发现的问题依法予以处理", .duty⟩
theorem rule_0abd633ae6c7_82 (e : Evidence) :
    review check_0abd633ae6c7_82 e = finding check_0abd633ae6c7_82.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_82.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_82.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_82.office check_0abd633ae6c7_82.remit = .yes :=
  seen_iff check_0abd633ae6c7_82 e
example : tests check_0abd633ae6c7_82 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十三条（节选）　县级以上人民政府应当对本行政区域内乡村振兴战略实施情况进行评估。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_83 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内乡村振兴战略实施情况进行评估", .duty⟩
theorem rule_0abd633ae6c7_83 (e : Evidence) :
    review check_0abd633ae6c7_83 e = finding check_0abd633ae6c7_83.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_83.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_83.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_83.office check_0abd633ae6c7_83.remit = .yes :=
  seen_iff check_0abd633ae6c7_83 e
example : tests check_0abd633ae6c7_83 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三条（节选）　县级以上人民政府应当根据本地农村经济社会发展水平制定县域乡村建设规划，科学安排县域乡村布局、资源利用、设施配置和村庄整治。
机构身份与应办事项记录
-/
def check_0506156c8070_3 : Rule :=
  ⟨"县级以上人民政府", "根据本地农村经济社会发展水平制定县域乡村建设规划，科学安排县域乡村布局、资源利用、设施配置和村庄整治", .duty⟩
theorem rule_0506156c8070_3 (e : Evidence) :
    review check_0506156c8070_3 e = finding check_0506156c8070_3.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_3.office check_0506156c8070_3.remit = .yes :=
  seen_iff check_0506156c8070_3 e
example : tests check_0506156c8070_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五条（节选）　县级以上人民政府应当加强对乡村规划建设管理工作的组织领导，将乡村规划制定和实施、乡村建设管理等经费纳入本级预算，并制定引导、促进乡村规划制定、实施以及推进乡村建设的具体措施。
机构身份与应办事项记录
-/
def check_0506156c8070_5 : Rule :=
  ⟨"县级以上人民政府", "加强对乡村规划建设管理工作的组织领导，将乡村规划制定和实施、乡村建设管理等经费纳入本级预算，并制定引导、促进乡村规划制定、实施以及推进乡村建设的具体措施", .duty⟩
theorem rule_0506156c8070_5 (e : Evidence) :
    review check_0506156c8070_5 e = finding check_0506156c8070_5.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_5.office check_0506156c8070_5.remit = .yes :=
  seen_iff check_0506156c8070_5 e
example : tests check_0506156c8070_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六条（节选）　县级以上人民政府城乡规划、建设主管部门负责本行政区域内乡村的规划、建设和管理工作。
机构身份与职责记录
-/
def check_0506156c8070_6 : Rule :=
  ⟨"县级以上人民政府城乡规划、建设主管部门", "本行政区域内乡村的规划、建设和管理工作", .responsible⟩
theorem rule_0506156c8070_6 (e : Evidence) :
    review check_0506156c8070_6 e = finding check_0506156c8070_6.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_6.office check_0506156c8070_6.remit = .yes :=
  seen_iff check_0506156c8070_6 e
example : tests check_0506156c8070_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第八条（节选）　村民委员会应当确定乡村规划建设管理人员，协助做好乡村规划建设管理工作。
机构身份与应办事项记录
-/
def check_0506156c8070_8 : Rule :=
  ⟨"村民委员会", "确定乡村规划建设管理人员，协助做好乡村规划建设管理工作", .duty⟩
theorem rule_0506156c8070_8 (e : Evidence) :
    review check_0506156c8070_8 e = finding check_0506156c8070_8.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_8.office check_0506156c8070_8.remit = .yes :=
  seen_iff check_0506156c8070_8 e
example : tests check_0506156c8070_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第九条（节选）　各级人民政府以及城乡规划、建设、广播电视等有关主管部门应当加强乡村规划建设管理的宣传教育，增强村民参与规划编制、服从规划管理的意识。
机构身份与应办事项记录
-/
def check_0506156c8070_9 : Rule :=
  ⟨"各级人民政府以及城乡规划、建设、广播电视等有关主管部门", "加强乡村规划建设管理的宣传教育，增强村民参与规划编制、服从规划管理的意识", .duty⟩
theorem rule_0506156c8070_9 (e : Evidence) :
    review check_0506156c8070_9 e = finding check_0506156c8070_9.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_9.office check_0506156c8070_9.remit = .yes :=
  seen_iff check_0506156c8070_9 e
example : tests check_0506156c8070_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十五条（节选）　县级人民政府城乡规划主管部门可以委托乡（镇）人民政府核发乡村建设规划许可证。
机构身份与可选事项记录
-/
def check_0506156c8070_25 : Rule :=
  ⟨"县级人民政府城乡规划主管部门", "委托乡（镇）人民政府核发乡村建设规划许可证", .permission⟩
theorem rule_0506156c8070_25 (e : Evidence) :
    review check_0506156c8070_25 e = finding check_0506156c8070_25.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_25.office check_0506156c8070_25.remit = .yes :=
  seen_iff check_0506156c8070_25 e
example : tests check_0506156c8070_25 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十七条（节选）　城乡规划主管部门、乡（镇）人民政府应当将乡村建设规划许可证核发的情况在村务公开栏等场所公开，接受村民监督。
机构身份与应办事项记录
-/
def check_0506156c8070_27 : Rule :=
  ⟨"城乡规划主管部门、乡（镇）人民政府", "将乡村建设规划许可证核发的情况在村务公开栏等场所公开，接受村民监督", .duty⟩
theorem rule_0506156c8070_27 (e : Evidence) :
    review check_0506156c8070_27 e = finding check_0506156c8070_27.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_27.office check_0506156c8070_27.remit = .yes :=
  seen_iff check_0506156c8070_27 e
example : tests check_0506156c8070_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
