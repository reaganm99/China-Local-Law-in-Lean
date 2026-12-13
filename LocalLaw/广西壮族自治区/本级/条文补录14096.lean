import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十七条（节选）　县级以上人民政府住房城乡建设主管部门应当为农村居民建房采取节能措施提供技术支持。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_17 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "为农村居民建房采取节能措施提供技术支持", .duty⟩
theorem rule_bc71b5b9cbe7_17 (e : Evidence) :
    review check_bc71b5b9cbe7_17 e = finding check_bc71b5b9cbe7_17.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_17.office check_bc71b5b9cbe7_17.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_17 e
example : tests check_bc71b5b9cbe7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十九条（节选）　县级以上人民政府住房城乡建设主管部门应当会同有关部门按照国家和自治区有关规定，针对不符合民用建筑节能强制性标准的既有建筑的围护结构、供热系统、采暖制冷系统、照明设备和热水供应设施等组织开展节能改造。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_19 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "会同有关部门按照国家和自治区有关规定，针对不符合民用建筑节能强制性标准的既有建筑的围护结构、供热系统、采暖制冷系统、照明设备和热水供应设施等组织开展节能改造", .duty⟩
theorem rule_bc71b5b9cbe7_19 (e : Evidence) :
    review check_bc71b5b9cbe7_19 e = finding check_bc71b5b9cbe7_19.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_19.office check_bc71b5b9cbe7_19.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_19 e
example : tests check_bc71b5b9cbe7_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十二条（节选）　县级以上人民政府住房城乡建设主管部门应当会同有关部门，对本行政区域内国家机关办公建筑和大型公共建筑能耗情况进行调查统计和评价分析。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_22 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "会同有关部门，对本行政区域内国家机关办公建筑和大型公共建筑能耗情况进行调查统计和评价分析", .duty⟩
theorem rule_bc71b5b9cbe7_22 (e : Evidence) :
    review check_bc71b5b9cbe7_22 e = finding check_bc71b5b9cbe7_22.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_22.office check_bc71b5b9cbe7_22.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_22 e
example : tests check_bc71b5b9cbe7_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十四条（节选）　县级以上人民政府住房城乡建设主管部门应当建立建筑能源审计制度。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_24 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "建立建筑能源审计制度", .duty⟩
theorem rule_bc71b5b9cbe7_24 (e : Evidence) :
    review check_bc71b5b9cbe7_24 e = finding check_bc71b5b9cbe7_24.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_24.office check_bc71b5b9cbe7_24.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_24 e
example : tests check_bc71b5b9cbe7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十六条（节选）　县级以上人民政府应当推广应用绿色循环低碳技术，构建绿色建筑体系，发展节能、节地、节水、节材和环保的绿色建筑。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_26 : Rule :=
  ⟨"县级以上人民政府", "推广应用绿色循环低碳技术，构建绿色建筑体系，发展节能、节地、节水、节材和环保的绿色建筑", .duty⟩
theorem rule_bc71b5b9cbe7_26 (e : Evidence) :
    review check_bc71b5b9cbe7_26 e = finding check_bc71b5b9cbe7_26.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_26.office check_bc71b5b9cbe7_26.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_26 e
example : tests check_bc71b5b9cbe7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十八条（节选）　绿色建筑项目的建设、规划、勘察、设计、施工图审查、施工、监理等单位应当执行绿色建筑相关标准，确保绿色建筑质量。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_28 : Rule :=
  ⟨"绿色建筑项目的建设、规划、勘察、设计、施工图审查、施工、监理等单位", "执行绿色建筑相关标准，确保绿色建筑质量", .duty⟩
theorem rule_bc71b5b9cbe7_28 (e : Evidence) :
    review check_bc71b5b9cbe7_28 e = finding check_bc71b5b9cbe7_28.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_28.office check_bc71b5b9cbe7_28.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_28 e
example : tests check_bc71b5b9cbe7_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十三条（节选）　县级以上人民政府应当鼓励和扶持在新建建筑和既有建筑节能改造中采用太阳能、空气能、浅层地能等可再生能源。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_33 : Rule :=
  ⟨"县级以上人民政府", "鼓励和扶持在新建建筑和既有建筑节能改造中采用太阳能、空气能、浅层地能等可再生能源", .duty⟩
theorem rule_bc71b5b9cbe7_33 (e : Evidence) :
    review check_bc71b5b9cbe7_33 e = finding check_bc71b5b9cbe7_33.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_33.office check_bc71b5b9cbe7_33.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_33 e
example : tests check_bc71b5b9cbe7_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第四条（节选）　县级以上人民政府应当根据当地经济和社会发展的需要发展地方气象事业，把地方气象事业纳入本级国民经济和社会发展计划。
机构身份与应办事项记录
-/
def check_9444dac13ef7_4 : Rule :=
  ⟨"县级以上人民政府", "根据当地经济和社会发展的需要发展地方气象事业，把地方气象事业纳入本级国民经济和社会发展计划", .duty⟩
theorem rule_9444dac13ef7_4 (e : Evidence) :
    review check_9444dac13ef7_4 e = finding check_9444dac13ef7_4.role true ↔ e.sameCase = true ∧
    e.identity check_9444dac13ef7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9444dac13ef7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9444dac13ef7_4.office check_9444dac13ef7_4.remit = .yes :=
  seen_iff check_9444dac13ef7_4 e
example : tests check_9444dac13ef7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第七条（节选）　县级以上人民政府应当依法保护气象探测环境，将气象探测环境保护范围纳入城市规划、村庄和集镇规划。
机构身份与应办事项记录
-/
def check_9444dac13ef7_7 : Rule :=
  ⟨"县级以上人民政府", "依法保护气象探测环境，将气象探测环境保护范围纳入城市规划、村庄和集镇规划", .duty⟩
theorem rule_9444dac13ef7_7 (e : Evidence) :
    review check_9444dac13ef7_7 e = finding check_9444dac13ef7_7.role true ↔ e.sameCase = true ∧
    e.identity check_9444dac13ef7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9444dac13ef7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9444dac13ef7_7.office check_9444dac13ef7_7.remit = .yes :=
  seen_iff check_9444dac13ef7_7 e
example : tests check_9444dac13ef7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第八条（节选）　规划、建设、国土资源和发展改革等部门应当按照国家规定的气象探测环境保护范围的标准，审批建设项目和建设用地。
机构身份与应办事项记录
-/
def check_9444dac13ef7_8 : Rule :=
  ⟨"规划、建设、国土资源和发展改革等部门", "按照国家规定的气象探测环境保护范围的标准，审批建设项目和建设用地", .duty⟩
theorem rule_9444dac13ef7_8 (e : Evidence) :
    review check_9444dac13ef7_8 e = finding check_9444dac13ef7_8.role true ↔ e.sameCase = true ∧
    e.identity check_9444dac13ef7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9444dac13ef7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9444dac13ef7_8.office check_9444dac13ef7_8.remit = .yes :=
  seen_iff check_9444dac13ef7_8 e
example : tests check_9444dac13ef7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十六条（节选）　县级以上气象主管机构应当组织对城市规划、重点建设工程、重大区域性经济开发项目，以及大型太阳能、风能等涉及气候资源开发利用的项目，进行气候条件可行性论证。
机构身份与应办事项记录
-/
def check_9444dac13ef7_26 : Rule :=
  ⟨"县级以上气象主管机构", "组织对城市规划、重点建设工程、重大区域性经济开发项目，以及大型太阳能、风能等涉及气候资源开发利用的项目，进行气候条件可行性论证", .duty⟩
theorem rule_9444dac13ef7_26 (e : Evidence) :
    review check_9444dac13ef7_26 e = finding check_9444dac13ef7_26.role true ↔ e.sameCase = true ∧
    e.identity check_9444dac13ef7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9444dac13ef7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9444dac13ef7_26.office check_9444dac13ef7_26.remit = .yes :=
  seen_iff check_9444dac13ef7_26 e
example : tests check_9444dac13ef7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十六条（节选）　县级以上气象主管机构应当组织对城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
机构身份与应办事项记录
-/
def check_9f0c7729a1d4_16 : Rule :=
  ⟨"县级以上气象主管机构", "组织对城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证", .duty⟩
theorem rule_9f0c7729a1d4_16 (e : Evidence) :
    review check_9f0c7729a1d4_16 e = finding check_9f0c7729a1d4_16.role true ↔ e.sameCase = true ∧
    e.identity check_9f0c7729a1d4_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9f0c7729a1d4_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9f0c7729a1d4_16.office check_9f0c7729a1d4_16.remit = .yes :=
  seen_iff check_9f0c7729a1d4_16 e
example : tests check_9f0c7729a1d4_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十条（节选）　气象主管机构应当为发展金融气象服务提供必要的技术支持。
机构身份与应办事项记录
-/
def check_9f0c7729a1d4_20 : Rule :=
  ⟨"气象主管机构", "为发展金融气象服务提供必要的技术支持", .duty⟩
theorem rule_9f0c7729a1d4_20 (e : Evidence) :
    review check_9f0c7729a1d4_20 e = finding check_9f0c7729a1d4_20.role true ↔ e.sameCase = true ∧
    e.identity check_9f0c7729a1d4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9f0c7729a1d4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9f0c7729a1d4_20.office check_9f0c7729a1d4_20.remit = .yes :=
  seen_iff check_9f0c7729a1d4_20 e
