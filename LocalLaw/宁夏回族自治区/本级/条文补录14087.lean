import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十条（节选）　县级以上人民政府建设行政主管部门应当对政府投资的建设工程项目概算、预算的编制进行管理和审查，控制政府投资建设工程项目的工程造价。
机构身份与应办事项记录
-/
def check_dc8ed44634e3_20 : Rule :=
  ⟨"县级以上人民政府建设行政主管部门", "对政府投资的建设工程项目概算、预算的编制进行管理和审查，控制政府投资建设工程项目的工程造价", .duty⟩
theorem rule_dc8ed44634e3_20 (e : Evidence) :
    review check_dc8ed44634e3_20 e = finding check_dc8ed44634e3_20.role true ↔ e.sameCase = true ∧
    e.identity check_dc8ed44634e3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc8ed44634e3_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc8ed44634e3_20.office check_dc8ed44634e3_20.remit = .yes :=
  seen_iff check_dc8ed44634e3_20 e
example : tests check_dc8ed44634e3_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十二条（节选）　建设行政主管部门应当对政府投资工程执行建设工程造价依据、招标投标、合同履行和建设工程结算等情况进行监督检查。
机构身份与应办事项记录
-/
def check_dc8ed44634e3_32 : Rule :=
  ⟨"建设行政主管部门", "对政府投资工程执行建设工程造价依据、招标投标、合同履行和建设工程结算等情况进行监督检查", .duty⟩
theorem rule_dc8ed44634e3_32 (e : Evidence) :
    review check_dc8ed44634e3_32 e = finding check_dc8ed44634e3_32.role true ↔ e.sameCase = true ∧
    e.identity check_dc8ed44634e3_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc8ed44634e3_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc8ed44634e3_32.office check_dc8ed44634e3_32.remit = .yes :=
  seen_iff check_dc8ed44634e3_32 e
example : tests check_dc8ed44634e3_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十三条（节选）　建设行政主管部门应当建立建设工程造价咨询企业和注册造价工程师信用记录制度。
机构身份与应办事项记录
-/
def check_dc8ed44634e3_33 : Rule :=
  ⟨"建设行政主管部门", "建立建设工程造价咨询企业和注册造价工程师信用记录制度", .duty⟩
theorem rule_dc8ed44634e3_33 (e : Evidence) :
    review check_dc8ed44634e3_33 e = finding check_dc8ed44634e3_33.role true ↔ e.sameCase = true ∧
    e.identity check_dc8ed44634e3_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc8ed44634e3_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc8ed44634e3_33.office check_dc8ed44634e3_33.remit = .yes :=
  seen_iff check_dc8ed44634e3_33 e
example : tests check_dc8ed44634e3_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第四条（节选）　县级以上人民政府应当加强对开发区工作的组织领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区建设和发展的政策措施，推动开发区健康有序发展。
机构身份与应办事项记录
-/
def check_85dc92405fb4_4 : Rule :=
  ⟨"县级以上人民政府", "加强对开发区工作的组织领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区建设和发展的政策措施，推动开发区健康有序发展", .duty⟩
theorem rule_85dc92405fb4_4 (e : Evidence) :
    review check_85dc92405fb4_4 e = finding check_85dc92405fb4_4.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_4.office check_85dc92405fb4_4.remit = .yes :=
  seen_iff check_85dc92405fb4_4 e
example : tests check_85dc92405fb4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十条（节选）　县级以上人民政府应当按照管理权限，完善开发区财政预算管理和独立核算机制，建立健全开发区投入和收益分配机制，支持和促进开发区可持续发展。
机构身份与应办事项记录
-/
def check_85dc92405fb4_10 : Rule :=
  ⟨"县级以上人民政府", "按照管理权限，完善开发区财政预算管理和独立核算机制，建立健全开发区投入和收益分配机制，支持和促进开发区可持续发展", .duty⟩
theorem rule_85dc92405fb4_10 (e : Evidence) :
    review check_85dc92405fb4_10 e = finding check_85dc92405fb4_10.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_10.office check_85dc92405fb4_10.remit = .yes :=
  seen_iff check_85dc92405fb4_10 e
example : tests check_85dc92405fb4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当加强开发区统计工作，建立健全开发区统计体系，统一规范统计口径、指标范围等内容，加大数据共享应用。
机构身份与应办事项记录
-/
def check_85dc92405fb4_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强开发区统计工作，建立健全开发区统计体系，统一规范统计口径、指标范围等内容，加大数据共享应用", .duty⟩
theorem rule_85dc92405fb4_11 (e : Evidence) :
    review check_85dc92405fb4_11 e = finding check_85dc92405fb4_11.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_11.office check_85dc92405fb4_11.remit = .yes :=
  seen_iff check_85dc92405fb4_11 e
example : tests check_85dc92405fb4_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十三条（节选）　县级以上人民政府和开发区管理机构应当深入推行“管委会＋公司”等运营模式。
机构身份与应办事项记录
-/
def check_85dc92405fb4_13 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "深入推行“管委会＋公司”等运营模式", .duty⟩
theorem rule_85dc92405fb4_13 (e : Evidence) :
    review check_85dc92405fb4_13 e = finding check_85dc92405fb4_13.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_13.office check_85dc92405fb4_13.remit = .yes :=
  seen_iff check_85dc92405fb4_13 e
example : tests check_85dc92405fb4_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十五条（节选）　设区的市人民政府应当根据自治区开发区发展总体规划编制本地区开发区发展规划并组织实施。
机构身份与应办事项记录
-/
def check_85dc92405fb4_15 : Rule :=
  ⟨"设区的市人民政府", "根据自治区开发区发展总体规划编制本地区开发区发展规划并组织实施", .duty⟩
theorem rule_85dc92405fb4_15 (e : Evidence) :
    review check_85dc92405fb4_15 e = finding check_85dc92405fb4_15.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_15.office check_85dc92405fb4_15.remit = .yes :=
  seen_iff check_85dc92405fb4_15 e
example : tests check_85dc92405fb4_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十六条（节选）　县级以上人民政府应当建立开发区用地保障和存量用地盘活机制，健全节约集约用地制度。
机构身份与应办事项记录
-/
def check_85dc92405fb4_16 : Rule :=
  ⟨"县级以上人民政府", "建立开发区用地保障和存量用地盘活机制，健全节约集约用地制度", .duty⟩
theorem rule_85dc92405fb4_16 (e : Evidence) :
    review check_85dc92405fb4_16 e = finding check_85dc92405fb4_16.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_16.office check_85dc92405fb4_16.remit = .yes :=
  seen_iff check_85dc92405fb4_16 e
example : tests check_85dc92405fb4_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十九条（节选）　设区的市级以上人民政府应当加强对开发区产业发展的统筹指导，坚持以制造业和生产性服务业为主的发展方向，根据功能区定位、资源禀赋和区位条件，合理优化产业布局，推动开发区产业特色化、集聚化发展。
机构身份与应办事项记录
-/
def check_85dc92405fb4_19 : Rule :=
  ⟨"设区的市级以上人民政府", "加强对开发区产业发展的统筹指导，坚持以制造业和生产性服务业为主的发展方向，根据功能区定位、资源禀赋和区位条件，合理优化产业布局，推动开发区产业特色化、集聚化发展", .duty⟩
theorem rule_85dc92405fb4_19 (e : Evidence) :
    review check_85dc92405fb4_19 e = finding check_85dc92405fb4_19.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_19.office check_85dc92405fb4_19.remit = .yes :=
  seen_iff check_85dc92405fb4_19 e
example : tests check_85dc92405fb4_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十条（节选）　县级以上人民政府和开发区管理机构应当围绕主导产业上下游引进和建设项目，延长、补齐、做强产业链，推动创新链、产业链、资金链、人才链融合发展，构建产业集群、要素集约、技术集成、服务集中的产业生态体系。
机构身份与应办事项记录
-/
def check_85dc92405fb4_20 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "围绕主导产业上下游引进和建设项目，延长、补齐、做强产业链，推动创新链、产业链、资金链、人才链融合发展，构建产业集群、要素集约、技术集成、服务集中的产业生态体系", .duty⟩
theorem rule_85dc92405fb4_20 (e : Evidence) :
    review check_85dc92405fb4_20 e = finding check_85dc92405fb4_20.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_20.office check_85dc92405fb4_20.remit = .yes :=
  seen_iff check_85dc92405fb4_20 e
example : tests check_85dc92405fb4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十一条（节选）　县级以上人民政府和开发区管理机构应当推动开发区数字化转型，支持企业加快智能化改造，建设智能工厂，打造智慧供应链，推进新一代信息技术与先进制造业融合。
机构身份与应办事项记录
-/
def check_85dc92405fb4_21 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "推动开发区数字化转型，支持企业加快智能化改造，建设智能工厂，打造智慧供应链，推进新一代信息技术与先进制造业融合", .duty⟩
theorem rule_85dc92405fb4_21 (e : Evidence) :
    review check_85dc92405fb4_21 e = finding check_85dc92405fb4_21.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_21.office check_85dc92405fb4_21.remit = .yes :=
  seen_iff check_85dc92405fb4_21 e
example : tests check_85dc92405fb4_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十二条（节选）　县级以上人民政府应当支持开发区布局建设科技基础设施、新型研发机构和产业科技创新联合体等，大力培育科技型企业。
机构身份与应办事项记录
-/
def check_85dc92405fb4_22 : Rule :=
  ⟨"县级以上人民政府", "支持开发区布局建设科技基础设施、新型研发机构和产业科技创新联合体等，大力培育科技型企业", .duty⟩
