import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第五条（节选）　县（市）人民政府应当加强对养犬管理工作的领导，保障养犬管理相关工作经费，建立养犬管理协调机制，解决养犬管理工作中的重要问题。
机构身份与应办事项记录
-/
def check_bac08cd5f46c_5 : Rule :=
  ⟨"县（市）人民政府", "加强对养犬管理工作的领导，保障养犬管理相关工作经费，建立养犬管理协调机制，解决养犬管理工作中的重要问题", .duty⟩
theorem rule_bac08cd5f46c_5 (e : Evidence) :
    review check_bac08cd5f46c_5 e = finding check_bac08cd5f46c_5.role true ↔ e.sameCase = true ∧
    e.identity check_bac08cd5f46c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bac08cd5f46c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bac08cd5f46c_5.office check_bac08cd5f46c_5.remit = .yes :=
  seen_iff check_bac08cd5f46c_5 e
example : tests check_bac08cd5f46c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四条（节选）　县（市）人民政府应当将城市管理各项工作纳入国民经济和社会发展规划、国土空间规划，城市管理经费列入同级财政预算，并与城市发展速度和规模相适应。
机构身份与应办事项记录
-/
def check_ee8032f9c823_4 : Rule :=
  ⟨"县（市）人民政府", "将城市管理各项工作纳入国民经济和社会发展规划、国土空间规划，城市管理经费列入同级财政预算，并与城市发展速度和规模相适应", .duty⟩
theorem rule_ee8032f9c823_4 (e : Evidence) :
    review check_ee8032f9c823_4 e = finding check_ee8032f9c823_4.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_4.office check_ee8032f9c823_4.remit = .yes :=
  seen_iff check_ee8032f9c823_4 e
example : tests check_ee8032f9c823_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第七条（节选）　县（市）人民政府应当推行城市精细化管理方式，建立高效监督的协调指挥机制，建立城市精细化管理标准体系，建立数字化城市管理监督指挥平台，逐步实现城市精细化管理全覆盖。
机构身份与应办事项记录
-/
def check_ee8032f9c823_7 : Rule :=
  ⟨"县（市）人民政府", "推行城市精细化管理方式，建立高效监督的协调指挥机制，建立城市精细化管理标准体系，建立数字化城市管理监督指挥平台，逐步实现城市精细化管理全覆盖", .duty⟩
theorem rule_ee8032f9c823_7 (e : Evidence) :
    review check_ee8032f9c823_7 e = finding check_ee8032f9c823_7.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_7.office check_ee8032f9c823_7.remit = .yes :=
  seen_iff check_ee8032f9c823_7 e
example : tests check_ee8032f9c823_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第八条（节选）　县（市）人民政府应当加强宣传教育，引导和规范公共文明行为，弘扬社会主义核心价值观，提升市民文明素质和城市文明水平。
机构身份与应办事项记录
-/
def check_ee8032f9c823_8 : Rule :=
  ⟨"县（市）人民政府", "加强宣传教育，引导和规范公共文明行为，弘扬社会主义核心价值观，提升市民文明素质和城市文明水平", .duty⟩
theorem rule_ee8032f9c823_8 (e : Evidence) :
    review check_ee8032f9c823_8 e = finding check_ee8032f9c823_8.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_8.office check_ee8032f9c823_8.remit = .yes :=
  seen_iff check_ee8032f9c823_8 e
example : tests check_ee8032f9c823_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十二条（节选）　县（市）人民政府应当加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖。
机构身份与应办事项记录
-/
def check_ee8032f9c823_12 : Rule :=
  ⟨"县（市）人民政府", "加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖", .duty⟩
theorem rule_ee8032f9c823_12 (e : Evidence) :
    review check_ee8032f9c823_12 e = finding check_ee8032f9c823_12.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_12.office check_ee8032f9c823_12.remit = .yes :=
  seen_iff check_ee8032f9c823_12 e