example : tests check_9f0c7729a1d4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三条（节选）　县级以上人民政府应当将水利工程建设、运行、管理和维护纳入本行政区域国民经济和社会发展规划，加大公共财政对水利工程的投入，建立以公共财政为主的投入稳定增长机制，保障水利工程的安全和正常运行。
机构身份与应办事项记录
-/
def check_2a70b631d5a6_3 : Rule :=
  ⟨"县级以上人民政府", "将水利工程建设、运行、管理和维护纳入本行政区域国民经济和社会发展规划，加大公共财政对水利工程的投入，建立以公共财政为主的投入稳定增长机制，保障水利工程的安全和正常运行", .duty⟩
theorem rule_2a70b631d5a6_3 (e : Evidence) :
    review check_2a70b631d5a6_3 e = finding check_2a70b631d5a6_3.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_3.office check_2a70b631d5a6_3.remit = .yes :=
  seen_iff check_2a70b631d5a6_3 e
example : tests check_2a70b631d5a6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第四条（节选）　县级以上人民政府应当采取多种形式，鼓励和吸引社会资金参与水利建设，引导和组织农民筹资投劳兴建、管理、维护小型农村水利工程，调动农民兴修水利的积极性。
机构身份与应办事项记录
-/
def check_2a70b631d5a6_4 : Rule :=
  ⟨"县级以上人民政府", "采取多种形式，鼓励和吸引社会资金参与水利建设，引导和组织农民筹资投劳兴建、管理、维护小型农村水利工程，调动农民兴修水利的积极性", .duty⟩
theorem rule_2a70b631d5a6_4 (e : Evidence) :
    review check_2a70b631d5a6_4 e = finding check_2a70b631d5a6_4.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_4.office check_2a70b631d5a6_4.remit = .yes :=
  seen_iff check_2a70b631d5a6_4 e
example : tests check_2a70b631d5a6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水利工程监督、管理和指导工作。
机构身份与职责记录
-/
def check_2a70b631d5a6_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域内水利工程监督、管理和指导工作", .responsible⟩
theorem rule_2a70b631d5a6_5 (e : Evidence) :
    review check_2a70b631d5a6_5 e = finding check_2a70b631d5a6_5.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_5.office check_2a70b631d5a6_5.remit = .yes :=
  seen_iff check_2a70b631d5a6_5 e
example : tests check_2a70b631d5a6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第六条（节选）　水行政主管部门应当加强对水利工程的技术服务，公开服务电话，完善服务措施，提高服务水平。
机构身份与应办事项记录
-/
def check_2a70b631d5a6_6 : Rule :=
  ⟨"水行政主管部门", "加强对水利工程的技术服务，公开服务电话，完善服务措施，提高服务水平", .duty⟩
theorem rule_2a70b631d5a6_6 (e : Evidence) :
    review check_2a70b631d5a6_6 e = finding check_2a70b631d5a6_6.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_6.office check_2a70b631d5a6_6.remit = .yes :=
  seen_iff check_2a70b631d5a6_6 e
example : tests check_2a70b631d5a6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十三条（节选）　水行政主管部门应当建立施工、监理、设备供应、招标代理等单位的信用档案，并进行动态管理。
机构身份与应办事项记录
-/
def check_2a70b631d5a6_13 : Rule :=
  ⟨"水行政主管部门", "建立施工、监理、设备供应、招标代理等单位的信用档案，并进行动态管理", .duty⟩
theorem rule_2a70b631d5a6_13 (e : Evidence) :
    review check_2a70b631d5a6_13 e = finding check_2a70b631d5a6_13.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_13.office check_2a70b631d5a6_13.remit = .yes :=
  seen_iff check_2a70b631d5a6_13 e
example : tests check_2a70b631d5a6_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十七条（节选）　水利工程管理单位应当按照有关规定配备相应的专业技术人员。
机构身份与应办事项记录
-/
def check_2a70b631d5a6_17 : Rule :=
  ⟨"水利工程管理单位", "按照有关规定配备相应的专业技术人员", .duty⟩
theorem rule_2a70b631d5a6_17 (e : Evidence) :
    review check_2a70b631d5a6_17 e = finding check_2a70b631d5a6_17.role true ↔ e.sameCase = true ∧
    e.identity check_2a70b631d5a6_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a70b631d5a6_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a70b631d5a6_17.office check_2a70b631d5a6_17.remit = .yes :=
  seen_iff check_2a70b631d5a6_17 e
example : tests check_2a70b631d5a6_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三条（节选）　县级以上人民政府应当加强对水文工作的领导，将水文事业纳入本级国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_11b53b821def_3 : Rule :=
  ⟨"县级以上人民政府", "加强对水文工作的领导，将水文事业纳入本级国民经济和社会发展规划", .duty⟩
theorem rule_11b53b821def_3 (e : Evidence) :
    review check_11b53b821def_3 e = finding check_11b53b821def_3.role true ↔ e.sameCase = true ∧
    e.identity check_11b53b821def_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b53b821def_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b53b821def_3.office check_11b53b821def_3.remit = .yes :=
  seen_iff check_11b53b821def_3 e
example : tests check_11b53b821def_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第五条（节选）　县级以上人民政府应当将水文事业所需经费纳入本级财政预算，并从有关专项经费中安排相应的比例用于水文测报和水文基础设施建设，以充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用。
机构身份与应办事项记录
-/
def check_11b53b821def_5 : Rule :=
  ⟨"县级以上人民政府", "将水文事业所需经费纳入本级财政预算，并从有关专项经费中安排相应的比例用于水文测报和水文基础设施建设，以充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用", .duty⟩
theorem rule_11b53b821def_5 (e : Evidence) :
    review check_11b53b821def_5 e = finding check_11b53b821def_5.role true ↔ e.sameCase = true ∧
    e.identity check_11b53b821def_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b53b821def_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b53b821def_5.office check_11b53b821def_5.remit = .yes :=
  seen_iff check_11b53b821def_5 e
example : tests check_11b53b821def_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第六条（节选）　县级以上人民政府水行政主管部门应当加强对具有历史文化价值的水文测站及其水文资料的保护与利用，加强水文文化宣传和水文科学知识普及工作。
机构身份与应办事项记录
-/
def check_11b53b821def_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "加强对具有历史文化价值的水文测站及其水文资料的保护与利用，加强水文文化宣传和水文科学知识普及工作", .duty⟩
theorem rule_11b53b821def_6 (e : Evidence) :
    review check_11b53b821def_6 e = finding check_11b53b821def_6.role true ↔ e.sameCase = true ∧
    e.identity check_11b53b821def_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b53b821def_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b53b821def_6.office check_11b53b821def_6.remit = .yes :=
  seen_iff check_11b53b821def_6 e
example : tests check_11b53b821def_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第八条（节选）　设区的市人民政府水行政主管部门应当根据自治区水文事业发展规划和地方国民经济发展需要，组织编制本行政区域水文事业发展规划，报本级人民政府批准实施，并报自治区人民政府水行政主管部门备案。
机构身份与应办事项记录
-/
def check_11b53b821def_8 : Rule :=
  ⟨"设区的市人民政府水行政主管部门", "根据自治区水文事业发展规划和地方国民经济发展需要，组织编制本行政区域水文事业发展规划，报本级人民政府批准实施，并报自治区人民政府水行政主管部门备案", .duty⟩
theorem rule_11b53b821def_8 (e : Evidence) :
    review check_11b53b821def_8 e = finding check_11b53b821def_8.role true ↔ e.sameCase = true ∧
    e.identity check_11b53b821def_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b53b821def_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b53b821def_8.office check_11b53b821def_8.remit = .yes :=
  seen_iff check_11b53b821def_8 e
example : tests check_11b53b821def_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十四条（节选）　取用水单位应当按照水资源管理和节约用水的要求，定期组织实施水平衡测试工作，并由测试单位出具相应的测试报告。
机构身份与应办事项记录
-/
def check_11b53b821def_24 : Rule :=
  ⟨"取用水单位", "按照水资源管理和节约用水的要求，定期组织实施水平衡测试工作，并由测试单位出具相应的测试报告", .duty⟩
theorem rule_11b53b821def_24 (e : Evidence) :
    review check_11b53b821def_24 e = finding check_11b53b821def_24.role true ↔ e.sameCase = true ∧
    e.identity check_11b53b821def_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b53b821def_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b53b821def_24.office check_11b53b821def_24.remit = .yes :=
  seen_iff check_11b53b821def_24 e
example : tests check_11b53b821def_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第四条（节选）　县级以上人民政府应当加强对水能资源的管理，保障水能资源科学、有序开发利用，保证水资源及生态环境安全。
机构身份与应办事项记录
-/
def check_dcc5af0d7460_4 : Rule :=
  ⟨"县级以上人民政府", "加强对水能资源的管理，保障水能资源科学、有序开发利用，保证水资源及生态环境安全", .duty⟩
theorem rule_dcc5af0d7460_4 (e : Evidence) :
    review check_dcc5af0d7460_4 e = finding check_dcc5af0d7460_4.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_4.office check_dcc5af0d7460_4.remit = .yes :=
  seen_iff check_dcc5af0d7460_4 e
example : tests check_dcc5af0d7460_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水能资源开发利用的管理工作，其所属的水能资源管理机构负责水能资源开发利用的具体管理工作。
机构身份与职责记录
-/
def check_dcc5af0d7460_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域内水能资源开发利用的管理工作，其所属的水能资源管理机构负责水能资源开发利用的具体管理工作", .responsible⟩
theorem rule_dcc5af0d7460_5 (e : Evidence) :
    review check_dcc5af0d7460_5 e = finding check_dcc5af0d7460_5.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_5.office check_dcc5af0d7460_5.remit = .yes :=
  seen_iff check_dcc5af0d7460_5 e