theorem rule_85dc92405fb4_22 (e : Evidence) :
    review check_85dc92405fb4_22 e = finding check_85dc92405fb4_22.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_22.office check_85dc92405fb4_22.remit = .yes :=
  seen_iff check_85dc92405fb4_22 e
example : tests check_85dc92405fb4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十四条（节选）　县级以上人民政府应当加大开发区科技创新经费投入，支持开发区建立健全科技成果转化机制，鼓励企业通过知识产权转让、许可、作价投资等方式吸纳转化技术成果，组织开展产学研用合作对接、创新创业大赛等各类创新活动，促进科技成果转化。
机构身份与应办事项记录
-/
def check_85dc92405fb4_24 : Rule :=
  ⟨"县级以上人民政府", "加大开发区科技创新经费投入，支持开发区建立健全科技成果转化机制，鼓励企业通过知识产权转让、许可、作价投资等方式吸纳转化技术成果，组织开展产学研用合作对接、创新创业大赛等各类创新活动，促进科技成果转化", .duty⟩
theorem rule_85dc92405fb4_24 (e : Evidence) :
    review check_85dc92405fb4_24 e = finding check_85dc92405fb4_24.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_24.office check_85dc92405fb4_24.remit = .yes :=
  seen_iff check_85dc92405fb4_24 e
example : tests check_85dc92405fb4_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十五条（节选）　县级以上人民政府和开发区管理机构应当坚持绿色发展理念，推进绿色循环低碳发展，推动企业清洁生产和节能降碳改造，促进开发区产业绿色转型。
机构身份与应办事项记录
-/
def check_85dc92405fb4_25 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "坚持绿色发展理念，推进绿色循环低碳发展，推动企业清洁生产和节能降碳改造，促进开发区产业绿色转型", .duty⟩
theorem rule_85dc92405fb4_25 (e : Evidence) :
    review check_85dc92405fb4_25 e = finding check_85dc92405fb4_25.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_25.office check_85dc92405fb4_25.remit = .yes :=
  seen_iff check_85dc92405fb4_25 e
example : tests check_85dc92405fb4_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十七条（节选）　县级以上人民政府和开发区管理机构应当创新招商引资模式，通过专业化招商、市场化招商、产业链招商等方式，推动高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业向开发区集聚。
机构身份与应办事项记录
-/
def check_85dc92405fb4_27 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "创新招商引资模式，通过专业化招商、市场化招商、产业链招商等方式，推动高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业向开发区集聚", .duty⟩
theorem rule_85dc92405fb4_27 (e : Evidence) :
    review check_85dc92405fb4_27 e = finding check_85dc92405fb4_27.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_27.office check_85dc92405fb4_27.remit = .yes :=
  seen_iff check_85dc92405fb4_27 e
example : tests check_85dc92405fb4_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当在体制创新、规划编制、要素保障、科技创新、基础设施建设等方面为开发区高质量发展提供支持和保障。
机构身份与应办事项记录
-/
def check_85dc92405fb4_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在体制创新、规划编制、要素保障、科技创新、基础设施建设等方面为开发区高质量发展提供支持和保障", .duty⟩
theorem rule_85dc92405fb4_29 (e : Evidence) :
    review check_85dc92405fb4_29 e = finding check_85dc92405fb4_29.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_29.office check_85dc92405fb4_29.remit = .yes :=
  seen_iff check_85dc92405fb4_29 e
example : tests check_85dc92405fb4_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十条（节选）　开发区管理机构应当建立健全开发区项目跟踪服务机制，推行帮办、代办制，为入驻企业提供全方位、全过程服务。
机构身份与应办事项记录
-/
def check_85dc92405fb4_30 : Rule :=
  ⟨"开发区管理机构", "建立健全开发区项目跟踪服务机制，推行帮办、代办制，为入驻企业提供全方位、全过程服务", .duty⟩
theorem rule_85dc92405fb4_30 (e : Evidence) :
    review check_85dc92405fb4_30 e = finding check_85dc92405fb4_30.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_30.office check_85dc92405fb4_30.remit = .yes :=
  seen_iff check_85dc92405fb4_30 e
example : tests check_85dc92405fb4_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十二条（节选）　县级以上人民政府和开发区管理机构应当建立健全与金融机构的沟通协调机制，引导金融机构丰富金融工具，创新金融产品，鼓励银行、证券、保险、基金等机构在开发区设立服务窗口，促进金融机构为开发区建设提供优质高效服务。
机构身份与应办事项记录
-/
def check_85dc92405fb4_32 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "建立健全与金融机构的沟通协调机制，引导金融机构丰富金融工具，创新金融产品，鼓励银行、证券、保险、基金等机构在开发区设立服务窗口，促进金融机构为开发区建设提供优质高效服务", .duty⟩
theorem rule_85dc92405fb4_32 (e : Evidence) :
    review check_85dc92405fb4_32 e = finding check_85dc92405fb4_32.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_32.office check_85dc92405fb4_32.remit = .yes :=
  seen_iff check_85dc92405fb4_32 e
example : tests check_85dc92405fb4_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十四条（节选）　县级以上人民政府以及相关部门应当加强对开发区涉企行政检查的规范管理，合理确定行政检查方式，严格行政检查标准和程序，规范行政检查行为，确保行政检查于法有据、严格规范、公正文明、精准高效。
机构身份与应办事项记录
-/
def check_85dc92405fb4_34 : Rule :=
  ⟨"县级以上人民政府以及相关部门", "加强对开发区涉企行政检查的规范管理，合理确定行政检查方式，严格行政检查标准和程序，规范行政检查行为，确保行政检查于法有据、严格规范、公正文明、精准高效", .duty⟩
theorem rule_85dc92405fb4_34 (e : Evidence) :
    review check_85dc92405fb4_34 e = finding check_85dc92405fb4_34.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_34.office check_85dc92405fb4_34.remit = .yes :=
  seen_iff check_85dc92405fb4_34 e
example : tests check_85dc92405fb4_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十五条（节选）　开发区管理机构应当健全依法集体决策机制，规范行政决策程序，完善廉政风险防控制度，依法做好合法性审查、公平竞争审查等工作。
机构身份与应办事项记录
-/
def check_85dc92405fb4_35 : Rule :=
  ⟨"开发区管理机构", "健全依法集体决策机制，规范行政决策程序，完善廉政风险防控制度，依法做好合法性审查、公平竞争审查等工作", .duty⟩
theorem rule_85dc92405fb4_35 (e : Evidence) :
    review check_85dc92405fb4_35 e = finding check_85dc92405fb4_35.role true ↔ e.sameCase = true ∧
    e.identity check_85dc92405fb4_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85dc92405fb4_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85dc92405fb4_35.office check_85dc92405fb4_35.remit = .yes :=
  seen_iff check_85dc92405fb4_35 e
example : tests check_85dc92405fb4_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第六条（节选）　引黄古灌区遗产所在地设区的市、县（市、区）人民政府应当加强本行政区域内引黄古灌区遗产的保护，组织、协调引黄古灌区遗产保护工作。
机构身份与应办事项记录
-/
def check_12ea20c4d814_6 : Rule :=
  ⟨"引黄古灌区遗产所在地设区的市、县（市、区）人民政府", "加强本行政区域内引黄古灌区遗产的保护，组织、协调引黄古灌区遗产保护工作", .duty⟩
theorem rule_12ea20c4d814_6 (e : Evidence) :
    review check_12ea20c4d814_6 e = finding check_12ea20c4d814_6.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_6.office check_12ea20c4d814_6.remit = .yes :=
  seen_iff check_12ea20c4d814_6 e
example : tests check_12ea20c4d814_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第七条（节选）　发展改革、财政、文化和旅游、自然资源、生态环境、住房和城乡建设、农业农村、交通运输、林业和草原等部门应当按照职责分工，做好引黄古灌区遗产保护的相关工作。
机构身份与应办事项记录
-/
def check_12ea20c4d814_7 : Rule :=
  ⟨"发展改革、财政、文化和旅游、自然资源、生态环境、住房和城乡建设、农业农村、交通运输、林业和草原等部门", "按照职责分工，做好引黄古灌区遗产保护的相关工作", .duty⟩
theorem rule_12ea20c4d814_7 (e : Evidence) :
    review check_12ea20c4d814_7 e = finding check_12ea20c4d814_7.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_7.office check_12ea20c4d814_7.remit = .yes :=
  seen_iff check_12ea20c4d814_7 e
example : tests check_12ea20c4d814_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第八条（节选）　引黄古灌区遗产所在地县级以上人民政府应当将引黄古灌区遗产保护工作所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_12ea20c4d814_8 : Rule :=
  ⟨"引黄古灌区遗产所在地县级以上人民政府", "将引黄古灌区遗产保护工作所需经费列入本级财政预算", .duty⟩
theorem rule_12ea20c4d814_8 (e : Evidence) :
    review check_12ea20c4d814_8 e = finding check_12ea20c4d814_8.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_8.office check_12ea20c4d814_8.remit = .yes :=
  seen_iff check_12ea20c4d814_8 e