example : tests check_ee8032f9c823_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十三条（节选）　厨余垃圾产生单位应当按照县（市）人民政府确定的城市生活垃圾处理费相关标准缴纳厨余垃圾处理费。
机构身份与应办事项记录
-/
def check_ee8032f9c823_13 : Rule :=
  ⟨"厨余垃圾产生单位", "按照县（市）人民政府确定的城市生活垃圾处理费相关标准缴纳厨余垃圾处理费", .duty⟩
theorem rule_ee8032f9c823_13 (e : Evidence) :
    review check_ee8032f9c823_13 e = finding check_ee8032f9c823_13.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_13.office check_ee8032f9c823_13.remit = .yes :=
  seen_iff check_ee8032f9c823_13 e
example : tests check_ee8032f9c823_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十六条（节选）　县（市）人民政府负责确定清除冰雪区域责任人。
机构身份与职责记录
-/
def check_ee8032f9c823_16 : Rule :=
  ⟨"县（市）人民政府", "确定清除冰雪区域责任人", .responsible⟩
theorem rule_ee8032f9c823_16 (e : Evidence) :
    review check_ee8032f9c823_16 e = finding check_ee8032f9c823_16.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_16.office check_ee8032f9c823_16.remit = .yes :=
  seen_iff check_ee8032f9c823_16 e
example : tests check_ee8032f9c823_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十七条（节选）　县（市）人民政府应当加强城镇公园、绿地建设，保持公园、绿地整洁美观。
机构身份与应办事项记录
-/
def check_ee8032f9c823_17 : Rule :=
  ⟨"县（市）人民政府", "加强城镇公园、绿地建设，保持公园、绿地整洁美观", .duty⟩
theorem rule_ee8032f9c823_17 (e : Evidence) :
    review check_ee8032f9c823_17 e = finding check_ee8032f9c823_17.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_17.office check_ee8032f9c823_17.remit = .yes :=
  seen_iff check_ee8032f9c823_17 e
example : tests check_ee8032f9c823_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十九条（节选）　县（市）人民政府相关部门应当加强城市市政公用设施的管理，及时修复、更换损毁的设施，保持各项设施完好和正常运行。
机构身份与应办事项记录
-/
def check_ee8032f9c823_19 : Rule :=
  ⟨"县（市）人民政府相关部门", "加强城市市政公用设施的管理，及时修复、更换损毁的设施，保持各项设施完好和正常运行", .duty⟩
theorem rule_ee8032f9c823_19 (e : Evidence) :
    review check_ee8032f9c823_19 e = finding check_ee8032f9c823_19.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_19.office check_ee8032f9c823_19.remit = .yes :=
  seen_iff check_ee8032f9c823_19 e
example : tests check_ee8032f9c823_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十三条（节选）　县（市）人民政府应当加强停车场建设和管理的组织领导，建立综合协调机制，制定发展、扶持与鼓励的相关政策。
机构身份与应办事项记录
-/
def check_ee8032f9c823_23 : Rule :=
  ⟨"县（市）人民政府", "加强停车场建设和管理的组织领导，建立综合协调机制，制定发展、扶持与鼓励的相关政策", .duty⟩
theorem rule_ee8032f9c823_23 (e : Evidence) :
    review check_ee8032f9c823_23 e = finding check_ee8032f9c823_23.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_23.office check_ee8032f9c823_23.remit = .yes :=
  seen_iff check_ee8032f9c823_23 e
example : tests check_ee8032f9c823_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十九条（节选）　县（市）人民政府应当合理设置占用城市道路和公共场地开办的早市、夜市、临时农副产品市场等集贸市场，完善配套设施，维护市场交易秩序，保护经营者和消费者的合法权益。
机构身份与应办事项记录
-/
def check_ee8032f9c823_29 : Rule :=
  ⟨"县（市）人民政府", "合理设置占用城市道路和公共场地开办的早市、夜市、临时农副产品市场等集贸市场，完善配套设施，维护市场交易秩序，保护经营者和消费者的合法权益", .duty⟩
