import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第六条（节选）　教育行政部门、学校应当对学生进行环境保护知识的宣传教育，增强学生参与乡村清洁活动的意识。
机构身份与应办事项记录
-/
def check_aa0fa60bb8b3_6 : Rule :=
  ⟨"教育行政部门、学校", "对学生进行环境保护知识的宣传教育，增强学生参与乡村清洁活动的意识", .duty⟩
theorem rule_aa0fa60bb8b3_6 (e : Evidence) :
    review check_aa0fa60bb8b3_6 e = finding check_aa0fa60bb8b3_6.role true ↔ e.sameCase = true ∧
    e.identity check_aa0fa60bb8b3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa0fa60bb8b3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa0fa60bb8b3_6.office check_aa0fa60bb8b3_6.remit = .yes :=
  seen_iff check_aa0fa60bb8b3_6 e
example : tests check_aa0fa60bb8b3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第四条（节选）　乡（镇）人民政府负责本辖区名城保护管理的日常工作，建立保护管理联动机制，加强巡查、维护、宣传和监督。
机构身份与职责记录
-/
def check_5fc6dee5a2ec_4 : Rule :=
  ⟨"乡（镇）人民政府", "本辖区名城保护管理的日常工作，建立保护管理联动机制，加强巡查、维护、宣传和监督", .responsible⟩
theorem rule_5fc6dee5a2ec_4 (e : Evidence) :
    review check_5fc6dee5a2ec_4 e = finding check_5fc6dee5a2ec_4.role true ↔ e.sameCase = true ∧
    e.identity check_5fc6dee5a2ec_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fc6dee5a2ec_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fc6dee5a2ec_4.office check_5fc6dee5a2ec_4.remit = .yes :=
  seen_iff check_5fc6dee5a2ec_4 e
example : tests check_5fc6dee5a2ec_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第九条（节选）　县人民政府应当组织开展历史文化资源普查工作，对符合认定条件的保护对象按程序认定。
机构身份与应办事项记录
-/
def check_5fc6dee5a2ec_9 : Rule :=
  ⟨"县人民政府", "组织开展历史文化资源普查工作，对符合认定条件的保护对象按程序认定", .duty⟩
theorem rule_5fc6dee5a2ec_9 (e : Evidence) :
    review check_5fc6dee5a2ec_9 e = finding check_5fc6dee5a2ec_9.role true ↔ e.sameCase = true ∧
    e.identity check_5fc6dee5a2ec_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fc6dee5a2ec_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fc6dee5a2ec_9.office check_5fc6dee5a2ec_9.remit = .yes :=
  seen_iff check_5fc6dee5a2ec_9 e
example : tests check_5fc6dee5a2ec_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十一条（节选）　县级人民政府应当调整优化名城业态布局，突出以居住、文化、旅游、康养、教育、卫生、商贸为主的城镇功能定位。
机构身份与应办事项记录
-/
def check_5fc6dee5a2ec_21 : Rule :=
  ⟨"县级人民政府", "调整优化名城业态布局，突出以居住、文化、旅游、康养、教育、卫生、商贸为主的城镇功能定位", .duty⟩
theorem rule_5fc6dee5a2ec_21 (e : Evidence) :
    review check_5fc6dee5a2ec_21 e = finding check_5fc6dee5a2ec_21.role true ↔ e.sameCase = true ∧
    e.identity check_5fc6dee5a2ec_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fc6dee5a2ec_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fc6dee5a2ec_21.office check_5fc6dee5a2ec_21.remit = .yes :=
  seen_iff check_5fc6dee5a2ec_21 e
