import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十五条（节选）　县级以上人民政府人力资源和社会保障部门会同同级地方总工会和企业方面代表建立的劳动关系三方协调会议制度，就涉及企业民主管理的重要问题进行研究，协商解决有关重大问题。
明示公共机构与工作事项核对
-/
def check_a57eea822575_45 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "会同同级地方总工会和企业方面代表建立的劳动关系三方协调会议制度，就涉及企业民主管理的重要问题进行研究，协商解决有关重大问题", .responsible⟩
theorem rule_a57eea822575_45 (e : Evidence) :
    review check_a57eea822575_45 e = finding check_a57eea822575_45.role true ↔ e.sameCase = true ∧
    e.identity check_a57eea822575_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a57eea822575_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a57eea822575_45.office check_a57eea822575_45.remit = .yes :=
  seen_iff check_a57eea822575_45 e
example : tests check_a57eea822575_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第七条（节选）　检察机关和监察机关办理举报案件应建立回避制度。
明示公共机构与工作事项核对
-/
def check_16e73e429b23_7 : Rule :=
  ⟨"检察机关和监察机关", "办理举报案件应建立回避制度", .responsible⟩
theorem rule_16e73e429b23_7 (e : Evidence) :
    review check_16e73e429b23_7 e = finding check_16e73e429b23_7.role true ↔ e.sameCase = true ∧
    e.identity check_16e73e429b23_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16e73e429b23_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16e73e429b23_7.office check_16e73e429b23_7.remit = .yes :=
  seen_iff check_16e73e429b23_7 e
example : tests check_16e73e429b23_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十条（节选）　常务委员会对本行政区域内不属于本级人民政府管理的国家机关和企业、事业单位遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况依法实施监督。
明示公共机构与工作事项核对
-/
def check_4c700194e7f5_10 : Rule :=
  ⟨"常务委员会", "对本行政区域内不属于本级人民政府管理的国家机关和企业、事业单位遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况依法实施监督", .responsible⟩
theorem rule_4c700194e7f5_10 (e : Evidence) :
    review check_4c700194e7f5_10 e = finding check_4c700194e7f5_10.role true ↔ e.sameCase = true ∧
    e.identity check_4c700194e7f5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4c700194e7f5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4c700194e7f5_10.office check_4c700194e7f5_10.remit = .yes :=
  seen_iff check_4c700194e7f5_10 e
example : tests check_4c700194e7f5_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十二条（节选）　网信部门、公安部门、通信管理部门和其他有关部门在各自职责范围内落实国家数据安全审查制度，建立健全数据安全保护体系，加强数据安全保护和监督管理工作。
明示公共机构与工作事项核对
-/
def check_c9e07fee6bf6_42 : Rule :=
  ⟨"网信部门、公安部门、通信管理部门和其他有关部门", "在各自职责范围内落实国家数据安全审查制度，建立健全数据安全保护体系，加强数据安全保护和监督管理工作", .responsible⟩
theorem rule_c9e07fee6bf6_42 (e : Evidence) :
    review check_c9e07fee6bf6_42 e = finding check_c9e07fee6bf6_42.role true ↔ e.sameCase = true ∧
    e.identity check_c9e07fee6bf6_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c9e07fee6bf6_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c9e07fee6bf6_42.office check_c9e07fee6bf6_42.remit = .yes :=
  seen_iff check_c9e07fee6bf6_42 e
example : tests check_c9e07fee6bf6_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第二十三条（节选）　县级以上人民政府教育行政部门依法履行中小学教师的招聘录用、职务评聘、培养培训、交流和考核等管理职能，并在教师职务评聘、培养培训、骨干选拔等方面向薄弱学校倾斜。
明示公共机构与工作事项核对
-/
def check_32660792da83_23 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "依法履行中小学教师的招聘录用、职务评聘、培养培训、交流和考核等管理职能，并在教师职务评聘、培养培训、骨干选拔等方面向薄弱学校倾斜", .responsible⟩
theorem rule_32660792da83_23 (e : Evidence) :
    review check_32660792da83_23 e = finding check_32660792da83_23.role true ↔ e.sameCase = true ∧
    e.identity check_32660792da83_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32660792da83_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32660792da83_23.office check_32660792da83_23.remit = .yes :=
  seen_iff check_32660792da83_23 e