theorem rule_ee8032f9c823_29 (e : Evidence) :
    review check_ee8032f9c823_29 e = finding check_ee8032f9c823_29.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_29.office check_ee8032f9c823_29.remit = .yes :=
  seen_iff check_ee8032f9c823_29 e
example : tests check_ee8032f9c823_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十条（节选）　城市管理部门应当建立健全城市管理协调联动工作机制，协调有关部门做好城市管理执法工作。
机构身份与应办事项记录
-/
def check_ee8032f9c823_30 : Rule :=
  ⟨"城市管理部门", "建立健全城市管理协调联动工作机制，协调有关部门做好城市管理执法工作", .duty⟩
theorem rule_ee8032f9c823_30 (e : Evidence) :
    review check_ee8032f9c823_30 e = finding check_ee8032f9c823_30.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_30.office check_ee8032f9c823_30.remit = .yes :=
  seen_iff check_ee8032f9c823_30 e
example : tests check_ee8032f9c823_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十二条（节选）　城市管理执法人员应当持证上岗。
机构身份与应办事项记录
-/
def check_ee8032f9c823_32 : Rule :=
  ⟨"城市管理执法人员", "持证上岗", .duty⟩
theorem rule_ee8032f9c823_32 (e : Evidence) :
    review check_ee8032f9c823_32 e = finding check_ee8032f9c823_32.role true ↔ e.sameCase = true ∧
    e.identity check_ee8032f9c823_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee8032f9c823_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee8032f9c823_32.office check_ee8032f9c823_32.remit = .yes :=
  seen_iff check_ee8032f9c823_32 e
example : tests check_ee8032f9c823_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第五条（节选）　州、县（市）人民政府应当组织有关部门建立完善安全风险评估与论证机制，按照安全风险管控要求，进行产业规划和空间布局，并对位置相邻、行业相近、业态相似的生产经营单位实施重大安全风险联防联控。
机构身份与应办事项记录
-/
def check_485532ed9ccc_5 : Rule :=
  ⟨"州、县（市）人民政府", "组织有关部门建立完善安全风险评估与论证机制，按照安全风险管控要求，进行产业规划和空间布局，并对位置相邻、行业相近、业态相似的生产经营单位实施重大安全风险联防联控", .duty⟩
theorem rule_485532ed9ccc_5 (e : Evidence) :
    review check_485532ed9ccc_5 e = finding check_485532ed9ccc_5.role true ↔ e.sameCase = true ∧
    e.identity check_485532ed9ccc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_485532ed9ccc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_485532ed9ccc_5.office check_485532ed9ccc_5.remit = .yes :=
  seen_iff check_485532ed9ccc_5 e
example : tests check_485532ed9ccc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第五条（节选）　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，明确工作目标、任务和要求，将文明行为促进工作经费纳入年度财政预算。
机构身份与应办事项记录
-/
def check_79ab1049284c_5 : Rule :=
  ⟨"州、县（市）人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，明确工作目标、任务和要求，将文明行为促进工作经费纳入年度财政预算", .duty⟩
theorem rule_79ab1049284c_5 (e : Evidence) :
    review check_79ab1049284c_5 e = finding check_79ab1049284c_5.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_5.office check_79ab1049284c_5.remit = .yes :=
  seen_iff check_79ab1049284c_5 e
example : tests check_79ab1049284c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第七条（节选）　州、县（市）人民政府及其有关部门应当按照各自职责做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_79ab1049284c_7 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "按照各自职责做好文明行为促进工作", .duty⟩
theorem rule_79ab1049284c_7 (e : Evidence) :
    review check_79ab1049284c_7 e = finding check_79ab1049284c_7.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_7.office check_79ab1049284c_7.remit = .yes :=
  seen_iff check_79ab1049284c_7 e