example : tests check_dcc5af0d7460_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门应当按照管理权限对申请水能资源开发利用的项目是否符合水能资源开发利用规划依法进行审查并签署意见。
机构身份与应办事项记录
-/
def check_dcc5af0d7460_11 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "按照管理权限对申请水能资源开发利用的项目是否符合水能资源开发利用规划依法进行审查并签署意见", .duty⟩
theorem rule_dcc5af0d7460_11 (e : Evidence) :
    review check_dcc5af0d7460_11 e = finding check_dcc5af0d7460_11.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_11.office check_dcc5af0d7460_11.remit = .yes :=
  seen_iff check_dcc5af0d7460_11 e
example : tests check_dcc5af0d7460_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十三条（节选）　县级以上人民政府水行政主管部门和生态环境、农业农村、林业、交通运输等有关部门应当按照各自职责，加强对所在地水能资源开发利用项目的水环境影响的动态监督管理，维护水能资源开发利用和防洪、供水、灌溉、航运、渔业以及生态环境的安全。
机构身份与应办事项记录
-/
def check_dcc5af0d7460_23 : Rule :=
  ⟨"县级以上人民政府水行政主管部门和生态环境、农业农村、林业、交通运输等有关部门", "按照各自职责，加强对所在地水能资源开发利用项目的水环境影响的动态监督管理，维护水能资源开发利用和防洪、供水、灌溉、航运、渔业以及生态环境的安全", .duty⟩
theorem rule_dcc5af0d7460_23 (e : Evidence) :
    review check_dcc5af0d7460_23 e = finding check_dcc5af0d7460_23.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_23.office check_dcc5af0d7460_23.remit = .yes :=
  seen_iff check_dcc5af0d7460_23 e
example : tests check_dcc5af0d7460_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十八条（节选）　电网企业应当全额收购其电网覆盖范围内水能资源开发利用项目并网发电的上网电量。
机构身份与应办事项记录
-/
def check_dcc5af0d7460_28 : Rule :=
  ⟨"电网企业", "全额收购其电网覆盖范围内水能资源开发利用项目并网发电的上网电量", .duty⟩
theorem rule_dcc5af0d7460_28 (e : Evidence) :
    review check_dcc5af0d7460_28 e = finding check_dcc5af0d7460_28.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_28.office check_dcc5af0d7460_28.remit = .yes :=
  seen_iff check_dcc5af0d7460_28 e
example : tests check_dcc5af0d7460_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十九条（节选）　县级以上人民政府价格主管部门应当按照合理补偿成本、合理确定收益、依法计入税金、坚持公平负担、促进电力建设的原则，制定水能资源开发利用项目上网电价。
机构身份与应办事项记录
-/
def check_dcc5af0d7460_29 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "按照合理补偿成本、合理确定收益、依法计入税金、坚持公平负担、促进电力建设的原则，制定水能资源开发利用项目上网电价", .duty⟩
theorem rule_dcc5af0d7460_29 (e : Evidence) :
    review check_dcc5af0d7460_29 e = finding check_dcc5af0d7460_29.role true ↔ e.sameCase = true ∧
    e.identity check_dcc5af0d7460_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc5af0d7460_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc5af0d7460_29.office check_dcc5af0d7460_29.remit = .yes :=
  seen_iff check_dcc5af0d7460_29 e
example : tests check_dcc5af0d7460_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第四条（节选）　县级以上人民政府及其有关部门应当采取有效措施，构建多式联运体系，促进江海直达运输、铁水联运和江海河联运等多式联运发展。
机构身份与应办事项记录
-/
def check_df6a4cf76645_4 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取有效措施，构建多式联运体系，促进江海直达运输、铁水联运和江海河联运等多式联运发展", .duty⟩
theorem rule_df6a4cf76645_4 (e : Evidence) :
    review check_df6a4cf76645_4 e = finding check_df6a4cf76645_4.role true ↔ e.sameCase = true ∧
    e.identity check_df6a4cf76645_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df6a4cf76645_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df6a4cf76645_4.office check_df6a4cf76645_4.remit = .yes :=
  seen_iff check_df6a4cf76645_4 e
example : tests check_df6a4cf76645_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第五条（节选）　县级以上人民政府应当根据水路交通运输发展需要和国家有关规定，推进船型标准化，推广应用符合环保和节能要求的绿色船舶。
机构身份与应办事项记录
-/
def check_df6a4cf76645_5 : Rule :=
  ⟨"县级以上人民政府", "根据水路交通运输发展需要和国家有关规定，推进船型标准化，推广应用符合环保和节能要求的绿色船舶", .duty⟩
theorem rule_df6a4cf76645_5 (e : Evidence) :
    review check_df6a4cf76645_5 e = finding check_df6a4cf76645_5.role true ↔ e.sameCase = true ∧
    e.identity check_df6a4cf76645_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df6a4cf76645_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df6a4cf76645_5.office check_df6a4cf76645_5.remit = .yes :=
  seen_iff check_df6a4cf76645_5 e
example : tests check_df6a4cf76645_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门应当做好水路运输市场统计和调查分析工作，定期向社会公布水路运输市场运力供需信息。
机构身份与应办事项记录
-/
def check_df6a4cf76645_6 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "做好水路运输市场统计和调查分析工作，定期向社会公布水路运输市场运力供需信息", .duty⟩
theorem rule_df6a4cf76645_6 (e : Evidence) :
    review check_df6a4cf76645_6 e = finding check_df6a4cf76645_6.role true ↔ e.sameCase = true ∧
    e.identity check_df6a4cf76645_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df6a4cf76645_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df6a4cf76645_6.office check_df6a4cf76645_6.remit = .yes :=
  seen_iff check_df6a4cf76645_6 e
example : tests check_df6a4cf76645_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十七条（节选）　水路旅客运输经营者应当按照国家规定为客运船舶配置服务设施，加强卫生管理，保持船舶干净、整洁和舒适。
机构身份与应办事项记录
-/
def check_df6a4cf76645_17 : Rule :=
  ⟨"水路旅客运输经营者", "按照国家规定为客运船舶配置服务设施，加强卫生管理，保持船舶干净、整洁和舒适", .duty⟩
theorem rule_df6a4cf76645_17 (e : Evidence) :
    review check_df6a4cf76645_17 e = finding check_df6a4cf76645_17.role true ↔ e.sameCase = true ∧
    e.identity check_df6a4cf76645_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df6a4cf76645_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df6a4cf76645_17.office check_df6a4cf76645_17.remit = .yes :=
  seen_iff check_df6a4cf76645_17 e
example : tests check_df6a4cf76645_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十三条（节选）　水路运输经营者应当按照国家和自治区有关规定，依法报送运输经营统计信息。
机构身份与应办事项记录
-/
def check_df6a4cf76645_23 : Rule :=
  ⟨"水路运输经营者", "按照国家和自治区有关规定，依法报送运输经营统计信息", .duty⟩
theorem rule_df6a4cf76645_23 (e : Evidence) :
    review check_df6a4cf76645_23 e = finding check_df6a4cf76645_23.role true ↔ e.sameCase = true ∧
    e.identity check_df6a4cf76645_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df6a4cf76645_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df6a4cf76645_23.office check_df6a4cf76645_23.remit = .yes :=
  seen_iff check_df6a4cf76645_23 e
example : tests check_df6a4cf76645_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第四条（节选）　下级河道主管机关应当协同上级河道主管机关做好本辖区河道的管理工作。
机构身份与应办事项记录
-/
def check_43bbf5a33ccd_4 : Rule :=
  ⟨"下级河道主管机关", "协同上级河道主管机关做好本辖区河道的管理工作", .duty⟩
theorem rule_43bbf5a33ccd_4 (e : Evidence) :
    review check_43bbf5a33ccd_4 e = finding check_43bbf5a33ccd_4.role true ↔ e.sameCase = true ∧
    e.identity check_43bbf5a33ccd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43bbf5a33ccd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43bbf5a33ccd_4.office check_43bbf5a33ccd_4.remit = .yes :=
  seen_iff check_43bbf5a33ccd_4 e
example : tests check_43bbf5a33ccd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第五条（节选）　各级人民政府应当将河道整治纳入本行政区域国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_43bbf5a33ccd_5 : Rule :=
  ⟨"各级人民政府", "将河道整治纳入本行政区域国民经济和社会发展规划", .duty⟩
theorem rule_43bbf5a33ccd_5 (e : Evidence) :
    review check_43bbf5a33ccd_5 e = finding check_43bbf5a33ccd_5.role true ↔ e.sameCase = true ∧
    e.identity check_43bbf5a33ccd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43bbf5a33ccd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43bbf5a33ccd_5.office check_43bbf5a33ccd_5.remit = .yes :=
  seen_iff check_43bbf5a33ccd_5 e
example : tests check_43bbf5a33ccd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第九条（节选）　设区的市、县级人民政府水行政主管部门应当根据批准的河道采砂规划，制定年度采砂实施方案并予以公布，并报上一级人民政府水行政主管部门备案。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_9 : Rule :=
  ⟨"设区的市、县级人民政府水行政主管部门", "根据批准的河道采砂规划，制定年度采砂实施方案并予以公布，并报上一级人民政府水行政主管部门备案", .duty⟩
theorem rule_ef0837f3a3ad_9 (e : Evidence) :
    review check_ef0837f3a3ad_9 e = finding check_ef0837f3a3ad_9.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_9.office check_ef0837f3a3ad_9.remit = .yes :=
  seen_iff check_ef0837f3a3ad_9 e
example : tests check_ef0837f3a3ad_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十三条（节选）　设区的市、县级人民政府水行政主管部门应当将禁采区和禁采期予以公告，并设立明显的禁采区标志。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_13 : Rule :=
  ⟨"设区的市、县级人民政府水行政主管部门", "将禁采区和禁采期予以公告，并设立明显的禁采区标志", .duty⟩