example : tests check_5fc6dee5a2ec_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十四条（节选）　县人民政府应当保护传统街市文化习俗，支持开展民俗文化活动，鼓励单位和个人在符合相关保护要求的基础上，合理利用历史建筑等开设博物馆、陈列馆、艺术馆、文化书屋、乡土文化馆等公共文化场所，进行文化遗产展示，开办民宿、客栈、茶舍等旅游休闲服务场所。
机构身份与应办事项记录
-/
def check_5fc6dee5a2ec_24 : Rule :=
  ⟨"县人民政府", "保护传统街市文化习俗，支持开展民俗文化活动，鼓励单位和个人在符合相关保护要求的基础上，合理利用历史建筑等开设博物馆、陈列馆、艺术馆、文化书屋、乡土文化馆等公共文化场所，进行文化遗产展示，开办民宿、客栈、茶舍等旅游休闲服务场所", .duty⟩
theorem rule_5fc6dee5a2ec_24 (e : Evidence) :
    review check_5fc6dee5a2ec_24 e = finding check_5fc6dee5a2ec_24.role true ↔ e.sameCase = true ∧
    e.identity check_5fc6dee5a2ec_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fc6dee5a2ec_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fc6dee5a2ec_24.office check_5fc6dee5a2ec_24.remit = .yes :=
  seen_iff check_5fc6dee5a2ec_24 e
example : tests check_5fc6dee5a2ec_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十九条（节选）　县人民政府应当根据本条例制定实施办法。
机构身份与应办事项记录
-/
def check_5fc6dee5a2ec_29 : Rule :=
  ⟨"县人民政府", "根据本条例制定实施办法", .duty⟩
theorem rule_5fc6dee5a2ec_29 (e : Evidence) :
    review check_5fc6dee5a2ec_29 e = finding check_5fc6dee5a2ec_29.role true ↔ e.sameCase = true ∧
    e.identity check_5fc6dee5a2ec_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fc6dee5a2ec_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fc6dee5a2ec_29.office check_5fc6dee5a2ec_29.remit = .yes :=
  seen_iff check_5fc6dee5a2ec_29 e
example : tests check_5fc6dee5a2ec_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十五条（节选）　民宿经营者应当尊重当地民俗文化，遵守村规民约、居民公约，爱护环境卫生，保护历史文化和生态环境，共同维护发展环境，保持融洽的社区关系。
机构身份与应办事项记录
-/
def check_49f3d306932f_15 : Rule :=
  ⟨"民宿经营者", "尊重当地民俗文化，遵守村规民约、居民公约，爱护环境卫生，保护历史文化和生态环境，共同维护发展环境，保持融洽的社区关系", .duty⟩
theorem rule_49f3d306932f_15 (e : Evidence) :
    review check_49f3d306932f_15 e = finding check_49f3d306932f_15.role true ↔ e.sameCase = true ∧
    e.identity check_49f3d306932f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49f3d306932f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49f3d306932f_15.office check_49f3d306932f_15.remit = .yes :=
  seen_iff check_49f3d306932f_15 e
example : tests check_49f3d306932f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十一条（节选）　民宿行业社会组织应当加强行业自律，为会员提供信息咨询、产品推广、培训交流、矛盾化解、争议调解等服务，维护会员的合法权益和市场公平竞争秩序。
机构身份与应办事项记录
-/
def check_49f3d306932f_21 : Rule :=
  ⟨"民宿行业社会组织", "加强行业自律，为会员提供信息咨询、产品推广、培训交流、矛盾化解、争议调解等服务，维护会员的合法权益和市场公平竞争秩序", .duty⟩
theorem rule_49f3d306932f_21 (e : Evidence) :
    review check_49f3d306932f_21 e = finding check_49f3d306932f_21.role true ↔ e.sameCase = true ∧
    e.identity check_49f3d306932f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49f3d306932f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49f3d306932f_21.office check_49f3d306932f_21.remit = .yes :=
  seen_iff check_49f3d306932f_21 e