example : tests check_32660792da83_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第六条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
明示公共机构与工作事项核对
-/
def check_0f9032ecef29_6 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则", .responsible⟩
theorem rule_0f9032ecef29_6 (e : Evidence) :
    review check_0f9032ecef29_6 e = finding check_0f9032ecef29_6.role true ↔ e.sameCase = true ∧
    e.identity check_0f9032ecef29_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0f9032ecef29_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0f9032ecef29_6.office check_0f9032ecef29_6.remit = .yes :=
  seen_iff check_0f9032ecef29_6 e
example : tests check_0f9032ecef29_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三十一条（节选）　县级以上档案主管部门指导和推动档案服务企业成立相关行业组织，推动行业公平竞争和有序发展。
明示公共机构与工作事项核对
-/
def check_2e0a6486a30a_31 : Rule :=
  ⟨"县级以上档案主管部门", "指导和推动档案服务企业成立相关行业组织，推动行业公平竞争和有序发展", .responsible⟩
theorem rule_2e0a6486a30a_31 (e : Evidence) :
    review check_2e0a6486a30a_31 e = finding check_2e0a6486a30a_31.role true ↔ e.sameCase = true ∧
    e.identity check_2e0a6486a30a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e0a6486a30a_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e0a6486a30a_31.office check_2e0a6486a30a_31.remit = .yes :=
  seen_iff check_2e0a6486a30a_31 e
example : tests check_2e0a6486a30a_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第四条（节选）　县级以上人民政府有关部门依法组织、管理本部门职责范围内的统计工作，实施统计调查，在统计业务上受本级人民政府统计机构的指导。
明示公共机构与工作事项核对
-/
def check_dcaaf31cb32e_4 : Rule :=
  ⟨"县级以上人民政府有关部门", "依法组织、管理本部门职责范围内的统计工作，实施统计调查，在统计业务上受本级人民政府统计机构的指导", .responsible⟩
theorem rule_dcaaf31cb32e_4 (e : Evidence) :
    review check_dcaaf31cb32e_4 e = finding check_dcaaf31cb32e_4.role true ↔ e.sameCase = true ∧
    e.identity check_dcaaf31cb32e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcaaf31cb32e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcaaf31cb32e_4.office check_dcaaf31cb32e_4.remit = .yes :=
  seen_iff check_dcaaf31cb32e_4 e
example : tests check_dcaaf31cb32e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十四条（节选）　网信部门负责统筹协调未成年人网络保护工作，新闻出版、教育、电信、公安、民政、文化和旅游、卫生健康、市场监督管理、广播电视等有关部门按照各自职责做好未成年人网络保护相关工作。
明示公共机构与工作事项核对
-/
def check_c64f875be52e_34 : Rule :=
  ⟨"网信部门", "负责统筹协调未成年人网络保护工作，新闻出版、教育、电信、公安、民政、文化和旅游、卫生健康、市场监督管理、广播电视等有关部门按照各自职责做好未成年人网络保护相关工作", .responsible⟩
theorem rule_c64f875be52e_34 (e : Evidence) :
    review check_c64f875be52e_34 e = finding check_c64f875be52e_34.role true ↔ e.sameCase = true ∧
    e.identity check_c64f875be52e_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c64f875be52e_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c64f875be52e_34.office check_c64f875be52e_34.remit = .yes :=
  seen_iff check_c64f875be52e_34 e
example : tests check_c64f875be52e_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第八条（节选）　各级人民政府和有关部门对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_37b92f9c4313_8 : Rule :=
  ⟨"各级人民政府和有关部门", "对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，给予表彰和奖励", .responsible⟩
theorem rule_37b92f9c4313_8 (e : Evidence) :
    review check_37b92f9c4313_8 e = finding check_37b92f9c4313_8.role true ↔ e.sameCase = true ∧
    e.identity check_37b92f9c4313_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_37b92f9c4313_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_37b92f9c4313_8.office check_37b92f9c4313_8.remit = .yes :=
  seen_iff check_37b92f9c4313_8 e