theorem rule_ef0837f3a3ad_13 (e : Evidence) :
    review check_ef0837f3a3ad_13 e = finding check_ef0837f3a3ad_13.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_13.office check_ef0837f3a3ad_13.remit = .yes :=
  seen_iff check_ef0837f3a3ad_13 e
example : tests check_ef0837f3a3ad_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十六条（节选）　设区的市、县级人民政府水行政主管部门应当根据河道采砂规划和年度采砂实施方案，会同国土资源、环境保护等相关部门编制采砂招标、拍卖方案，报本级人民政府批准后组织招标、拍卖。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_16 : Rule :=
  ⟨"设区的市、县级人民政府水行政主管部门", "根据河道采砂规划和年度采砂实施方案，会同国土资源、环境保护等相关部门编制采砂招标、拍卖方案，报本级人民政府批准后组织招标、拍卖", .duty⟩
theorem rule_ef0837f3a3ad_16 (e : Evidence) :
    review check_ef0837f3a3ad_16 e = finding check_ef0837f3a3ad_16.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_16.office check_ef0837f3a3ad_16.remit = .yes :=
  seen_iff check_ef0837f3a3ad_16 e
example : tests check_ef0837f3a3ad_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十九条（节选）　实施许可的水行政主管部门应当依法确定中标人或者买受人，与中标人或者买受人订立河砂开采权出让合同，并依法颁发河道采砂许可证。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_19 : Rule :=
  ⟨"实施许可的水行政主管部门", "依法确定中标人或者买受人，与中标人或者买受人订立河砂开采权出让合同，并依法颁发河道采砂许可证", .duty⟩
theorem rule_ef0837f3a3ad_19 (e : Evidence) :
    review check_ef0837f3a3ad_19 e = finding check_ef0837f3a3ad_19.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_19.office check_ef0837f3a3ad_19.remit = .yes :=
  seen_iff check_ef0837f3a3ad_19 e
example : tests check_ef0837f3a3ad_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十条（节选）　县级以上人民政府水行政主管部门应当将颁发河道采砂许可证的情况及时进行公告。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_20 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "将颁发河道采砂许可证的情况及时进行公告", .duty⟩
theorem rule_ef0837f3a3ad_20 (e : Evidence) :
    review check_ef0837f3a3ad_20 e = finding check_ef0837f3a3ad_20.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_20.office check_ef0837f3a3ad_20.remit = .yes :=
  seen_iff check_ef0837f3a3ad_20 e
example : tests check_ef0837f3a3ad_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十七条（节选）　县级以上人民政府水行政主管部门应当加强对本行政区域内河道采砂活动的监督管理，及时查处违法采砂行为，维护河道采砂秩序。
机构身份与应办事项记录
-/
def check_ef0837f3a3ad_27 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "加强对本行政区域内河道采砂活动的监督管理，及时查处违法采砂行为，维护河道采砂秩序", .duty⟩
theorem rule_ef0837f3a3ad_27 (e : Evidence) :
    review check_ef0837f3a3ad_27 e = finding check_ef0837f3a3ad_27.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_27.office check_ef0837f3a3ad_27.remit = .yes :=
  seen_iff check_ef0837f3a3ad_27 e
example : tests check_ef0837f3a3ad_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三条（节选）　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，健全法律援助保障体系，将法律援助所需经费列入本级预算并建立动态调整机制，保障法律援助事业与经济社会协调发展。
机构身份与应办事项记录
-/
def check_0418f6275e43_3 : Rule :=
  ⟨"县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，健全法律援助保障体系，将法律援助所需经费列入本级预算并建立动态调整机制，保障法律援助事业与经济社会协调发展", .duty⟩
theorem rule_0418f6275e43_3 (e : Evidence) :
    review check_0418f6275e43_3 e = finding check_0418f6275e43_3.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_3.office check_0418f6275e43_3.remit = .yes :=
  seen_iff check_0418f6275e43_3 e
example : tests check_0418f6275e43_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第五条（节选）　县级以上人民政府司法行政部门应当设立法律援助机构。
机构身份与应办事项记录
-/
def check_0418f6275e43_5 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "设立法律援助机构", .duty⟩
theorem rule_0418f6275e43_5 (e : Evidence) :
    review check_0418f6275e43_5 e = finding check_0418f6275e43_5.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_5.office check_0418f6275e43_5.remit = .yes :=
  seen_iff check_0418f6275e43_5 e
example : tests check_0418f6275e43_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第七条（节选）　法律援助机构应当建立健全法律援助案件指派机制，根据本机构、律师事务所、基层法律服务所的人员数量、专业特长、执业经验、办理法律援助案件情况以及法律援助案件类型、受援人个人意愿等因素，合理指派或者安排法律援助人员承办案件。
机构身份与应办事项记录
-/
def check_0418f6275e43_7 : Rule :=
  ⟨"法律援助机构", "建立健全法律援助案件指派机制，根据本机构、律师事务所、基层法律服务所的人员数量、专业特长、执业经验、办理法律援助案件情况以及法律援助案件类型、受援人个人意愿等因素，合理指派或者安排法律援助人员承办案件", .duty⟩
theorem rule_0418f6275e43_7 (e : Evidence) :
    review check_0418f6275e43_7 e = finding check_0418f6275e43_7.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_7.office check_0418f6275e43_7.remit = .yes :=
  seen_iff check_0418f6275e43_7 e
example : tests check_0418f6275e43_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第九条（节选）　律师协会、基层法律服务工作者协会应当指导和支持会员参与法律援助工作，督促会员遵守职业道德和执业纪律，加强法律援助宣传、人员培训和服务质量管理。
机构身份与应办事项记录
-/
def check_0418f6275e43_9 : Rule :=
  ⟨"律师协会、基层法律服务工作者协会", "指导和支持会员参与法律援助工作，督促会员遵守职业道德和执业纪律，加强法律援助宣传、人员培训和服务质量管理", .duty⟩
theorem rule_0418f6275e43_9 (e : Evidence) :
    review check_0418f6275e43_9 e = finding check_0418f6275e43_9.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_9.office check_0418f6275e43_9.remit = .yes :=
  seen_iff check_0418f6275e43_9 e
example : tests check_0418f6275e43_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十九条（节选）　法律援助机构应当建立健全法律援助便民服务窗口，安排法律援助人员通过现场、电话、网络等多种方式免费提供法律咨询服务。
机构身份与应办事项记录
-/
def check_0418f6275e43_29 : Rule :=
  ⟨"法律援助机构", "建立健全法律援助便民服务窗口，安排法律援助人员通过现场、电话、网络等多种方式免费提供法律咨询服务", .duty⟩
theorem rule_0418f6275e43_29 (e : Evidence) :
    review check_0418f6275e43_29 e = finding check_0418f6275e43_29.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_29.office check_0418f6275e43_29.remit = .yes :=
  seen_iff check_0418f6275e43_29 e
example : tests check_0418f6275e43_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十条（节选）　法律援助机构可以根据法律援助人员业务专长和职业操守，建立健全法律援助案件专家库，组织专家办理重大疑难复杂案件，参与法律援助案件质量评估。
机构身份与可选事项记录
-/
def check_0418f6275e43_30 : Rule :=
  ⟨"法律援助机构", "根据法律援助人员业务专长和职业操守，建立健全法律援助案件专家库，组织专家办理重大疑难复杂案件，参与法律援助案件质量评估", .permission⟩
theorem rule_0418f6275e43_30 (e : Evidence) :
    review check_0418f6275e43_30 e = finding check_0418f6275e43_30.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_30.office check_0418f6275e43_30.remit = .yes :=
  seen_iff check_0418f6275e43_30 e
example : tests check_0418f6275e43_30 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十四条（节选）　法律援助机构应当自受理更换申请之日起五日内决定是否更换法律援助人员，并告知受援人。
机构身份与应办事项记录
-/
def check_0418f6275e43_34 : Rule :=
  ⟨"法律援助机构", "自受理更换申请之日起五日内决定是否更换法律援助人员，并告知受援人", .duty⟩
theorem rule_0418f6275e43_34 (e : Evidence) :
    review check_0418f6275e43_34 e = finding check_0418f6275e43_34.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_34.office check_0418f6275e43_34.remit = .yes :=
  seen_iff check_0418f6275e43_34 e
example : tests check_0418f6275e43_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十五条（节选）　县级以上人民政府司法行政部门应当通过质量评查、委托第三方评估等方式定期进行法律援助案件质量考核，向社会公布考核结果。
机构身份与应办事项记录
-/
def check_0418f6275e43_35 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "通过质量评查、委托第三方评估等方式定期进行法律援助案件质量考核，向社会公布考核结果", .duty⟩
theorem rule_0418f6275e43_35 (e : Evidence) :
    review check_0418f6275e43_35 e = finding check_0418f6275e43_35.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_35.office check_0418f6275e43_35.remit = .yes :=
  seen_iff check_0418f6275e43_35 e
example : tests check_0418f6275e43_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位和其他组织应当依法开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_6 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织", "依法开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_6 (e : Evidence) :
    review check_577d70d66d58_6 e = finding check_577d70d66d58_6.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_6.office check_577d70d66d58_6.remit = .yes :=
  seen_iff check_577d70d66d58_6 e
example : tests check_577d70d66d58_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第七条（节选）　县级以上人民政府应当将法治宣传教育经费列入本级预算，建立与经济社会发展相适应的动态调整机制，保障法治宣传教育所需经费。
机构身份与应办事项记录
-/
def check_577d70d66d58_7 : Rule :=
  ⟨"县级以上人民政府", "将法治宣传教育经费列入本级预算，建立与经济社会发展相适应的动态调整机制，保障法治宣传教育所需经费", .duty⟩