example : tests check_12ea20c4d814_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十条（节选）　引黄古灌区遗产所在地县级以上人民政府及其有关部门应当加强引黄古灌区遗产保护的宣传教育，增强全社会对引黄古灌区遗产的保护意识，鼓励开展引黄古灌区遗产保护志愿服务，引导公众参与引黄古灌区遗产保护，并对在引黄古灌区遗产保护工作中做出显著成绩的单位和个人给予表彰和奖励。
机构身份与应办事项记录
-/
def check_12ea20c4d814_10 : Rule :=
  ⟨"引黄古灌区遗产所在地县级以上人民政府及其有关部门", "加强引黄古灌区遗产保护的宣传教育，增强全社会对引黄古灌区遗产的保护意识，鼓励开展引黄古灌区遗产保护志愿服务，引导公众参与引黄古灌区遗产保护，并对在引黄古灌区遗产保护工作中做出显著成绩的单位和个人给予表彰和奖励", .duty⟩
theorem rule_12ea20c4d814_10 (e : Evidence) :
    review check_12ea20c4d814_10 e = finding check_12ea20c4d814_10.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_10.office check_12ea20c4d814_10.remit = .yes :=
  seen_iff check_12ea20c4d814_10 e
example : tests check_12ea20c4d814_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十八条（节选）　引黄古灌区遗产所在地县级人民政府水行政主管部门应当按照划定的古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围标明界区，设立统一、规范的界碑（界桩），并在醒目位置设置引黄古灌区遗产标识或者世界灌溉工程遗产徽志。
机构身份与应办事项记录
-/
def check_12ea20c4d814_18 : Rule :=
  ⟨"引黄古灌区遗产所在地县级人民政府水行政主管部门", "按照划定的古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围标明界区，设立统一、规范的界碑（界桩），并在醒目位置设置引黄古灌区遗产标识或者世界灌溉工程遗产徽志", .duty⟩
theorem rule_12ea20c4d814_18 (e : Evidence) :
    review check_12ea20c4d814_18 e = finding check_12ea20c4d814_18.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_18.office check_12ea20c4d814_18.remit = .yes :=
  seen_iff check_12ea20c4d814_18 e
example : tests check_12ea20c4d814_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十三条（节选）　引黄古灌区遗产所在地县级以上人民政府应当组织开展引黄古灌区遗产历史、文化、科学技术等方面的调查、研究，挖掘和发挥引黄古灌区遗产的功能作用、历史价值、文化内涵以及品牌效应。
机构身份与应办事项记录
-/
def check_12ea20c4d814_23 : Rule :=
  ⟨"引黄古灌区遗产所在地县级以上人民政府", "组织开展引黄古灌区遗产历史、文化、科学技术等方面的调查、研究，挖掘和发挥引黄古灌区遗产的功能作用、历史价值、文化内涵以及品牌效应", .duty⟩
theorem rule_12ea20c4d814_23 (e : Evidence) :
    review check_12ea20c4d814_23 e = finding check_12ea20c4d814_23.role true ↔ e.sameCase = true ∧
    e.identity check_12ea20c4d814_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12ea20c4d814_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12ea20c4d814_23.office check_12ea20c4d814_23.remit = .yes :=
  seen_iff check_12ea20c4d814_23 e
example : tests check_12ea20c4d814_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十一条（节选）　县级以上人民政府征兵办公室应当根据工作需要组织集中办公。
机构身份与应办事项记录
-/
def check_2e6d9f9fe35d_11 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "根据工作需要组织集中办公", .duty⟩
theorem rule_2e6d9f9fe35d_11 (e : Evidence) :
    review check_2e6d9f9fe35d_11 e = finding check_2e6d9f9fe35d_11.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_11.office check_2e6d9f9fe35d_11.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_11 e
example : tests check_2e6d9f9fe35d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十二条（节选）　县级以上人民政府应当对本行政区域内的征兵工作进行监督检查和绩效考评，并对在征兵工作中取得显著成绩的组织和个人，按照有关规定给予表彰和奖励。
机构身份与应办事项记录
-/
def check_2e6d9f9fe35d_12 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的征兵工作进行监督检查和绩效考评，并对在征兵工作中取得显著成绩的组织和个人，按照有关规定给予表彰和奖励", .duty⟩
theorem rule_2e6d9f9fe35d_12 (e : Evidence) :
    review check_2e6d9f9fe35d_12 e = finding check_2e6d9f9fe35d_12.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_12.office check_2e6d9f9fe35d_12.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_12 e
example : tests check_2e6d9f9fe35d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十二条（节选）　县级以上人民政府征兵办公室应当在审定新兵前，集中组织体格检查合格、政治考核通过的应征公民进行役前教育。
机构身份与应办事项记录
-/
def check_2e6d9f9fe35d_22 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "在审定新兵前，集中组织体格检查合格、政治考核通过的应征公民进行役前教育", .duty⟩
theorem rule_2e6d9f9fe35d_22 (e : Evidence) :
    review check_2e6d9f9fe35d_22 e = finding check_2e6d9f9fe35d_22.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_22.office check_2e6d9f9fe35d_22.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_22 e
example : tests check_2e6d9f9fe35d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十三条（节选）　县级人民政府征兵办公室应当组织召开会议集体审定新兵，合理分配入伍去向，并审定一定比例的候补对象。
机构身份与应办事项记录
-/
def check_2e6d9f9fe35d_23 : Rule :=
  ⟨"县级人民政府征兵办公室", "组织召开会议集体审定新兵，合理分配入伍去向，并审定一定比例的候补对象", .duty⟩
theorem rule_2e6d9f9fe35d_23 (e : Evidence) :
    review check_2e6d9f9fe35d_23 e = finding check_2e6d9f9fe35d_23.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_23.office check_2e6d9f9fe35d_23.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_23 e
example : tests check_2e6d9f9fe35d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十四条（节选）　县级人民政府征兵办公室应当按照规定的程序、要素和要求，及时向社会公示预定新兵名单，公示期不少于5个工作日。
机构身份与应办事项记录
-/
def check_2e6d9f9fe35d_24 : Rule :=
  ⟨"县级人民政府征兵办公室", "按照规定的程序、要素和要求，及时向社会公示预定新兵名单，公示期不少于5个工作日", .duty⟩
theorem rule_2e6d9f9fe35d_24 (e : Evidence) :
    review check_2e6d9f9fe35d_24 e = finding check_2e6d9f9fe35d_24.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_24.office check_2e6d9f9fe35d_24.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_24 e
example : tests check_2e6d9f9fe35d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三条（节选）　县级以上人民政府应当将志愿服务事业纳入国民经济和社会发展规划，合理安排志愿服务所需资金，制定措施，鼓励开展多种形式的志愿服务活动，促进志愿服务事业发展。
机构身份与应办事项记录
-/
def check_2ee503995010_3 : Rule :=
  ⟨"县级以上人民政府", "将志愿服务事业纳入国民经济和社会发展规划，合理安排志愿服务所需资金，制定措施，鼓励开展多种形式的志愿服务活动，促进志愿服务事业发展", .duty⟩
theorem rule_2ee503995010_3 (e : Evidence) :
    review check_2ee503995010_3 e = finding check_2ee503995010_3.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_3.office check_2ee503995010_3.remit = .yes :=
  seen_iff check_2ee503995010_3 e
example : tests check_2ee503995010_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第四条（节选）　县级以上人民政府民政部门负责本行政区域内志愿者注册、志愿服务组织登记、违法行为查处等行政管理工作。
机构身份与职责记录
-/
def check_2ee503995010_4 : Rule :=
  ⟨"县级以上人民政府民政部门", "本行政区域内志愿者注册、志愿服务组织登记、违法行为查处等行政管理工作", .responsible⟩
theorem rule_2ee503995010_4 (e : Evidence) :
    review check_2ee503995010_4 e = finding check_2ee503995010_4.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_4.office check_2ee503995010_4.remit = .yes :=
  seen_iff check_2ee503995010_4 e
example : tests check_2ee503995010_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十三条（节选）　志愿服务组织可以依法成立行业组织。
机构身份与可选事项记录
-/
def check_2ee503995010_13 : Rule :=
  ⟨"志愿服务组织", "依法成立行业组织", .permission⟩
theorem rule_2ee503995010_13 (e : Evidence) :
    review check_2ee503995010_13 e = finding check_2ee503995010_13.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_13.office check_2ee503995010_13.remit = .yes :=
  seen_iff check_2ee503995010_13 e
example : tests check_2ee503995010_13 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十四条（节选）　志愿服务组织应当为党组织的活动提供必要条件。
机构身份与应办事项记录
-/
def check_2ee503995010_14 : Rule :=
  ⟨"志愿服务组织", "为党组织的活动提供必要条件", .duty⟩
theorem rule_2ee503995010_14 (e : Evidence) :
    review check_2ee503995010_14 e = finding check_2ee503995010_14.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_14.office check_2ee503995010_14.remit = .yes :=
  seen_iff check_2ee503995010_14 e
example : tests check_2ee503995010_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十八条（节选）　志愿服务组织应当为志愿者参与志愿服务活动提供安全、交通、食宿、卫生等必要条件，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益。
机构身份与应办事项记录
-/
def check_2ee503995010_18 : Rule :=
  ⟨"志愿服务组织", "为志愿者参与志愿服务活动提供安全、交通、食宿、卫生等必要条件，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益", .duty⟩