example : tests check_79ab1049284c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十条（节选）　州、县（市）人民政府应当将文明行为促进工作纳入工作目标考核，指导督促相关部门落实责任，保障文明行为促进工作开展。
机构身份与应办事项记录
-/
def check_79ab1049284c_30 : Rule :=
  ⟨"州、县（市）人民政府", "将文明行为促进工作纳入工作目标考核，指导督促相关部门落实责任，保障文明行为促进工作开展", .duty⟩
theorem rule_79ab1049284c_30 (e : Evidence) :
    review check_79ab1049284c_30 e = finding check_79ab1049284c_30.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_30.office check_79ab1049284c_30.remit = .yes :=
  seen_iff check_79ab1049284c_30 e
example : tests check_79ab1049284c_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十四条（节选）　网信等部门应当加强网络空间治理，净化网络环境，推动网络文明建设。
机构身份与应办事项记录
-/
def check_79ab1049284c_34 : Rule :=
  ⟨"网信等部门", "加强网络空间治理，净化网络环境，推动网络文明建设", .duty⟩
theorem rule_79ab1049284c_34 (e : Evidence) :
    review check_79ab1049284c_34 e = finding check_79ab1049284c_34.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_34.office check_79ab1049284c_34.remit = .yes :=
  seen_iff check_79ab1049284c_34 e
example : tests check_79ab1049284c_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十五条（节选）　教育主管部门和学校应当将文明行为教育纳入教育教学内容，建立健全校园文明公约，创建文明校园。
机构身份与应办事项记录
-/
def check_79ab1049284c_35 : Rule :=
  ⟨"教育主管部门和学校", "将文明行为教育纳入教育教学内容，建立健全校园文明公约，创建文明校园", .duty⟩
theorem rule_79ab1049284c_35 (e : Evidence) :
    review check_79ab1049284c_35 e = finding check_79ab1049284c_35.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_35.office check_79ab1049284c_35.remit = .yes :=
  seen_iff check_79ab1049284c_35 e
example : tests check_79ab1049284c_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十六条（节选）　城市管理主管部门应当完善市容环境管理网络，加强生活垃圾分类处理、污水处理设施和公共厕所的建设，对城市管理中的不文明行为加强监管，及时制止，依法查处。
机构身份与应办事项记录
-/
def check_79ab1049284c_36 : Rule :=
  ⟨"城市管理主管部门", "完善市容环境管理网络，加强生活垃圾分类处理、污水处理设施和公共厕所的建设，对城市管理中的不文明行为加强监管，及时制止，依法查处", .duty⟩
theorem rule_79ab1049284c_36 (e : Evidence) :
    review check_79ab1049284c_36 e = finding check_79ab1049284c_36.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_36.office check_79ab1049284c_36.remit = .yes :=
  seen_iff check_79ab1049284c_36 e
example : tests check_79ab1049284c_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十八条（节选）　交通运输主管部门应当加强对公交车、出租车驾驶员的文明行为规范教育，提高从业者职业道德和文明素质，提升文明服务水平。
机构身份与应办事项记录
-/
def check_79ab1049284c_38 : Rule :=
  ⟨"交通运输主管部门", "加强对公交车、出租车驾驶员的文明行为规范教育，提高从业者职业道德和文明素质，提升文明服务水平", .duty⟩
theorem rule_79ab1049284c_38 (e : Evidence) :
    review check_79ab1049284c_38 e = finding check_79ab1049284c_38.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_38.office check_79ab1049284c_38.remit = .yes :=
  seen_iff check_79ab1049284c_38 e
example : tests check_79ab1049284c_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十一条（节选）　生态环境保护、水利、林业和草原等主管部门应当根据职责范围，及时制止影响和污染大气、水、土壤、河道整洁以及毁损绿化等不文明行为。
机构身份与应办事项记录
-/
def check_79ab1049284c_41 : Rule :=
  ⟨"生态环境保护、水利、林业和草原等主管部门", "根据职责范围，及时制止影响和污染大气、水、土壤、河道整洁以及毁损绿化等不文明行为", .duty⟩