theorem rule_577d70d66d58_7 (e : Evidence) :
    review check_577d70d66d58_7 e = finding check_577d70d66d58_7.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_7.office check_577d70d66d58_7.remit = .yes :=
  seen_iff check_577d70d66d58_7 e
example : tests check_577d70d66d58_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第八条（节选）　国家机关、人民团体、企业事业单位和其他组织应当按照谁执法谁普法、谁主管谁普法、谁服务谁普法的原则落实普法责任制。
机构身份与应办事项记录
-/
def check_577d70d66d58_8 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织", "按照谁执法谁普法、谁主管谁普法、谁服务谁普法的原则落实普法责任制", .duty⟩
theorem rule_577d70d66d58_8 (e : Evidence) :
    review check_577d70d66d58_8 e = finding check_577d70d66d58_8.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_8.office check_577d70d66d58_8.remit = .yes :=
  seen_iff check_577d70d66d58_8 e
example : tests check_577d70d66d58_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十条（节选）　县级以上人民政府应当将法治宣传教育纳入国民经济和社会发展规划，制定、实施法治宣传教育规划。
机构身份与应办事项记录
-/
def check_577d70d66d58_10 : Rule :=
  ⟨"县级以上人民政府", "将法治宣传教育纳入国民经济和社会发展规划，制定、实施法治宣传教育规划", .duty⟩
theorem rule_577d70d66d58_10 (e : Evidence) :
    review check_577d70d66d58_10 e = finding check_577d70d66d58_10.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_10.office check_577d70d66d58_10.remit = .yes :=
  seen_iff check_577d70d66d58_10 e
example : tests check_577d70d66d58_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十二条（节选）　文化、出版、广电等部门应当将法治宣传教育列入宣传文化事业发展计划，加强法治文化阵地建设，统筹利用各种媒体、网络平台，建立健全媒体公益普法制度，丰富法治文化产品，开展多种形式的群众性法治文化活动，鼓励创作法治作品并参加各级文化作品评奖。
机构身份与应办事项记录
-/
def check_577d70d66d58_12 : Rule :=
  ⟨"文化、出版、广电等部门", "将法治宣传教育列入宣传文化事业发展计划，加强法治文化阵地建设，统筹利用各种媒体、网络平台，建立健全媒体公益普法制度，丰富法治文化产品，开展多种形式的群众性法治文化活动，鼓励创作法治作品并参加各级文化作品评奖", .duty⟩
theorem rule_577d70d66d58_12 (e : Evidence) :
    review check_577d70d66d58_12 e = finding check_577d70d66d58_12.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_12.office check_577d70d66d58_12.remit = .yes :=
  seen_iff check_577d70d66d58_12 e
example : tests check_577d70d66d58_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十三条（节选）　县级以上人民政府经济管理职能部门应当按照各自职责，对生产经营者进行法治宣传教育，增强其诚信守法、依法经营、依法维权的意识，并督促其对所属从业人员开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_13 : Rule :=
  ⟨"县级以上人民政府经济管理职能部门", "按照各自职责，对生产经营者进行法治宣传教育，增强其诚信守法、依法经营、依法维权的意识，并督促其对所属从业人员开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_13 (e : Evidence) :
    review check_577d70d66d58_13 e = finding check_577d70d66d58_13.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_13.office check_577d70d66d58_13.remit = .yes :=
  seen_iff check_577d70d66d58_13 e
example : tests check_577d70d66d58_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十四条（节选）　县级以上人民政府社会管理职能部门应当按照各自职责，加强对流动人员、失业人员、进城务工人员、农村留守人员等特定群体法治宣传教育，帮助其增强依法维护自身合法权益的意识。
机构身份与应办事项记录
-/
def check_577d70d66d58_14 : Rule :=
  ⟨"县级以上人民政府社会管理职能部门", "按照各自职责，加强对流动人员、失业人员、进城务工人员、农村留守人员等特定群体法治宣传教育，帮助其增强依法维护自身合法权益的意识", .duty⟩
theorem rule_577d70d66d58_14 (e : Evidence) :
    review check_577d70d66d58_14 e = finding check_577d70d66d58_14.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_14.office check_577d70d66d58_14.remit = .yes :=
  seen_iff check_577d70d66d58_14 e
example : tests check_577d70d66d58_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十六条（节选）　县级以上宗教事务部门应当对宗教事务工作人员和宗教教职人员进行法律知识培训，对信教群众开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_16 : Rule :=
  ⟨"县级以上宗教事务部门", "对宗教事务工作人员和宗教教职人员进行法律知识培训，对信教群众开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_16 (e : Evidence) :
    review check_577d70d66d58_16 e = finding check_577d70d66d58_16.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_16.office check_577d70d66d58_16.remit = .yes :=
  seen_iff check_577d70d66d58_16 e
example : tests check_577d70d66d58_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十七条（节选）　县级以上人民政府教育行政部门应当全面落实《青少年法治教育大纲》，将法治教育纳入国民教育体系，列入各级各类学校教学计划和课程内容，推动学校落实法治教育的师资、教材、课时和经费，加强对学校法治宣传教育工作的指导、检查、监督、评估和考核，鼓励和支持学校创新开展法治宣传教育，加强师资培训和专业人才队伍建设。
机构身份与应办事项记录
-/
def check_577d70d66d58_17 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "全面落实《青少年法治教育大纲》，将法治教育纳入国民教育体系，列入各级各类学校教学计划和课程内容，推动学校落实法治教育的师资、教材、课时和经费，加强对学校法治宣传教育工作的指导、检查、监督、评估和考核，鼓励和支持学校创新开展法治宣传教育，加强师资培训和专业人才队伍建设", .duty⟩
theorem rule_577d70d66d58_17 (e : Evidence) :
    review check_577d70d66d58_17 e = finding check_577d70d66d58_17.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_17.office check_577d70d66d58_17.remit = .yes :=
  seen_iff check_577d70d66d58_17 e
example : tests check_577d70d66d58_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十八条（节选）　监察机关应当按照自身职责，强化监察、公职人员政务处分等有关法律法规宣传。
机构身份与应办事项记录
-/
def check_577d70d66d58_18 : Rule :=
  ⟨"监察机关", "按照自身职责，强化监察、公职人员政务处分等有关法律法规宣传", .duty⟩
theorem rule_577d70d66d58_18 (e : Evidence) :
    review check_577d70d66d58_18 e = finding check_577d70d66d58_18.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_18.office check_577d70d66d58_18.remit = .yes :=
  seen_iff check_577d70d66d58_18 e
example : tests check_577d70d66d58_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十条（节选）　工会、共产主义青年团、妇女联合会等各人民团体应当根据自身工作特点，有针对性地开展特定社会群体权益保障和权利促进的法律法规宣传，引导相关社会群体依法、有序维护自身合法权益，履行法定义务。
机构身份与应办事项记录
-/
def check_577d70d66d58_20 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等各人民团体", "根据自身工作特点，有针对性地开展特定社会群体权益保障和权利促进的法律法规宣传，引导相关社会群体依法、有序维护自身合法权益，履行法定义务", .duty⟩
theorem rule_577d70d66d58_20 (e : Evidence) :
    review check_577d70d66d58_20 e = finding check_577d70d66d58_20.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_20.office check_577d70d66d58_20.remit = .yes :=
  seen_iff check_577d70d66d58_20 e
example : tests check_577d70d66d58_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十一条（节选）　行业协会等各类社会组织应当加强对成员单位管理人员的法治宣传教育，督促其对本单位从业人员开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_21 : Rule :=
  ⟨"行业协会等各类社会组织", "加强对成员单位管理人员的法治宣传教育，督促其对本单位从业人员开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_21 (e : Evidence) :
    review check_577d70d66d58_21 e = finding check_577d70d66d58_21.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_21.office check_577d70d66d58_21.remit = .yes :=
  seen_iff check_577d70d66d58_21 e
example : tests check_577d70d66d58_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十三条（节选）　村（居）民委员会应当将法治宣传教育作为对村（居）民进行自我教育的重要内容，引导村（居）民依法表达诉求、化解纠纷、维护权益，履行法定义务。
机构身份与应办事项记录
-/
def check_577d70d66d58_23 : Rule :=
  ⟨"村（居）民委员会", "将法治宣传教育作为对村（居）民进行自我教育的重要内容，引导村（居）民依法表达诉求、化解纠纷、维护权益，履行法定义务", .duty⟩
theorem rule_577d70d66d58_23 (e : Evidence) :
    review check_577d70d66d58_23 e = finding check_577d70d66d58_23.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_23.office check_577d70d66d58_23.remit = .yes :=
  seen_iff check_577d70d66d58_23 e
example : tests check_577d70d66d58_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十四条（节选）　图书馆、博物馆、文化馆等机构应当利用公共文化活动场所开展公益法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_24 : Rule :=
  ⟨"图书馆、博物馆、文化馆等机构", "利用公共文化活动场所开展公益法治宣传教育", .duty⟩
theorem rule_577d70d66d58_24 (e : Evidence) :
    review check_577d70d66d58_24 e = finding check_577d70d66d58_24.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_24.office check_577d70d66d58_24.remit = .yes :=
  seen_iff check_577d70d66d58_24 e
example : tests check_577d70d66d58_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十五条（节选）　党校（行政学院）、干部学院、社会主义学院和其他相关培训机构应当把习近平法治思想、宪法法律和党内法规列入国家工作人员培训必修课范围。
机构身份与应办事项记录
-/
def check_577d70d66d58_25 : Rule :=
  ⟨"党校（行政学院）、干部学院、社会主义学院和其他相关培训机构", "把习近平法治思想、宪法法律和党内法规列入国家工作人员培训必修课范围", .duty⟩