theorem rule_2ee503995010_18 (e : Evidence) :
    review check_2ee503995010_18 e = finding check_2ee503995010_18.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_18.office check_2ee503995010_18.remit = .yes :=
  seen_iff check_2ee503995010_18 e
example : tests check_2ee503995010_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十四条（节选）　县级以上人民政府应当建立健全志愿服务组织培育机制，支持志愿服务组织的启动成立和初期运作。
机构身份与应办事项记录
-/
def check_2ee503995010_24 : Rule :=
  ⟨"县级以上人民政府", "建立健全志愿服务组织培育机制，支持志愿服务组织的启动成立和初期运作", .duty⟩
theorem rule_2ee503995010_24 (e : Evidence) :
    review check_2ee503995010_24 e = finding check_2ee503995010_24.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_24.office check_2ee503995010_24.remit = .yes :=
  seen_iff check_2ee503995010_24 e
example : tests check_2ee503995010_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处、城乡社区和有关单位应当与志愿服务组织建立志愿服务供需对接机制，促进志愿服务活动有效有序开展。
机构身份与应办事项记录
-/
def check_2ee503995010_26 : Rule :=
  ⟨"乡镇人民政府、街道办事处、城乡社区和有关单位", "与志愿服务组织建立志愿服务供需对接机制，促进志愿服务活动有效有序开展", .duty⟩
theorem rule_2ee503995010_26 (e : Evidence) :
    review check_2ee503995010_26 e = finding check_2ee503995010_26.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_26.office check_2ee503995010_26.remit = .yes :=
  seen_iff check_2ee503995010_26 e
example : tests check_2ee503995010_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十八条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务组织开展志愿服务活动。
机构身份与可选事项记录
-/
def check_2ee503995010_28 : Rule :=
  ⟨"各级人民政府及其有关部门", "依法通过购买服务等方式，支持志愿服务组织开展志愿服务活动", .permission⟩
theorem rule_2ee503995010_28 (e : Evidence) :
    review check_2ee503995010_28 e = finding check_2ee503995010_28.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_28.office check_2ee503995010_28.remit = .yes :=
  seen_iff check_2ee503995010_28 e
example : tests check_2ee503995010_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十八条（节选）　志愿服务组织以外的其他组织可以开展力所能及的志愿服务活动。
机构身份与可选事项记录
-/
def check_2ee503995010_38 : Rule :=
  ⟨"志愿服务组织以外的其他组织", "开展力所能及的志愿服务活动", .permission⟩
theorem rule_2ee503995010_38 (e : Evidence) :
    review check_2ee503995010_38 e = finding check_2ee503995010_38.role true ↔ e.sameCase = true ∧
    e.identity check_2ee503995010_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ee503995010_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ee503995010_38.office check_2ee503995010_38.remit = .yes :=
  seen_iff check_2ee503995010_38 e
example : tests check_2ee503995010_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五条（节选）　县级以上人民政府应当将慈善事业纳入国民经济和社会发展规划，建立慈善工作协调机制，统筹解决慈善工作中的重大问题，督促、指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作，并安排资金支持慈善事业发展。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_5 : Rule :=
  ⟨"县级以上人民政府", "将慈善事业纳入国民经济和社会发展规划，建立慈善工作协调机制，统筹解决慈善工作中的重大问题，督促、指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作，并安排资金支持慈善事业发展", .duty⟩
theorem rule_7d1cdf90eea6_5 (e : Evidence) :
    review check_7d1cdf90eea6_5 e = finding check_7d1cdf90eea6_5.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_5.office check_7d1cdf90eea6_5.remit = .yes :=
  seen_iff check_7d1cdf90eea6_5 e
example : tests check_7d1cdf90eea6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、红十字会等群团组织应当结合各自工作对象的特点，做好促进慈善事业发展的相关工作。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、红十字会等群团组织", "结合各自工作对象的特点，做好促进慈善事业发展的相关工作", .duty⟩
theorem rule_7d1cdf90eea6_7 (e : Evidence) :
    review check_7d1cdf90eea6_7 e = finding check_7d1cdf90eea6_7.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_7.office check_7d1cdf90eea6_7.remit = .yes :=
  seen_iff check_7d1cdf90eea6_7 e
example : tests check_7d1cdf90eea6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当加强慈善文化宣传，引导、支持自然人、法人和非法人组织积极参与慈善事业，营造有利于慈善事业发展的社会环境。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强慈善文化宣传，引导、支持自然人、法人和非法人组织积极参与慈善事业，营造有利于慈善事业发展的社会环境", .duty⟩
theorem rule_7d1cdf90eea6_8 (e : Evidence) :
    review check_7d1cdf90eea6_8 e = finding check_7d1cdf90eea6_8.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_8.office check_7d1cdf90eea6_8.remit = .yes :=
  seen_iff check_7d1cdf90eea6_8 e
example : tests check_7d1cdf90eea6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十三条（节选）　慈善行业组织应当建立健全行业规范，加强行业自律，反映行业诉求，推动行业交流，提高慈善行业公信力，促进慈善事业发展。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_13 : Rule :=
  ⟨"慈善行业组织", "建立健全行业规范，加强行业自律，反映行业诉求，推动行业交流，提高慈善行业公信力，促进慈善事业发展", .duty⟩
theorem rule_7d1cdf90eea6_13 (e : Evidence) :
    review check_7d1cdf90eea6_13 e = finding check_7d1cdf90eea6_13.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_13.office check_7d1cdf90eea6_13.remit = .yes :=
  seen_iff check_7d1cdf90eea6_13 e
example : tests check_7d1cdf90eea6_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十条（节选）　慈善组织应当建立健全慈善捐赠反馈机制，及时主动向捐赠人反馈捐赠财产管理使用等情况，提供捐赠财产使用情况的查询服务。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_30 : Rule :=
  ⟨"慈善组织", "建立健全慈善捐赠反馈机制，及时主动向捐赠人反馈捐赠财产管理使用等情况，提供捐赠财产使用情况的查询服务", .duty⟩
theorem rule_7d1cdf90eea6_30 (e : Evidence) :
    review check_7d1cdf90eea6_30 e = finding check_7d1cdf90eea6_30.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_30.office check_7d1cdf90eea6_30.remit = .yes :=
  seen_iff check_7d1cdf90eea6_30 e
example : tests check_7d1cdf90eea6_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十三条（节选）　县级以上人民政府民政等部门应当加强对社区慈善的指导和支持，加大对社区慈善组织的培育扶持力度，推动社区慈善发展。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_33 : Rule :=
  ⟨"县级以上人民政府民政等部门", "加强对社区慈善的指导和支持，加大对社区慈善组织的培育扶持力度，推动社区慈善发展", .duty⟩
theorem rule_7d1cdf90eea6_33 (e : Evidence) :
    review check_7d1cdf90eea6_33 e = finding check_7d1cdf90eea6_33.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_33.office check_7d1cdf90eea6_33.remit = .yes :=
  seen_iff check_7d1cdf90eea6_33 e
example : tests check_7d1cdf90eea6_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十四条（节选）　尚达不到社会组织设立登记条件的社区慈善组织可以委托慈善组织进行财产和项目管理，捐赠款物进入受委托的慈善组织账户。
机构身份与可选事项记录
-/
def check_7d1cdf90eea6_34 : Rule :=
  ⟨"尚达不到社会组织设立登记条件的社区慈善组织", "委托慈善组织进行财产和项目管理，捐赠款物进入受委托的慈善组织账户", .permission⟩
theorem rule_7d1cdf90eea6_34 (e : Evidence) :
    review check_7d1cdf90eea6_34 e = finding check_7d1cdf90eea6_34.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_34.office check_7d1cdf90eea6_34.remit = .yes :=
  seen_iff check_7d1cdf90eea6_34 e
example : tests check_7d1cdf90eea6_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十八条（节选）　城乡社区组织可以通过邻里互助、志愿服务、捐赠等形式，在本社区开展群众性互助互济活动。
机构身份与可选事项记录
-/
def check_7d1cdf90eea6_38 : Rule :=
  ⟨"城乡社区组织", "通过邻里互助、志愿服务、捐赠等形式，在本社区开展群众性互助互济活动", .permission⟩
theorem rule_7d1cdf90eea6_38 (e : Evidence) :
    review check_7d1cdf90eea6_38 e = finding check_7d1cdf90eea6_38.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_38.office check_7d1cdf90eea6_38.remit = .yes :=
  seen_iff check_7d1cdf90eea6_38 e
example : tests check_7d1cdf90eea6_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十九条（节选）　有关人民政府应当通过及时提供需求信息、政府购买服务等方式，对慈善组织、志愿者等予以支持，引导慈善组织、志愿者等有序、精准开展募捐和救助活动。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_39 : Rule :=
  ⟨"有关人民政府", "通过及时提供需求信息、政府购买服务等方式，对慈善组织、志愿者等予以支持，引导慈善组织、志愿者等有序、精准开展募捐和救助活动", .duty⟩
theorem rule_7d1cdf90eea6_39 (e : Evidence) :
    review check_7d1cdf90eea6_39 e = finding check_7d1cdf90eea6_39.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_39.office check_7d1cdf90eea6_39.remit = .yes :=
  seen_iff check_7d1cdf90eea6_39 e