example : tests check_37b92f9c4313_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十九条（节选）　各级人民政府和有关部门鼓励、帮助残疾人参加文化、体育、娱乐活动，指导城乡基层组织开展残疾人群众性文化、体育、娱乐活动。
明示公共机构与工作事项核对
-/
def check_37b92f9c4313_29 : Rule :=
  ⟨"各级人民政府和有关部门", "鼓励、帮助残疾人参加文化、体育、娱乐活动，指导城乡基层组织开展残疾人群众性文化、体育、娱乐活动", .responsible⟩
theorem rule_37b92f9c4313_29 (e : Evidence) :
    review check_37b92f9c4313_29 e = finding check_37b92f9c4313_29.role true ↔ e.sameCase = true ∧
    e.identity check_37b92f9c4313_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_37b92f9c4313_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_37b92f9c4313_29.office check_37b92f9c4313_29.remit = .yes :=
  seen_iff check_37b92f9c4313_29 e
example : tests check_37b92f9c4313_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十七条（节选）　市场监督管理部门依法对生产、流通领域的消防产品质量实施监督检查。
明示公共机构与工作事项核对
-/
def check_797aea3f5e44_17 : Rule :=
  ⟨"市场监督管理部门", "依法对生产、流通领域的消防产品质量实施监督检查", .responsible⟩
theorem rule_797aea3f5e44_17 (e : Evidence) :
    review check_797aea3f5e44_17 e = finding check_797aea3f5e44_17.role true ↔ e.sameCase = true ∧
    e.identity check_797aea3f5e44_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_797aea3f5e44_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_797aea3f5e44_17.office check_797aea3f5e44_17.remit = .yes :=
  seen_iff check_797aea3f5e44_17 e
example : tests check_797aea3f5e44_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第三条（节选）　县级以上人民政府对设立在本行政区域内不属于本级人民政府管理的行政机关和组织执行法律、法规情况依法进行监督。
明示公共机构与工作事项核对
-/
def check_8caffbd33df9_3 : Rule :=
  ⟨"县级以上人民政府", "对设立在本行政区域内不属于本级人民政府管理的行政机关和组织执行法律、法规情况依法进行监督", .responsible⟩
theorem rule_8caffbd33df9_3 (e : Evidence) :
    review check_8caffbd33df9_3 e = finding check_8caffbd33df9_3.role true ↔ e.sameCase = true ∧
    e.identity check_8caffbd33df9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8caffbd33df9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8caffbd33df9_3.office check_8caffbd33df9_3.remit = .yes :=
  seen_iff check_8caffbd33df9_3 e
example : tests check_8caffbd33df9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第八条（节选）　县级以上人民政府审计部门依法对预算执行、决算进行审计监督。
明示公共机构与工作事项核对
-/
def check_b59635758246_8 : Rule :=
  ⟨"县级以上人民政府审计部门", "依法对预算执行、决算进行审计监督", .responsible⟩
theorem rule_b59635758246_8 (e : Evidence) :
    review check_b59635758246_8 e = finding check_b59635758246_8.role true ↔ e.sameCase = true ∧
    e.identity check_b59635758246_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b59635758246_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b59635758246_8.office check_b59635758246_8.remit = .yes :=
  seen_iff check_b59635758246_8 e
example : tests check_b59635758246_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十四条（节选）　县级以上人民政府卫生行政部门会同同级食品安全监督管理等部门，根据国家食品安全风险监测计划，制定、调整本行政区域的食品安全风险监测方案，报上一级人民政府卫生行政部门备案并实施。
明示公共机构与工作事项核对
-/
def check_fc44524b33ec_54 : Rule :=
  ⟨"县级以上人民政府卫生行政部门", "会同同级食品安全监督管理等部门，根据国家食品安全风险监测计划，制定、调整本行政区域的食品安全风险监测方案，报上一级人民政府卫生行政部门备案并实施", .responsible⟩
theorem rule_fc44524b33ec_54 (e : Evidence) :
    review check_fc44524b33ec_54 e = finding check_fc44524b33ec_54.role true ↔ e.sameCase = true ∧
    e.identity check_fc44524b33ec_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc44524b33ec_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc44524b33ec_54.office check_fc44524b33ec_54.remit = .yes :=
  seen_iff check_fc44524b33ec_54 e
example : tests check_fc44524b33ec_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