theorem rule_79ab1049284c_41 (e : Evidence) :
    review check_79ab1049284c_41 e = finding check_79ab1049284c_41.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_41.office check_79ab1049284c_41.remit = .yes :=
  seen_iff check_79ab1049284c_41 e
example : tests check_79ab1049284c_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十二条（节选）　市场监管、文化旅游、商务等主管部门应当推进市场主体信用体系建设，通过组织开展信用信息公示、文明诚信市场和放心消费创建等工作，引导市场主体文明诚信经营。
机构身份与应办事项记录
-/
def check_79ab1049284c_42 : Rule :=
  ⟨"市场监管、文化旅游、商务等主管部门", "推进市场主体信用体系建设，通过组织开展信用信息公示、文明诚信市场和放心消费创建等工作，引导市场主体文明诚信经营", .duty⟩
theorem rule_79ab1049284c_42 (e : Evidence) :
    review check_79ab1049284c_42 e = finding check_79ab1049284c_42.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_42.office check_79ab1049284c_42.remit = .yes :=
  seen_iff check_79ab1049284c_42 e
example : tests check_79ab1049284c_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十三条（节选）　乡镇人民政府、街道办事处和村（居）民委员会应当开展经常性文明素养教育，推动移风易俗，治理陈规陋习。
机构身份与应办事项记录
-/
def check_79ab1049284c_43 : Rule :=
  ⟨"乡镇人民政府、街道办事处和村（居）民委员会", "开展经常性文明素养教育，推动移风易俗，治理陈规陋习", .duty⟩
theorem rule_79ab1049284c_43 (e : Evidence) :
    review check_79ab1049284c_43 e = finding check_79ab1049284c_43.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_43.office check_79ab1049284c_43.remit = .yes :=
  seen_iff check_79ab1049284c_43 e
example : tests check_79ab1049284c_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十四条（节选）　工会、共青团、妇联等群团组织应当结合各自职责，加强对职工、青少年、妇女的文明行为教育引导。
机构身份与应办事项记录
-/
def check_79ab1049284c_44 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "结合各自职责，加强对职工、青少年、妇女的文明行为教育引导", .duty⟩
theorem rule_79ab1049284c_44 (e : Evidence) :
    review check_79ab1049284c_44 e = finding check_79ab1049284c_44.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_44.office check_79ab1049284c_44.remit = .yes :=
  seen_iff check_79ab1049284c_44 e
example : tests check_79ab1049284c_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十八条（节选）　行政执法部门应当建立查处不文明行为的执法信息共享机制。
机构身份与应办事项记录
-/
def check_79ab1049284c_48 : Rule :=
  ⟨"行政执法部门", "建立查处不文明行为的执法信息共享机制", .duty⟩
theorem rule_79ab1049284c_48 (e : Evidence) :
    review check_79ab1049284c_48 e = finding check_79ab1049284c_48.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_48.office check_79ab1049284c_48.remit = .yes :=
  seen_iff check_79ab1049284c_48 e
example : tests check_79ab1049284c_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十九条（节选）　州、县（市）精神文明建设指导委员会办事机构应当公开监督渠道，接受公众的监督。
机构身份与应办事项记录
-/
def check_79ab1049284c_49 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会办事机构", "公开监督渠道，接受公众的监督", .duty⟩
theorem rule_79ab1049284c_49 (e : Evidence) :
    review check_79ab1049284c_49 e = finding check_79ab1049284c_49.role true ↔ e.sameCase = true ∧
    e.identity check_79ab1049284c_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79ab1049284c_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79ab1049284c_49.office check_79ab1049284c_49.remit = .yes :=
  seen_iff check_79ab1049284c_49 e
example : tests check_79ab1049284c_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