example : tests check_7d1cdf90eea6_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当为捐赠款物分配送达提供便利条件，提高捐赠物资分配送达效率。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "为捐赠款物分配送达提供便利条件，提高捐赠物资分配送达效率", .duty⟩
theorem rule_7d1cdf90eea6_42 (e : Evidence) :
    review check_7d1cdf90eea6_42 e = finding check_7d1cdf90eea6_42.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_42.office check_7d1cdf90eea6_42.remit = .yes :=
  seen_iff check_7d1cdf90eea6_42 e
example : tests check_7d1cdf90eea6_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十三条（节选）　县级以上人民政府应当根据本行政区域经济社会发展情况，制定促进慈善事业发展的政策和措施。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_43 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域经济社会发展情况，制定促进慈善事业发展的政策和措施", .duty⟩
theorem rule_7d1cdf90eea6_43 (e : Evidence) :
    review check_7d1cdf90eea6_43 e = finding check_7d1cdf90eea6_43.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_43.office check_7d1cdf90eea6_43.remit = .yes :=
  seen_iff check_7d1cdf90eea6_43 e
example : tests check_7d1cdf90eea6_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门可以依法通过购买服务等方式，支持慈善组织向社会提供服务，并依法向社会公开相关情况。
机构身份与可选事项记录
-/
def check_7d1cdf90eea6_44 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依法通过购买服务等方式，支持慈善组织向社会提供服务，并依法向社会公开相关情况", .permission⟩
theorem rule_7d1cdf90eea6_44 (e : Evidence) :
    review check_7d1cdf90eea6_44 e = finding check_7d1cdf90eea6_44.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_44.office check_7d1cdf90eea6_44.remit = .yes :=
  seen_iff check_7d1cdf90eea6_44 e
example : tests check_7d1cdf90eea6_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门和单位应当依法落实对慈善组织、捐赠人等的税费优惠政策，加大对开展慈善活动税费减免等法律、法规及相关政策的宣传，优化办理流程，提高服务效率。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门和单位", "依法落实对慈善组织、捐赠人等的税费优惠政策，加大对开展慈善活动税费减免等法律、法规及相关政策的宣传，优化办理流程，提高服务效率", .duty⟩
theorem rule_7d1cdf90eea6_47 (e : Evidence) :
    review check_7d1cdf90eea6_47 e = finding check_7d1cdf90eea6_47.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_47.office check_7d1cdf90eea6_47.remit = .yes :=
  seen_iff check_7d1cdf90eea6_47 e
example : tests check_7d1cdf90eea6_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十二条（节选）　县级以上人民政府民政部门和其他有关部门应当在各自职责范围内依法向社会公开慈善相关信息，并提供法律、法规、政策咨询以及慈善需求信息发布等服务。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_52 : Rule :=
  ⟨"县级以上人民政府民政部门和其他有关部门", "在各自职责范围内依法向社会公开慈善相关信息，并提供法律、法规、政策咨询以及慈善需求信息发布等服务", .duty⟩
theorem rule_7d1cdf90eea6_52 (e : Evidence) :
    review check_7d1cdf90eea6_52 e = finding check_7d1cdf90eea6_52.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_52.office check_7d1cdf90eea6_52.remit = .yes :=
  seen_iff check_7d1cdf90eea6_52 e
example : tests check_7d1cdf90eea6_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十三条（节选）　县级以上人民政府民政部门应当会同有关部门建立慈善活动相关主体信用记录制度，将信用记录纳入信用信息共享平台。
机构身份与应办事项记录
-/
def check_7d1cdf90eea6_53 : Rule :=
  ⟨"县级以上人民政府民政部门", "会同有关部门建立慈善活动相关主体信用记录制度，将信用记录纳入信用信息共享平台", .duty⟩
theorem rule_7d1cdf90eea6_53 (e : Evidence) :
    review check_7d1cdf90eea6_53 e = finding check_7d1cdf90eea6_53.role true ↔ e.sameCase = true ∧
    e.identity check_7d1cdf90eea6_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d1cdf90eea6_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d1cdf90eea6_53.office check_7d1cdf90eea6_53.remit = .yes :=
  seen_iff check_7d1cdf90eea6_53 e
example : tests check_7d1cdf90eea6_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第四条（节选）　各级人民政府应当加强对技术市场管理工作的领导，贯彻放开、搞活、扶植、引导的方针，坚持管理与经营分开的原则，鼓励开展多层次、多渠道、多种形式的技术交易活动，促进技术市场的发展。
机构身份与应办事项记录
-/
def check_3a00ab540ea8_4 : Rule :=
  ⟨"各级人民政府", "加强对技术市场管理工作的领导，贯彻放开、搞活、扶植、引导的方针，坚持管理与经营分开的原则，鼓励开展多层次、多渠道、多种形式的技术交易活动，促进技术市场的发展", .duty⟩
theorem rule_3a00ab540ea8_4 (e : Evidence) :
    review check_3a00ab540ea8_4 e = finding check_3a00ab540ea8_4.role true ↔ e.sameCase = true ∧
    e.identity check_3a00ab540ea8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a00ab540ea8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a00ab540ea8_4.office check_3a00ab540ea8_4.remit = .yes :=
  seen_iff check_3a00ab540ea8_4 e
example : tests check_3a00ab540ea8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十四条（节选）　县级以上人民政府应当建立技术市场发展基金，用于技术成果商品化、产业化，加速技术成果的推广应用，以及奖励对繁荣技术市场有突出贡献的单位和人员。
机构身份与应办事项记录
-/
def check_3a00ab540ea8_24 : Rule :=
  ⟨"县级以上人民政府", "建立技术市场发展基金，用于技术成果商品化、产业化，加速技术成果的推广应用，以及奖励对繁荣技术市场有突出贡献的单位和人员", .duty⟩
theorem rule_3a00ab540ea8_24 (e : Evidence) :
    review check_3a00ab540ea8_24 e = finding check_3a00ab540ea8_24.role true ↔ e.sameCase = true ∧
    e.identity check_3a00ab540ea8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a00ab540ea8_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a00ab540ea8_24.office check_3a00ab540ea8_24.remit = .yes :=
  seen_iff check_3a00ab540ea8_24 e
example : tests check_3a00ab540ea8_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内抗旱防汛的指导、协调、监督和管理工作。
机构身份与职责记录
-/
def check_d4cfe08f06ad_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域内抗旱防汛的指导、协调、监督和管理工作", .responsible⟩
theorem rule_d4cfe08f06ad_5 (e : Evidence) :
    review check_d4cfe08f06ad_5 e = finding check_d4cfe08f06ad_5.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_5.office check_d4cfe08f06ad_5.remit = .yes :=
  seen_iff check_d4cfe08f06ad_5 e
example : tests check_d4cfe08f06ad_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十条（节选）　县级以上人民政府水行政主管部门应当会同有关部门编制本行政区域内的抗旱防汛规划，报本级人民政府批准，并报上一级人民政府水行政主管部门备案。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_10 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同有关部门编制本行政区域内的抗旱防汛规划，报本级人民政府批准，并报上一级人民政府水行政主管部门备案", .duty⟩
theorem rule_d4cfe08f06ad_10 (e : Evidence) :
    review check_d4cfe08f06ad_10 e = finding check_d4cfe08f06ad_10.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_10.office check_d4cfe08f06ad_10.remit = .yes :=
  seen_iff check_d4cfe08f06ad_10 e
example : tests check_d4cfe08f06ad_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门应当组织做好农田水利基础设施和农村饮水工程的管理和维护，确保其正常运行。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_11 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "组织做好农田水利基础设施和农村饮水工程的管理和维护，确保其正常运行", .duty⟩
theorem rule_d4cfe08f06ad_11 (e : Evidence) :
    review check_d4cfe08f06ad_11 e = finding check_d4cfe08f06ad_11.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_11.office check_d4cfe08f06ad_11.remit = .yes :=
  seen_iff check_d4cfe08f06ad_11 e
example : tests check_d4cfe08f06ad_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十三条（节选）　县级以上人民政府应当根据气候和水资源条件，合理调整、优化经济结构和产业布局。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_13 : Rule :=
  ⟨"县级以上人民政府", "根据气候和水资源条件，合理调整、优化经济结构和产业布局", .duty⟩
theorem rule_d4cfe08f06ad_13 (e : Evidence) :
    review check_d4cfe08f06ad_13 e = finding check_d4cfe08f06ad_13.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_13.office check_d4cfe08f06ad_13.remit = .yes :=
  seen_iff check_d4cfe08f06ad_13 e
example : tests check_d4cfe08f06ad_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十四条（节选）　县级以上人民政府农牧行政主管部门应当指导干旱地区农业种植结构的调整，培育和推广应用耐旱品种。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_14 : Rule :=
  ⟨"县级以上人民政府农牧行政主管部门", "指导干旱地区农业种植结构的调整，培育和推广应用耐旱品种", .duty⟩
theorem rule_d4cfe08f06ad_14 (e : Evidence) :
    review check_d4cfe08f06ad_14 e = finding check_d4cfe08f06ad_14.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_14.office check_d4cfe08f06ad_14.remit = .yes :=
  seen_iff check_d4cfe08f06ad_14 e
example : tests check_d4cfe08f06ad_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十七条（节选）　县级以上人民政府抗旱防汛指挥机构应当定期组织有关部门开展抗旱防汛会商，对水旱灾情和发展趋势进行评估、分析和预测，并依法发布有关抗旱防汛信息。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_17 : Rule :=
  ⟨"县级以上人民政府抗旱防汛指挥机构", "定期组织有关部门开展抗旱防汛会商，对水旱灾情和发展趋势进行评估、分析和预测，并依法发布有关抗旱防汛信息", .duty⟩