theorem rule_577d70d66d58_25 (e : Evidence) :
    review check_577d70d66d58_25 e = finding check_577d70d66d58_25.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_25.office check_577d70d66d58_25.remit = .yes :=
  seen_iff check_577d70d66d58_25 e
example : tests check_577d70d66d58_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十七条（节选）　中小学校应当按照国家有关规定将法治教育纳入教育教学内容，加强对教职员工的法治教育培训，配齐配强法治课教师、法治辅导员队伍，聘请具有法治工作经验的人员担任法治副校长，设立法治知识课程，组织开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_27 : Rule :=
  ⟨"中小学校", "按照国家有关规定将法治教育纳入教育教学内容，加强对教职员工的法治教育培训，配齐配强法治课教师、法治辅导员队伍，聘请具有法治工作经验的人员担任法治副校长，设立法治知识课程，组织开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_27 (e : Evidence) :
    review check_577d70d66d58_27 e = finding check_577d70d66d58_27.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_27.office check_577d70d66d58_27.remit = .yes :=
  seen_iff check_577d70d66d58_27 e
example : tests check_577d70d66d58_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当建立青少年法治教育实践基地。
机构身份与应办事项记录
-/
def check_577d70d66d58_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立青少年法治教育实践基地", .duty⟩
theorem rule_577d70d66d58_29 (e : Evidence) :
    review check_577d70d66d58_29 e = finding check_577d70d66d58_29.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_29.office check_577d70d66d58_29.remit = .yes :=
  seen_iff check_577d70d66d58_29 e
example : tests check_577d70d66d58_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十一条（节选）　各级人民政府应当加强法治文化公园、法治文化广场、法治文化长廊、法治文化橱窗、法治教育实践基地等法治文化设施建设，组织开展群众性法治文化活动。
机构身份与应办事项记录
-/
def check_577d70d66d58_31 : Rule :=
  ⟨"各级人民政府", "加强法治文化公园、法治文化广场、法治文化长廊、法治文化橱窗、法治教育实践基地等法治文化设施建设，组织开展群众性法治文化活动", .duty⟩
theorem rule_577d70d66d58_31 (e : Evidence) :
    review check_577d70d66d58_31 e = finding check_577d70d66d58_31.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_31.office check_577d70d66d58_31.remit = .yes :=
  seen_iff check_577d70d66d58_31 e
example : tests check_577d70d66d58_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十二条（节选）　各级人民政府应当弘扬红色法治文化，探索建立红色法治文化遗存目录，明确保护责任，修缮相关设施，完善展陈内容。
机构身份与应办事项记录
-/
def check_577d70d66d58_32 : Rule :=
  ⟨"各级人民政府", "弘扬红色法治文化，探索建立红色法治文化遗存目录，明确保护责任，修缮相关设施，完善展陈内容", .duty⟩
theorem rule_577d70d66d58_32 (e : Evidence) :
    review check_577d70d66d58_32 e = finding check_577d70d66d58_32.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_32.office check_577d70d66d58_32.remit = .yes :=
  seen_iff check_577d70d66d58_32 e
example : tests check_577d70d66d58_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十三条（节选）　各级人民政府应当支持以民族特色艺术、少儿文艺、动漫、卡通形象等群众喜闻乐见的形式开展法治宣传教育，塑造具有地方特色的法治文化品牌。
机构身份与应办事项记录
-/
def check_577d70d66d58_33 : Rule :=
  ⟨"各级人民政府", "支持以民族特色艺术、少儿文艺、动漫、卡通形象等群众喜闻乐见的形式开展法治宣传教育，塑造具有地方特色的法治文化品牌", .duty⟩
theorem rule_577d70d66d58_33 (e : Evidence) :
    review check_577d70d66d58_33 e = finding check_577d70d66d58_33.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_33.office check_577d70d66d58_33.remit = .yes :=
  seen_iff check_577d70d66d58_33 e
example : tests check_577d70d66d58_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十四条（节选）　县级以上人民政府司法行政部门应当完善公共法律服务体系建设，建立与法治宣传教育工作任务相适应的法律服务人才队伍，健全村（居）法律顾问制度，加强公共法律服务平台建设，为公众提供专业、精准、高效的法治宣传服务。
机构身份与应办事项记录
-/
def check_577d70d66d58_34 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "完善公共法律服务体系建设，建立与法治宣传教育工作任务相适应的法律服务人才队伍，健全村（居）法律顾问制度，加强公共法律服务平台建设，为公众提供专业、精准、高效的法治宣传服务", .duty⟩
theorem rule_577d70d66d58_34 (e : Evidence) :
    review check_577d70d66d58_34 e = finding check_577d70d66d58_34.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_34.office check_577d70d66d58_34.remit = .yes :=
  seen_iff check_577d70d66d58_34 e
example : tests check_577d70d66d58_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十六条（节选）　国家机关、人民团体、企业事业单位和其他组织应当发挥新媒体新技术在普法工作中的作用，运用互联网等现代信息技术开展法治宣传教育。
机构身份与应办事项记录
-/
def check_577d70d66d58_36 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织", "发挥新媒体新技术在普法工作中的作用，运用互联网等现代信息技术开展法治宣传教育", .duty⟩
theorem rule_577d70d66d58_36 (e : Evidence) :
    review check_577d70d66d58_36 e = finding check_577d70d66d58_36.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_36.office check_577d70d66d58_36.remit = .yes :=
  seen_iff check_577d70d66d58_36 e
example : tests check_577d70d66d58_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十一条（节选）　各级人民政府及其有关部门应当根据农村地区、少数民族聚居地区、边境地区的不同特点，开展有针对性的法治宣传教育，引导公民努力学法、自觉守法、遇事找法、解决问题靠法。
机构身份与应办事项记录
-/
def check_577d70d66d58_41 : Rule :=
  ⟨"各级人民政府及其有关部门", "根据农村地区、少数民族聚居地区、边境地区的不同特点，开展有针对性的法治宣传教育，引导公民努力学法、自觉守法、遇事找法、解决问题靠法", .duty⟩
theorem rule_577d70d66d58_41 (e : Evidence) :
    review check_577d70d66d58_41 e = finding check_577d70d66d58_41.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_41.office check_577d70d66d58_41.remit = .yes :=
  seen_iff check_577d70d66d58_41 e
example : tests check_577d70d66d58_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十三条（节选）　县级以上人民政府应当把法治宣传教育纳入法治建设考核内容，对各单位法治宣传教育工作落实情况及成效进行阶段性和总体考核评估，加强评估结果运用。
机构身份与应办事项记录
-/
def check_577d70d66d58_43 : Rule :=
  ⟨"县级以上人民政府", "把法治宣传教育纳入法治建设考核内容，对各单位法治宣传教育工作落实情况及成效进行阶段性和总体考核评估，加强评估结果运用", .duty⟩
theorem rule_577d70d66d58_43 (e : Evidence) :
    review check_577d70d66d58_43 e = finding check_577d70d66d58_43.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_43.office check_577d70d66d58_43.remit = .yes :=
  seen_iff check_577d70d66d58_43 e
example : tests check_577d70d66d58_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十四条（节选）　县级以上人民政府或者自治区有关部门可以按照有关规定对在法治宣传教育工作中作出突出贡献的集体和个人给予表彰和奖励。
机构身份与可选事项记录
-/
def check_577d70d66d58_44 : Rule :=
  ⟨"县级以上人民政府或者自治区有关部门", "按照有关规定对在法治宣传教育工作中作出突出贡献的集体和个人给予表彰和奖励", .permission⟩
theorem rule_577d70d66d58_44 (e : Evidence) :
    review check_577d70d66d58_44 e = finding check_577d70d66d58_44.role true ↔ e.sameCase = true ∧
    e.identity check_577d70d66d58_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_577d70d66d58_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_577d70d66d58_44.office check_577d70d66d58_44.remit = .yes :=
  seen_iff check_577d70d66d58_44 e
example : tests check_577d70d66d58_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十一条（节选）　海上搜寻救助机构应当及时向参加海上搜寻救助行动的单位和个人通报海上搜寻救助行动终止的决定。
机构身份与应办事项记录
-/
def check_2042e8c3318b_21 : Rule :=
  ⟨"海上搜寻救助机构", "及时向参加海上搜寻救助行动的单位和个人通报海上搜寻救助行动终止的决定", .duty⟩
theorem rule_2042e8c3318b_21 (e : Evidence) :
    review check_2042e8c3318b_21 e = finding check_2042e8c3318b_21.role true ↔ e.sameCase = true ∧
    e.identity check_2042e8c3318b_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2042e8c3318b_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2042e8c3318b_21.office check_2042e8c3318b_21.remit = .yes :=
  seen_iff check_2042e8c3318b_21 e
example : tests check_2042e8c3318b_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十六条（节选）　海上搜寻救助机构应当设置并公布海上遇险求救专用电话，保持昼夜值班。
机构身份与应办事项记录
-/
def check_2042e8c3318b_26 : Rule :=
  ⟨"海上搜寻救助机构", "设置并公布海上遇险求救专用电话，保持昼夜值班", .duty⟩
theorem rule_2042e8c3318b_26 (e : Evidence) :
    review check_2042e8c3318b_26 e = finding check_2042e8c3318b_26.role true ↔ e.sameCase = true ∧
    e.identity check_2042e8c3318b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2042e8c3318b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2042e8c3318b_26.office check_2042e8c3318b_26.remit = .yes :=
  seen_iff check_2042e8c3318b_26 e