example : tests check_49f3d306932f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十四条（节选）　文化旅游部门应当引导民宿经营者按照国家标准、行业标准规范经营管理，提升服务质量，积极参与国家等级旅游民宿标准化考核评定。
机构身份与应办事项记录
-/
def check_49f3d306932f_24 : Rule :=
  ⟨"文化旅游部门", "引导民宿经营者按照国家标准、行业标准规范经营管理，提升服务质量，积极参与国家等级旅游民宿标准化考核评定", .duty⟩
theorem rule_49f3d306932f_24 (e : Evidence) :
    review check_49f3d306932f_24 e = finding check_49f3d306932f_24.role true ↔ e.sameCase = true ∧
    e.identity check_49f3d306932f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49f3d306932f_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49f3d306932f_24.office check_49f3d306932f_24.remit = .yes :=
  seen_iff check_49f3d306932f_24 e
example : tests check_49f3d306932f_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十五条（节选）　文化旅游部门应当做好民宿产品宣传推广工作，广泛开展宣传推介活动。
机构身份与应办事项记录
-/
def check_49f3d306932f_25 : Rule :=
  ⟨"文化旅游部门", "做好民宿产品宣传推广工作，广泛开展宣传推介活动", .duty⟩
theorem rule_49f3d306932f_25 (e : Evidence) :
    review check_49f3d306932f_25 e = finding check_49f3d306932f_25.role true ↔ e.sameCase = true ∧
    e.identity check_49f3d306932f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49f3d306932f_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49f3d306932f_25.office check_49f3d306932f_25.remit = .yes :=
  seen_iff check_49f3d306932f_25 e
example : tests check_49f3d306932f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处负责做好辖区内非物质文化遗产保护的相关工作。
机构身份与职责记录
-/
def check_c2540e3171f2_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "做好辖区内非物质文化遗产保护的相关工作", .responsible⟩
theorem rule_c2540e3171f2_6 (e : Evidence) :
    review check_c2540e3171f2_6 e = finding check_c2540e3171f2_6.role true ↔ e.sameCase = true ∧
    e.identity check_c2540e3171f2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2540e3171f2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2540e3171f2_6.office check_c2540e3171f2_6.remit = .yes :=
  seen_iff check_c2540e3171f2_6 e
example : tests check_c2540e3171f2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第九条（节选）　其他有关部门可以对其工作领域内的非物质文化遗产进行调查，在调查结束后及时将实物图片、资料复制件汇交同级文化行政主管部门。
机构身份与可选事项记录
-/
def check_c2540e3171f2_9 : Rule :=
  ⟨"其他有关部门", "对其工作领域内的非物质文化遗产进行调查，在调查结束后及时将实物图片、资料复制件汇交同级文化行政主管部门", .permission⟩
theorem rule_c2540e3171f2_9 (e : Evidence) :
    review check_c2540e3171f2_9 e = finding check_c2540e3171f2_9.role true ↔ e.sameCase = true ∧
    e.identity check_c2540e3171f2_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2540e3171f2_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2540e3171f2_9.office check_c2540e3171f2_9.remit = .yes :=
  seen_iff check_c2540e3171f2_9 e
example : tests check_c2540e3171f2_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十条（节选）　国家级文化生态保护区管理机构负责统筹推进保护区的建设工作，实施保护区总体规划，建立严格的管理制度，保持重点区域和重要场所的历史风貌。
机构身份与职责记录
-/
def check_c2540e3171f2_30 : Rule :=
  ⟨"国家级文化生态保护区管理机构", "统筹推进保护区的建设工作，实施保护区总体规划，建立严格的管理制度，保持重点区域和重要场所的历史风貌", .responsible⟩
theorem rule_c2540e3171f2_30 (e : Evidence) :
    review check_c2540e3171f2_30 e = finding check_c2540e3171f2_30.role true ↔ e.sameCase = true ∧
    e.identity check_c2540e3171f2_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2540e3171f2_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2540e3171f2_30.office check_c2540e3171f2_30.remit = .yes :=
  seen_iff check_c2540e3171f2_30 e
example : tests check_c2540e3171f2_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