theorem rule_d4cfe08f06ad_17 (e : Evidence) :
    review check_d4cfe08f06ad_17 e = finding check_d4cfe08f06ad_17.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_17.office check_d4cfe08f06ad_17.remit = .yes :=
  seen_iff check_d4cfe08f06ad_17 e
example : tests check_d4cfe08f06ad_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十条（节选）　有抗旱防汛任务的工程管理单位、乡（镇）人民政府、街道办事处和企业事业单位应当储备一定的抗旱防汛物资。
机构身份与应办事项记录
-/
def check_d4cfe08f06ad_20 : Rule :=
  ⟨"有抗旱防汛任务的工程管理单位、乡（镇）人民政府、街道办事处和企业事业单位", "储备一定的抗旱防汛物资", .duty⟩
theorem rule_d4cfe08f06ad_20 (e : Evidence) :
    review check_d4cfe08f06ad_20 e = finding check_d4cfe08f06ad_20.role true ↔ e.sameCase = true ∧
    e.identity check_d4cfe08f06ad_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4cfe08f06ad_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4cfe08f06ad_20.office check_d4cfe08f06ad_20.remit = .yes :=
  seen_iff check_d4cfe08f06ad_20 e
example : tests check_d4cfe08f06ad_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第五条（节选）　县级以上人民政府应当将非税收入纳入预算，统筹安排。
机构身份与应办事项记录
-/
def check_fbc7bc9088fc_5 : Rule :=
  ⟨"县级以上人民政府", "将非税收入纳入预算，统筹安排", .duty⟩
theorem rule_fbc7bc9088fc_5 (e : Evidence) :
    review check_fbc7bc9088fc_5 e = finding check_fbc7bc9088fc_5.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_5.office check_fbc7bc9088fc_5.remit = .yes :=
  seen_iff check_fbc7bc9088fc_5 e
example : tests check_fbc7bc9088fc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第六条（节选）　县级以上人民政府财政部门负责非税收入管理工作。
机构身份与职责记录
-/
def check_fbc7bc9088fc_6 : Rule :=
  ⟨"县级以上人民政府财政部门", "非税收入管理工作", .responsible⟩
theorem rule_fbc7bc9088fc_6 (e : Evidence) :
    review check_fbc7bc9088fc_6 e = finding check_fbc7bc9088fc_6.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_6.office check_fbc7bc9088fc_6.remit = .yes :=
  seen_iff check_fbc7bc9088fc_6 e
example : tests check_fbc7bc9088fc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第八条（节选）　非税收入的执收单位应当依法确定。
机构身份与应办事项记录
-/
def check_fbc7bc9088fc_8 : Rule :=
  ⟨"非税收入的执收单位", "依法确定", .duty⟩
theorem rule_fbc7bc9088fc_8 (e : Evidence) :
    review check_fbc7bc9088fc_8 e = finding check_fbc7bc9088fc_8.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_8.office check_fbc7bc9088fc_8.remit = .yes :=
  seen_iff check_fbc7bc9088fc_8 e
example : tests check_fbc7bc9088fc_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十四条（节选）　财政部门、执收单位和受委托单位应当建立财政收入票据申领、开具、使用、保管、核销、稽查等制度，合法、安全使用财政收入票据。
机构身份与应办事项记录
-/
def check_fbc7bc9088fc_14 : Rule :=
  ⟨"财政部门、执收单位和受委托单位", "建立财政收入票据申领、开具、使用、保管、核销、稽查等制度，合法、安全使用财政收入票据", .duty⟩
theorem rule_fbc7bc9088fc_14 (e : Evidence) :
    review check_fbc7bc9088fc_14 e = finding check_fbc7bc9088fc_14.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_14.office check_fbc7bc9088fc_14.remit = .yes :=
  seen_iff check_fbc7bc9088fc_14 e
example : tests check_fbc7bc9088fc_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十九条（节选）　县级以上人民政府财政部门应当按照非税收入资金的性质实行分类管理，建立健全管理制度。
机构身份与应办事项记录
-/
def check_fbc7bc9088fc_19 : Rule :=
  ⟨"县级以上人民政府财政部门", "按照非税收入资金的性质实行分类管理，建立健全管理制度", .duty⟩
theorem rule_fbc7bc9088fc_19 (e : Evidence) :
    review check_fbc7bc9088fc_19 e = finding check_fbc7bc9088fc_19.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_19.office check_fbc7bc9088fc_19.remit = .yes :=
  seen_iff check_fbc7bc9088fc_19 e
example : tests check_fbc7bc9088fc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十条（节选）　县级以上人民政府财政部门应当加强对非税收入管理的日常监督、专项监督和年度稽查，并接受审计等部门的监督检查。
机构身份与应办事项记录
-/
def check_fbc7bc9088fc_20 : Rule :=
  ⟨"县级以上人民政府财政部门", "加强对非税收入管理的日常监督、专项监督和年度稽查，并接受审计等部门的监督检查", .duty⟩
theorem rule_fbc7bc9088fc_20 (e : Evidence) :
    review check_fbc7bc9088fc_20 e = finding check_fbc7bc9088fc_20.role true ↔ e.sameCase = true ∧
    e.identity check_fbc7bc9088fc_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbc7bc9088fc_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbc7bc9088fc_20.office check_fbc7bc9088fc_20.remit = .yes :=
  seen_iff check_fbc7bc9088fc_20 e
example : tests check_fbc7bc9088fc_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第五条（节选）　县级以上人民政府应当支持、引导散装水泥、预拌混凝土、预拌砂浆现代物流体系建设，提高物流的社会化、专业化水平。
机构身份与应办事项记录
-/
def check_d29709da019b_5 : Rule :=
  ⟨"县级以上人民政府", "支持、引导散装水泥、预拌混凝土、预拌砂浆现代物流体系建设，提高物流的社会化、专业化水平", .duty⟩
theorem rule_d29709da019b_5 (e : Evidence) :
    review check_d29709da019b_5 e = finding check_d29709da019b_5.role true ↔ e.sameCase = true ∧
    e.identity check_d29709da019b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d29709da019b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d29709da019b_5.office check_d29709da019b_5.remit = .yes :=
  seen_iff check_d29709da019b_5 e
example : tests check_d29709da019b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第六条（节选）　各级人民政府应当做好散装水泥在农村的推广应用工作，提高农村散装水泥使用率。
机构身份与应办事项记录
-/
def check_d29709da019b_6 : Rule :=
  ⟨"各级人民政府", "做好散装水泥在农村的推广应用工作，提高农村散装水泥使用率", .duty⟩
theorem rule_d29709da019b_6 (e : Evidence) :
    review check_d29709da019b_6 e = finding check_d29709da019b_6.role true ↔ e.sameCase = true ∧
    e.identity check_d29709da019b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d29709da019b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d29709da019b_6.office check_d29709da019b_6.remit = .yes :=
  seen_iff check_d29709da019b_6 e
example : tests check_d29709da019b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十一条（节选）　预拌混凝土和预拌砂浆生产企业不得使用袋装水泥进行生产。
机构身份与禁止事项记录
-/
def check_d29709da019b_11 : Rule :=
  ⟨"预拌混凝土和预拌砂浆生产企业", "使用袋装水泥进行生产", .prohibition⟩
theorem rule_d29709da019b_11 (e : Evidence) :
    review check_d29709da019b_11 e = finding check_d29709da019b_11.role true ↔ e.sameCase = true ∧
    e.identity check_d29709da019b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d29709da019b_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d29709da019b_11.office check_d29709da019b_11.remit = .yes :=
  seen_iff check_d29709da019b_11 e
example : tests check_d29709da019b_11 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十五条（节选）　散装水泥、预拌混凝土、预拌砂浆和水泥制品生产企业应当加强质量管理，建立健全产品质量控制体系，并定期向所在地散装水泥主管部门报送相关统计报表。
机构身份与应办事项记录
-/
def check_d29709da019b_15 : Rule :=
  ⟨"散装水泥、预拌混凝土、预拌砂浆和水泥制品生产企业", "加强质量管理，建立健全产品质量控制体系，并定期向所在地散装水泥主管部门报送相关统计报表", .duty⟩
theorem rule_d29709da019b_15 (e : Evidence) :
    review check_d29709da019b_15 e = finding check_d29709da019b_15.role true ↔ e.sameCase = true ∧
    e.identity check_d29709da019b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d29709da019b_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d29709da019b_15.office check_d29709da019b_15.remit = .yes :=
  seen_iff check_d29709da019b_15 e
example : tests check_d29709da019b_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五条（节选）　县级以上人民政府应当加强对数据工作的组织领导，将数据发展和安全纳入国民经济和社会发展规划，统筹安排资金支持数据领域发展和建设，建立健全数据工作协调、评价和保障机制，研究解决数据工作中的重大问题，提升数据支撑产业发展能力。
机构身份与应办事项记录
-/
def check_a517d136b85e_5 : Rule :=
  ⟨"县级以上人民政府", "加强对数据工作的组织领导，将数据发展和安全纳入国民经济和社会发展规划，统筹安排资金支持数据领域发展和建设，建立健全数据工作协调、评价和保障机制，研究解决数据工作中的重大问题，提升数据支撑产业发展能力", .duty⟩