example : tests check_2042e8c3318b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三条（节选）　沿海县级以上人民政府应当加强陆海统筹，遵循统一规划、合理开发、节约集约利用和保护环境的原则，优化海洋开发空间布局和产业结构，规范海洋开发秩序，划定海洋生态红线，将开发活动严格限制在海洋资源环境承载能力范围内，实现环境效益、社会效益和经济效益的统一。
机构身份与应办事项记录
-/
def check_ed6d36e39005_3 : Rule :=
  ⟨"沿海县级以上人民政府", "加强陆海统筹，遵循统一规划、合理开发、节约集约利用和保护环境的原则，优化海洋开发空间布局和产业结构，规范海洋开发秩序，划定海洋生态红线，将开发活动严格限制在海洋资源环境承载能力范围内，实现环境效益、社会效益和经济效益的统一", .duty⟩
theorem rule_ed6d36e39005_3 (e : Evidence) :
    review check_ed6d36e39005_3 e = finding check_ed6d36e39005_3.role true ↔ e.sameCase = true ∧
    e.identity check_ed6d36e39005_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6d36e39005_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6d36e39005_3.office check_ed6d36e39005_3.remit = .yes :=
  seen_iff check_ed6d36e39005_3 e
example : tests check_ed6d36e39005_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四条（节选）　沿海设区的市、县级人民政府海洋行政主管部门负责本行政区域海域使用的监督管理。
机构身份与职责记录
-/
def check_ed6d36e39005_4 : Rule :=
  ⟨"沿海设区的市、县级人民政府海洋行政主管部门", "本行政区域海域使用的监督管理", .responsible⟩
theorem rule_ed6d36e39005_4 (e : Evidence) :
    review check_ed6d36e39005_4 e = finding check_ed6d36e39005_4.role true ↔ e.sameCase = true ∧
    e.identity check_ed6d36e39005_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6d36e39005_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6d36e39005_4.office check_ed6d36e39005_4.remit = .yes :=
  seen_iff check_ed6d36e39005_4 e
example : tests check_ed6d36e39005_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第五条（节选）　沿海县级以上人民政府应当建立海岸带综合管理制度，统筹协调有关部门加强对海岸带的保护与开发，合理控制海岸带空间、资源的开发强度和时序，开展海岸整治与修复，严格控制海岸线截弯取直，确保自然岸线保有率。
机构身份与应办事项记录
-/
def check_ed6d36e39005_5 : Rule :=
  ⟨"沿海县级以上人民政府", "建立海岸带综合管理制度，统筹协调有关部门加强对海岸带的保护与开发，合理控制海岸带空间、资源的开发强度和时序，开展海岸整治与修复，严格控制海岸线截弯取直，确保自然岸线保有率", .duty⟩
theorem rule_ed6d36e39005_5 (e : Evidence) :
    review check_ed6d36e39005_5 e = finding check_ed6d36e39005_5.role true ↔ e.sameCase = true ∧
    e.identity check_ed6d36e39005_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6d36e39005_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6d36e39005_5.office check_ed6d36e39005_5.remit = .yes :=
  seen_iff check_ed6d36e39005_5 e
example : tests check_ed6d36e39005_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十八条（节选）　沿海县级以上人民政府海洋行政主管部门应当加强项目用海以及围填海造地等改变海域自然属性的用海活动审批后的监管。
机构身份与应办事项记录
-/
def check_ed6d36e39005_38 : Rule :=
  ⟨"沿海县级以上人民政府海洋行政主管部门", "加强项目用海以及围填海造地等改变海域自然属性的用海活动审批后的监管", .duty⟩
theorem rule_ed6d36e39005_38 (e : Evidence) :
    review check_ed6d36e39005_38 e = finding check_ed6d36e39005_38.role true ↔ e.sameCase = true ∧
    e.identity check_ed6d36e39005_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6d36e39005_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6d36e39005_38.office check_ed6d36e39005_38.remit = .yes :=
  seen_iff check_ed6d36e39005_38 e
example : tests check_ed6d36e39005_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三条（节选）　沿海县级以上人民政府应当加强海洋环境和海洋生态保护体系、防灾减灾和污染防治能力建设，及时解决海洋环境保护工作中的重大问题，将海洋环境保护纳入本地区国民经济和社会发展规划、海洋环境保护工作列入环境保护目标考核体系，并将海洋环境保护经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_14f0bb271a82_3 : Rule :=
  ⟨"沿海县级以上人民政府", "加强海洋环境和海洋生态保护体系、防灾减灾和污染防治能力建设，及时解决海洋环境保护工作中的重大问题，将海洋环境保护纳入本地区国民经济和社会发展规划、海洋环境保护工作列入环境保护目标考核体系，并将海洋环境保护经费纳入本级财政预算", .duty⟩
theorem rule_14f0bb271a82_3 (e : Evidence) :
    review check_14f0bb271a82_3 e = finding check_14f0bb271a82_3.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_3.office check_14f0bb271a82_3.remit = .yes :=
  seen_iff check_14f0bb271a82_3 e
example : tests check_14f0bb271a82_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第七条（节选）　沿海设区的市、县级人民政府海洋行政主管部门应当会同环境保护、渔业等行政主管部门和海事管理机构，根据自治区海洋环境保护规划编制海洋环境保护实施计划，报本级人民政府批准和公布后实施，并报上一级人民政府海洋、环境保护行政主管部门备案。
机构身份与应办事项记录
-/
def check_14f0bb271a82_7 : Rule :=
  ⟨"沿海设区的市、县级人民政府海洋行政主管部门", "会同环境保护、渔业等行政主管部门和海事管理机构，根据自治区海洋环境保护规划编制海洋环境保护实施计划，报本级人民政府批准和公布后实施，并报上一级人民政府海洋、环境保护行政主管部门备案", .duty⟩
theorem rule_14f0bb271a82_7 (e : Evidence) :
    review check_14f0bb271a82_7 e = finding check_14f0bb271a82_7.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_7.office check_14f0bb271a82_7.remit = .yes :=
  seen_iff check_14f0bb271a82_7 e
example : tests check_14f0bb271a82_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十一条（节选）　环境保护行政主管部门应当向同级海洋行政主管部门提供与海洋环境监督管理有关的资料。
机构身份与应办事项记录
-/
def check_14f0bb271a82_11 : Rule :=
  ⟨"环境保护行政主管部门", "向同级海洋行政主管部门提供与海洋环境监督管理有关的资料", .duty⟩
theorem rule_14f0bb271a82_11 (e : Evidence) :
    review check_14f0bb271a82_11 e = finding check_14f0bb271a82_11.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_11.office check_14f0bb271a82_11.remit = .yes :=
  seen_iff check_14f0bb271a82_11 e
example : tests check_14f0bb271a82_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十三条（节选）　沿海设区的市、县级人民政府应当根据自治区重点海域主要污染物排海总量控制指标和主要污染源排海控制计划，制定所辖重点海域主要污染物排海总量控制指标和主要污染源排海控制计划的实施方案，并报上一级人民政府备案。
机构身份与应办事项记录
-/
def check_14f0bb271a82_23 : Rule :=
  ⟨"沿海设区的市、县级人民政府", "根据自治区重点海域主要污染物排海总量控制指标和主要污染源排海控制计划，制定所辖重点海域主要污染物排海总量控制指标和主要污染源排海控制计划的实施方案，并报上一级人民政府备案", .duty⟩
theorem rule_14f0bb271a82_23 (e : Evidence) :
    review check_14f0bb271a82_23 e = finding check_14f0bb271a82_23.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_23.office check_14f0bb271a82_23.remit = .yes :=
  seen_iff check_14f0bb271a82_23 e
example : tests check_14f0bb271a82_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十四条（节选）　县级以上人民政府及其环境保护、水行政、国土资源、农业等部门应当在各自的职责范围内，加强对本行政区域内入海河流源头和流域水污染防治的监督管理工作，实行入海河流交接断面水质保护管理负责制，确保入海河流水质不超过国家和自治区规定的水污染物排放标准和重点水污染物排放总量控制指标。
机构身份与应办事项记录
-/
def check_14f0bb271a82_24 : Rule :=
  ⟨"县级以上人民政府及其环境保护、水行政、国土资源、农业等部门", "在各自的职责范围内，加强对本行政区域内入海河流源头和流域水污染防治的监督管理工作，实行入海河流交接断面水质保护管理负责制，确保入海河流水质不超过国家和自治区规定的水污染物排放标准和重点水污染物排放总量控制指标", .duty⟩
theorem rule_14f0bb271a82_24 (e : Evidence) :
    review check_14f0bb271a82_24 e = finding check_14f0bb271a82_24.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_24.office check_14f0bb271a82_24.remit = .yes :=
  seen_iff check_14f0bb271a82_24 e
example : tests check_14f0bb271a82_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十八条（节选）　沿海县级以上人民政府应当建设和完善沿海城镇污水集中处理设施，实行污水集中处理，达标排放。
机构身份与应办事项记录
-/
def check_14f0bb271a82_28 : Rule :=
  ⟨"沿海县级以上人民政府", "建设和完善沿海城镇污水集中处理设施，实行污水集中处理，达标排放", .duty⟩
theorem rule_14f0bb271a82_28 (e : Evidence) :
    review check_14f0bb271a82_28 e = finding check_14f0bb271a82_28.role true ↔ e.sameCase = true ∧
    e.identity check_14f0bb271a82_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f0bb271a82_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f0bb271a82_28.office check_14f0bb271a82_28.remit = .yes :=
  seen_iff check_14f0bb271a82_28 e