theorem rule_a517d136b85e_5 (e : Evidence) :
    review check_a517d136b85e_5 e = finding check_a517d136b85e_5.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_5.office check_a517d136b85e_5.remit = .yes :=
  seen_iff check_a517d136b85e_5 e
example : tests check_a517d136b85e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第六条（节选）　县级以上人民政府数据主管部门负责统筹推进本行政区域内的数据工作，建立健全数据相关制度并组织实施，推进数据资源汇聚治理和开发利用，协调、指导数据市场建设。
机构身份与职责记录
-/
def check_a517d136b85e_6 : Rule :=
  ⟨"县级以上人民政府数据主管部门", "统筹推进本行政区域内的数据工作，建立健全数据相关制度并组织实施，推进数据资源汇聚治理和开发利用，协调、指导数据市场建设", .responsible⟩
theorem rule_a517d136b85e_6 (e : Evidence) :
    review check_a517d136b85e_6 e = finding check_a517d136b85e_6.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_6.office check_a517d136b85e_6.remit = .yes :=
  seen_iff check_a517d136b85e_6 e
example : tests check_a517d136b85e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十条（节选）　设区的市、县（市、区）人民政府数据主管部门应当按照公共数据资源目录编制指南，组织编制本级公共数据资源目录，报经上一级人民政府数据主管部门审核后发布。
机构身份与应办事项记录
-/
def check_a517d136b85e_10 : Rule :=
  ⟨"设区的市、县（市、区）人民政府数据主管部门", "按照公共数据资源目录编制指南，组织编制本级公共数据资源目录，报经上一级人民政府数据主管部门审核后发布", .duty⟩
theorem rule_a517d136b85e_10 (e : Evidence) :
    review check_a517d136b85e_10 e = finding check_a517d136b85e_10.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_10.office check_a517d136b85e_10.remit = .yes :=
  seen_iff check_a517d136b85e_10 e
example : tests check_a517d136b85e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十一条（节选）　公共管理和公共服务机构应当按照公共数据资源目录或者应用需求，及时向自治区公共数据资源平台汇聚数据。
机构身份与应办事项记录
-/
def check_a517d136b85e_11 : Rule :=
  ⟨"公共管理和公共服务机构", "按照公共数据资源目录或者应用需求，及时向自治区公共数据资源平台汇聚数据", .duty⟩
theorem rule_a517d136b85e_11 (e : Evidence) :
    review check_a517d136b85e_11 e = finding check_a517d136b85e_11.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_11.office check_a517d136b85e_11.remit = .yes :=
  seen_iff check_a517d136b85e_11 e
example : tests check_a517d136b85e_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十九条（节选）　县级以上人民政府数据主管部门应当依法组织开展数据资源统计调查，县级以上人民政府有关部门依法组织本行业、本领域数据资源统计调查，并确保数据资源统计结果的完整性、准确性、一致性。
机构身份与应办事项记录
-/
def check_a517d136b85e_19 : Rule :=
  ⟨"县级以上人民政府数据主管部门", "依法组织开展数据资源统计调查，县级以上人民政府有关部门依法组织本行业、本领域数据资源统计调查，并确保数据资源统计结果的完整性、准确性、一致性", .duty⟩
theorem rule_a517d136b85e_19 (e : Evidence) :
    review check_a517d136b85e_19 e = finding check_a517d136b85e_19.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_19.office check_a517d136b85e_19.remit = .yes :=
  seen_iff check_a517d136b85e_19 e
example : tests check_a517d136b85e_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十条（节选）　县级以上人民政府应当推进数据要素市场化配置改革，完善数据流通交易规则，规范数据流通交易行为，培育公平、开放、有序、诚信的数据市场。
机构身份与应办事项记录
-/
def check_a517d136b85e_20 : Rule :=
  ⟨"县级以上人民政府", "推进数据要素市场化配置改革，完善数据流通交易规则，规范数据流通交易行为，培育公平、开放、有序、诚信的数据市场", .duty⟩
theorem rule_a517d136b85e_20 (e : Evidence) :
    review check_a517d136b85e_20 e = finding check_a517d136b85e_20.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_20.office check_a517d136b85e_20.remit = .yes :=
  seen_iff check_a517d136b85e_20 e
example : tests check_a517d136b85e_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当配合公共数据资源授权运营工作。
机构身份与应办事项记录
-/
def check_a517d136b85e_28 : Rule :=
  ⟨"县级以上人民政府有关部门", "配合公共数据资源授权运营工作", .duty⟩
theorem rule_a517d136b85e_28 (e : Evidence) :
    review check_a517d136b85e_28 e = finding check_a517d136b85e_28.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_28.office check_a517d136b85e_28.remit = .yes :=
  seen_iff check_a517d136b85e_28 e
example : tests check_a517d136b85e_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十九条（节选）　公共数据资源授权运营机构应当通过公开招标、邀请招标、竞争性谈判等公平竞争方式确定。
机构身份与应办事项记录
-/
def check_a517d136b85e_29 : Rule :=
  ⟨"公共数据资源授权运营机构", "通过公开招标、邀请招标、竞争性谈判等公平竞争方式确定", .duty⟩
theorem rule_a517d136b85e_29 (e : Evidence) :
    review check_a517d136b85e_29 e = finding check_a517d136b85e_29.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_29.office check_a517d136b85e_29.remit = .yes :=
  seen_iff check_a517d136b85e_29 e
example : tests check_a517d136b85e_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十二条（节选）　数据交易服务平台的运营管理机构应当建立健全数据交易服务流程以及信息披露、内部管理等制度，采取有效措施保障数据安全。
机构身份与应办事项记录
-/
def check_a517d136b85e_32 : Rule :=
  ⟨"数据交易服务平台的运营管理机构", "建立健全数据交易服务流程以及信息披露、内部管理等制度，采取有效措施保障数据安全", .duty⟩
theorem rule_a517d136b85e_32 (e : Evidence) :
    review check_a517d136b85e_32 e = finding check_a517d136b85e_32.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_32.office check_a517d136b85e_32.remit = .yes :=
  seen_iff check_a517d136b85e_32 e
example : tests check_a517d136b85e_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十六条（节选）　县级以上人民政府及其数据主管等部门应当促进数字技术在实体经济中的广泛应用，统筹推动数据开发应用以及数据应用场景建设，加快应用场景布局，发挥数据在产业发展、社会治理中的引领作用，以数据驱动生产、生活、治理方式转变。
机构身份与应办事项记录
-/
def check_a517d136b85e_36 : Rule :=
  ⟨"县级以上人民政府及其数据主管等部门", "促进数字技术在实体经济中的广泛应用，统筹推动数据开发应用以及数据应用场景建设，加快应用场景布局，发挥数据在产业发展、社会治理中的引领作用，以数据驱动生产、生活、治理方式转变", .duty⟩
theorem rule_a517d136b85e_36 (e : Evidence) :
    review check_a517d136b85e_36 e = finding check_a517d136b85e_36.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_36.office check_a517d136b85e_36.remit = .yes :=
  seen_iff check_a517d136b85e_36 e
example : tests check_a517d136b85e_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十八条（节选）　县级以上人民政府应当加强人才队伍建设，将数据领域高层次、高技能以及紧缺人才纳入人才支持政策体系，完善专业技术职称评价体系，建立完善人才引进、培育、激励和评价机制，增强数字人才有效供给。
机构身份与应办事项记录
-/
def check_a517d136b85e_38 : Rule :=
  ⟨"县级以上人民政府", "加强人才队伍建设，将数据领域高层次、高技能以及紧缺人才纳入人才支持政策体系，完善专业技术职称评价体系，建立完善人才引进、培育、激励和评价机制，增强数字人才有效供给", .duty⟩
theorem rule_a517d136b85e_38 (e : Evidence) :
    review check_a517d136b85e_38 e = finding check_a517d136b85e_38.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_38.office check_a517d136b85e_38.remit = .yes :=
  seen_iff check_a517d136b85e_38 e
example : tests check_a517d136b85e_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十九条（节选）　县级以上人民政府应当加强数据基础设施规划建设和发展布局，统筹推动区域、行业、企业数据基础设施建设。
机构身份与应办事项记录
-/
def check_a517d136b85e_39 : Rule :=
  ⟨"县级以上人民政府", "加强数据基础设施规划建设和发展布局，统筹推动区域、行业、企业数据基础设施建设", .duty⟩
theorem rule_a517d136b85e_39 (e : Evidence) :
    review check_a517d136b85e_39 e = finding check_a517d136b85e_39.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_39.office check_a517d136b85e_39.remit = .yes :=
  seen_iff check_a517d136b85e_39 e
example : tests check_a517d136b85e_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十二条（节选）　县级以上人民政府应当立足产业基础和资源禀赋，培育和引进资源型、技术型、服务型、应用型、安全型以及基础设施等数据企业，建设特色数据产业集聚区。
机构身份与应办事项记录
-/
def check_a517d136b85e_42 : Rule :=
  ⟨"县级以上人民政府", "立足产业基础和资源禀赋，培育和引进资源型、技术型、服务型、应用型、安全型以及基础设施等数据企业，建设特色数据产业集聚区", .duty⟩
theorem rule_a517d136b85e_42 (e : Evidence) :
    review check_a517d136b85e_42 e = finding check_a517d136b85e_42.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_42.office check_a517d136b85e_42.remit = .yes :=
  seen_iff check_a517d136b85e_42 e