example : tests check_14f0bb271a82_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四条（节选）　各级人民政府应当加强对消费者权益保护工作的领导，组织、协调和督促有关行政部门依法履行保护消费者合法权益的职责。
机构身份与应办事项记录
-/
def check_806d2f66e240_4 : Rule :=
  ⟨"各级人民政府", "加强对消费者权益保护工作的领导，组织、协调和督促有关行政部门依法履行保护消费者合法权益的职责", .duty⟩
theorem rule_806d2f66e240_4 (e : Evidence) :
    review check_806d2f66e240_4 e = finding check_806d2f66e240_4.role true ↔ e.sameCase = true ∧
    e.identity check_806d2f66e240_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_806d2f66e240_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_806d2f66e240_4.office check_806d2f66e240_4.remit = .yes :=
  seen_iff check_806d2f66e240_4 e
example : tests check_806d2f66e240_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十九条（节选）　商品房经营者应当在商品房销售合同中列明商品房的地址、土地使用期限、容积率、绿化率、建筑结构、建筑面积、套内建筑面积、交付标准、装饰标准、计价方式、付款方式、交付使用日期、配套设施、产权证书办理、前期物业管理等内容。
机构身份与应办事项记录
-/
def check_806d2f66e240_29 : Rule :=
  ⟨"商品房经营者", "在商品房销售合同中列明商品房的地址、土地使用期限、容积率、绿化率、建筑结构、建筑面积、套内建筑面积、交付标准、装饰标准、计价方式、付款方式、交付使用日期、配套设施、产权证书办理、前期物业管理等内容", .duty⟩
theorem rule_806d2f66e240_29 (e : Evidence) :
    review check_806d2f66e240_29 e = finding check_806d2f66e240_29.role true ↔ e.sameCase = true ∧
    e.identity check_806d2f66e240_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_806d2f66e240_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_806d2f66e240_29.office check_806d2f66e240_29.remit = .yes :=
  seen_iff check_806d2f66e240_29 e
example : tests check_806d2f66e240_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十二条（节选）　物业服务经营者应当与业主或者业主委员会订立物业服务合同，书面约定物业服务等级、服务内容、服务标准、收费标准、长期空置物业的管理、电梯日常维护保养和维修、违约责任等内容。
机构身份与应办事项记录
-/
def check_806d2f66e240_32 : Rule :=
  ⟨"物业服务经营者", "与业主或者业主委员会订立物业服务合同，书面约定物业服务等级、服务内容、服务标准、收费标准、长期空置物业的管理、电梯日常维护保养和维修、违约责任等内容", .duty⟩
theorem rule_806d2f66e240_32 (e : Evidence) :
    review check_806d2f66e240_32 e = finding check_806d2f66e240_32.role true ↔ e.sameCase = true ∧
    e.identity check_806d2f66e240_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_806d2f66e240_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_806d2f66e240_32.office check_806d2f66e240_32.remit = .yes :=
  seen_iff check_806d2f66e240_32 e
example : tests check_806d2f66e240_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十七条（节选）　食品生产经营者应当依照法律、法规和食品安全标准从事生产经营活动，按照食品安全标准向消费者提供食品。
机构身份与应办事项记录
-/
def check_806d2f66e240_37 : Rule :=
  ⟨"食品生产经营者", "依照法律、法规和食品安全标准从事生产经营活动，按照食品安全标准向消费者提供食品", .duty⟩
theorem rule_806d2f66e240_37 (e : Evidence) :
    review check_806d2f66e240_37 e = finding check_806d2f66e240_37.role true ↔ e.sameCase = true ∧
    e.identity check_806d2f66e240_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_806d2f66e240_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_806d2f66e240_37.office check_806d2f66e240_37.remit = .yes :=
  seen_iff check_806d2f66e240_37 e
example : tests check_806d2f66e240_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十条（节选）　县级以上人民政府应当对消费者权益保护委员会履行法定职责予以支持，将所需经费列入本级预算。
机构身份与应办事项记录
-/
def check_806d2f66e240_50 : Rule :=
  ⟨"县级以上人民政府", "对消费者权益保护委员会履行法定职责予以支持，将所需经费列入本级预算", .duty⟩
theorem rule_806d2f66e240_50 (e : Evidence) :
    review check_806d2f66e240_50 e = finding check_806d2f66e240_50.role true ↔ e.sameCase = true ∧
    e.identity check_806d2f66e240_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_806d2f66e240_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_806d2f66e240_50.office check_806d2f66e240_50.remit = .yes :=
  seen_iff check_806d2f66e240_50 e
example : tests check_806d2f66e240_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四条（节选）　县级以上有关人民政府应当将港口产业作为基础性、服务性产业纳入国民经济和社会发展规划，采取促进港口发展的政策措施。
机构身份与应办事项记录
-/
def check_e68db408a5d3_4 : Rule :=
  ⟨"县级以上有关人民政府", "将港口产业作为基础性、服务性产业纳入国民经济和社会发展规划，采取促进港口发展的政策措施", .duty⟩
theorem rule_e68db408a5d3_4 (e : Evidence) :
    review check_e68db408a5d3_4 e = finding check_e68db408a5d3_4.role true ↔ e.sameCase = true ∧
    e.identity check_e68db408a5d3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e68db408a5d3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e68db408a5d3_4.office check_e68db408a5d3_4.remit = .yes :=
  seen_iff check_e68db408a5d3_4 e
example : tests check_e68db408a5d3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第五条（节选）　县级以上有关人民政府应当保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护。
机构身份与应办事项记录
-/
def check_e68db408a5d3_5 : Rule :=
  ⟨"县级以上有关人民政府", "保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护", .duty⟩
theorem rule_e68db408a5d3_5 (e : Evidence) :
    review check_e68db408a5d3_5 e = finding check_e68db408a5d3_5.role true ↔ e.sameCase = true ∧
    e.identity check_e68db408a5d3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e68db408a5d3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e68db408a5d3_5.office check_e68db408a5d3_5.remit = .yes :=
  seen_iff check_e68db408a5d3_5 e
example : tests check_e68db408a5d3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十九条（节选）　港口行政管理部门应当会同有关部门积极推进港口信息建设，为港口经营人、旅客、货主、船舶等提供信息咨询服务。
机构身份与应办事项记录
-/
def check_e68db408a5d3_29 : Rule :=
  ⟨"港口行政管理部门", "会同有关部门积极推进港口信息建设，为港口经营人、旅客、货主、船舶等提供信息咨询服务", .duty⟩
theorem rule_e68db408a5d3_29 (e : Evidence) :
    review check_e68db408a5d3_29 e = finding check_e68db408a5d3_29.role true ↔ e.sameCase = true ∧
    e.identity check_e68db408a5d3_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e68db408a5d3_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e68db408a5d3_29.office check_e68db408a5d3_29.remit = .yes :=
  seen_iff check_e68db408a5d3_29 e
example : tests check_e68db408a5d3_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十六条（节选）　引航机构应当建立引航规程和管理制度，提供安全引航服务，按照规定计收和使用引航费。
机构身份与应办事项记录
-/
def check_e68db408a5d3_36 : Rule :=
  ⟨"引航机构", "建立引航规程和管理制度，提供安全引航服务，按照规定计收和使用引航费", .duty⟩
theorem rule_e68db408a5d3_36 (e : Evidence) :
    review check_e68db408a5d3_36 e = finding check_e68db408a5d3_36.role true ↔ e.sameCase = true ∧
    e.identity check_e68db408a5d3_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e68db408a5d3_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e68db408a5d3_36.office check_e68db408a5d3_36.remit = .yes :=
  seen_iff check_e68db408a5d3_36 e
example : tests check_e68db408a5d3_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十八条（节选）　港口行政管理部门应当建立港口工程建设市场信用管理体系，将从业单位、主要从业人员在港口建设活动中的信用情况进行记录。
机构身份与应办事项记录
-/
def check_e68db408a5d3_38 : Rule :=
  ⟨"港口行政管理部门", "建立港口工程建设市场信用管理体系，将从业单位、主要从业人员在港口建设活动中的信用情况进行记录", .duty⟩
theorem rule_e68db408a5d3_38 (e : Evidence) :
    review check_e68db408a5d3_38 e = finding check_e68db408a5d3_38.role true ↔ e.sameCase = true ∧
    e.identity check_e68db408a5d3_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e68db408a5d3_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e68db408a5d3_38.office check_e68db408a5d3_38.remit = .yes :=
  seen_iff check_e68db408a5d3_38 e
example : tests check_e68db408a5d3_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第五条（节选）　县级以上人民政府应当将湿地保护纳入本级国民经济和社会发展规划，并将湿地保护经费和湿地生态补偿经费纳入同级财政预算。
机构身份与应办事项记录
-/
def check_36065208b626_5 : Rule :=
  ⟨"县级以上人民政府", "将湿地保护纳入本级国民经济和社会发展规划，并将湿地保护经费和湿地生态补偿经费纳入同级财政预算", .duty⟩
theorem rule_36065208b626_5 (e : Evidence) :
    review check_36065208b626_5 e = finding check_36065208b626_5.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_5.office check_36065208b626_5.remit = .yes :=
  seen_iff check_36065208b626_5 e
example : tests check_36065208b626_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第七条（节选）　县级以上人民政府应当加强对湿地保护工作的领导，建立综合协调机制，协调解决湿地保护工作中的重大问题。
机构身份与应办事项记录
-/
def check_36065208b626_7 : Rule :=
  ⟨"县级以上人民政府", "加强对湿地保护工作的领导，建立综合协调机制，协调解决湿地保护工作中的重大问题", .duty⟩
theorem rule_36065208b626_7 (e : Evidence) :
    review check_36065208b626_7 e = finding check_36065208b626_7.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_7.office check_36065208b626_7.remit = .yes :=
  seen_iff check_36065208b626_7 e
example : tests check_36065208b626_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