example : tests check_a517d136b85e_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十三条（节选）　县级以上人民政府应当支持培育数据集成、数据经纪、合规认证、安全审计、数据公证、资产评估、争议仲裁等数据领域专业服务机构，提升数据流通和交易全流程服务能力。
机构身份与应办事项记录
-/
def check_a517d136b85e_43 : Rule :=
  ⟨"县级以上人民政府", "支持培育数据集成、数据经纪、合规认证、安全审计、数据公证、资产评估、争议仲裁等数据领域专业服务机构，提升数据流通和交易全流程服务能力", .duty⟩
theorem rule_a517d136b85e_43 (e : Evidence) :
    review check_a517d136b85e_43 e = finding check_a517d136b85e_43.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_43.office check_a517d136b85e_43.remit = .yes :=
  seen_iff check_a517d136b85e_43 e
example : tests check_a517d136b85e_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门应当推动数据在工业制造领域的发展应用。
机构身份与应办事项记录
-/
def check_a517d136b85e_44 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推动数据在工业制造领域的发展应用", .duty⟩
theorem rule_a517d136b85e_44 (e : Evidence) :
    review check_a517d136b85e_44 e = finding check_a517d136b85e_44.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_44.office check_a517d136b85e_44.remit = .yes :=
  seen_iff check_a517d136b85e_44 e
example : tests check_a517d136b85e_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当推动数据在公共安全、市政管理、社会信用、教育服务、民生保障等社会治理重点领域的深度应用，提升社会治理能力和治理水平。
机构身份与应办事项记录
-/
def check_a517d136b85e_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推动数据在公共安全、市政管理、社会信用、教育服务、民生保障等社会治理重点领域的深度应用，提升社会治理能力和治理水平", .duty⟩
theorem rule_a517d136b85e_47 (e : Evidence) :
    review check_a517d136b85e_47 e = finding check_a517d136b85e_47.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_47.office check_a517d136b85e_47.remit = .yes :=
  seen_iff check_a517d136b85e_47 e
example : tests check_a517d136b85e_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十条（节选）　县级以上人民政府及有关部门应当创新监管理念和方式，建立健全鼓励创新、包容创新的容错纠错机制，对数据领域的新技术、新产业、新业态、新模式实行包容审慎监管。
机构身份与应办事项记录
-/
def check_a517d136b85e_50 : Rule :=
  ⟨"县级以上人民政府及有关部门", "创新监管理念和方式，建立健全鼓励创新、包容创新的容错纠错机制，对数据领域的新技术、新产业、新业态、新模式实行包容审慎监管", .duty⟩
theorem rule_a517d136b85e_50 (e : Evidence) :
    review check_a517d136b85e_50 e = finding check_a517d136b85e_50.role true ↔ e.sameCase = true ∧
    e.identity check_a517d136b85e_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a517d136b85e_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a517d136b85e_50.office check_a517d136b85e_50.remit = .yes :=
  seen_iff check_a517d136b85e_50 e
example : tests check_a517d136b85e_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第五条（节选）　县级以上人民政府应当加强对机动车和非道路移动机械排放污染防治工作的领导，建立健全监督管理机制，将其纳入大气污染防治目标考核，所需工作经费由本级财政予以保障。
机构身份与应办事项记录
-/
def check_5131b4984288_5 : Rule :=
  ⟨"县级以上人民政府", "加强对机动车和非道路移动机械排放污染防治工作的领导，建立健全监督管理机制，将其纳入大气污染防治目标考核，所需工作经费由本级财政予以保障", .duty⟩
theorem rule_5131b4984288_5 (e : Evidence) :
    review check_5131b4984288_5 e = finding check_5131b4984288_5.role true ↔ e.sameCase = true ∧
    e.identity check_5131b4984288_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5131b4984288_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5131b4984288_5.office check_5131b4984288_5.remit = .yes :=
  seen_iff check_5131b4984288_5 e
example : tests check_5131b4984288_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第七条（节选）　各级人民政府及其有关部门应当加强机动车和非道路移动机械排放污染防治宣传教育。
机构身份与应办事项记录
-/
def check_5131b4984288_7 : Rule :=
  ⟨"各级人民政府及其有关部门", "加强机动车和非道路移动机械排放污染防治宣传教育", .duty⟩
theorem rule_5131b4984288_7 (e : Evidence) :
    review check_5131b4984288_7 e = finding check_5131b4984288_7.role true ↔ e.sameCase = true ∧
    e.identity check_5131b4984288_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5131b4984288_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5131b4984288_7.office check_5131b4984288_7.remit = .yes :=
  seen_iff check_5131b4984288_7 e
example : tests check_5131b4984288_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十四条（节选）　机动车、非道路移动机械维修单位应当按照大气污染防治要求和国家技术规范对机动车、非道路移动机械进行维修和保养，使其达到规定的排放标准。
机构身份与应办事项记录
-/
def check_5131b4984288_14 : Rule :=
  ⟨"机动车、非道路移动机械维修单位", "按照大气污染防治要求和国家技术规范对机动车、非道路移动机械进行维修和保养，使其达到规定的排放标准", .duty⟩
theorem rule_5131b4984288_14 (e : Evidence) :
    review check_5131b4984288_14 e = finding check_5131b4984288_14.role true ↔ e.sameCase = true ∧
    e.identity check_5131b4984288_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5131b4984288_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5131b4984288_14.office check_5131b4984288_14.remit = .yes :=
  seen_iff check_5131b4984288_14 e
example : tests check_5131b4984288_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十六条（节选）　生态环境主管部门应当建立非道路移动机械登记管理平台，对自治区内使用的非道路移动机械实行统一编码管理，数据信息全区共享。
机构身份与应办事项记录
-/
def check_5131b4984288_16 : Rule :=
  ⟨"生态环境主管部门", "建立非道路移动机械登记管理平台，对自治区内使用的非道路移动机械实行统一编码管理，数据信息全区共享", .duty⟩
theorem rule_5131b4984288_16 (e : Evidence) :
    review check_5131b4984288_16 e = finding check_5131b4984288_16.role true ↔ e.sameCase = true ∧
    e.identity check_5131b4984288_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5131b4984288_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5131b4984288_16.office check_5131b4984288_16.remit = .yes :=
  seen_iff check_5131b4984288_16 e
example : tests check_5131b4984288_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十七条（节选）　建设单位应当明确要求施工单位使用或者租赁已进行编码登记且符合排放标准的非道路移动机械。
机构身份与应办事项记录
-/
def check_5131b4984288_17 : Rule :=
  ⟨"建设单位", "明确要求施工单位使用或者租赁已进行编码登记且符合排放标准的非道路移动机械", .duty⟩
theorem rule_5131b4984288_17 (e : Evidence) :
    review check_5131b4984288_17 e = finding check_5131b4984288_17.role true ↔ e.sameCase = true ∧
    e.identity check_5131b4984288_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5131b4984288_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5131b4984288_17.office check_5131b4984288_17.remit = .yes :=
  seen_iff check_5131b4984288_17 e
example : tests check_5131b4984288_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十四条（节选）　村民选举委员会应当于选举日前三十日在村民委员会和各村民小组所在地公告选举日期、登记截止日期、逾期不登记的处理方法等事项。
机构身份与应办事项记录
-/
def check_03e8974e4416_14 : Rule :=
  ⟨"村民选举委员会", "于选举日前三十日在村民委员会和各村民小组所在地公告选举日期、登记截止日期、逾期不登记的处理方法等事项", .duty⟩
theorem rule_03e8974e4416_14 (e : Evidence) :
    review check_03e8974e4416_14 e = finding check_03e8974e4416_14.role true ↔ e.sameCase = true ∧
    e.identity check_03e8974e4416_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03e8974e4416_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03e8974e4416_14.office check_03e8974e4416_14.remit = .yes :=
  seen_iff check_03e8974e4416_14 e
example : tests check_03e8974e4416_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十六条（节选）　村民选举委员会应当在选举日二十日前在村民委员会和各村民小组所在地公布登记参加选举的村民名单。
机构身份与应办事项记录
-/
def check_03e8974e4416_16 : Rule :=
  ⟨"村民选举委员会", "在选举日二十日前在村民委员会和各村民小组所在地公布登记参加选举的村民名单", .duty⟩
theorem rule_03e8974e4416_16 (e : Evidence) :
    review check_03e8974e4416_16 e = finding check_03e8974e4416_16.role true ↔ e.sameCase = true ∧
    e.identity check_03e8974e4416_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03e8974e4416_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03e8974e4416_16.office check_03e8974e4416_16.remit = .yes :=
  seen_iff check_03e8974e4416_16 e
example : tests check_03e8974e4416_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十条（节选）　村民委员会应当在接到罢免要求或者罢免建议后一个月内召开村民会议进行投票表决。
机构身份与应办事项记录
-/
def check_03e8974e4416_40 : Rule :=
  ⟨"村民委员会", "在接到罢免要求或者罢免建议后一个月内召开村民会议进行投票表决", .duty⟩
theorem rule_03e8974e4416_40 (e : Evidence) :
    review check_03e8974e4416_40 e = finding check_03e8974e4416_40.role true ↔ e.sameCase = true ∧
    e.identity check_03e8974e4416_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03e8974e4416_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03e8974e4416_40.office check_03e8974e4416_40.remit = .yes :=
  seen_iff check_03e8974e4416_40 e
example : tests check_03e8974e4416_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
