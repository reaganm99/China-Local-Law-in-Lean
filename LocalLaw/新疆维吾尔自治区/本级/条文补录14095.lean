import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十七条（节选）　县级以上人民政府应当推进旅游与就业相结合，支持农民因地制宜开办农家乐、旅游民宿，发展观光、休闲农业，或者依法以承包经营的土地、林地、草场和自有房屋等入股旅游合作社、龙头企业、景区(点)，参与旅游经营。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_47 : Rule :=
  ⟨"县级以上人民政府", "推进旅游与就业相结合，支持农民因地制宜开办农家乐、旅游民宿，发展观光、休闲农业，或者依法以承包经营的土地、林地、草场和自有房屋等入股旅游合作社、龙头企业、景区(点)，参与旅游经营", .duty⟩
theorem rule_75d03c0d81c4_47 (e : Evidence) :
    review check_75d03c0d81c4_47 e = finding check_75d03c0d81c4_47.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_47.office check_75d03c0d81c4_47.remit = .yes :=
  seen_iff check_75d03c0d81c4_47 e
example : tests check_75d03c0d81c4_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十八条（节选）　县级以上人民政府文化和旅游主管部门应当组织有关单位利用专业会议、体育赛事、文艺演出、科技交流、商贸会展、友好往来等活动开发专项旅游产品，举办有影响力的旅游节庆及主题活动。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_48 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "组织有关单位利用专业会议、体育赛事、文艺演出、科技交流、商贸会展、友好往来等活动开发专项旅游产品，举办有影响力的旅游节庆及主题活动", .duty⟩
theorem rule_75d03c0d81c4_48 (e : Evidence) :
    review check_75d03c0d81c4_48 e = finding check_75d03c0d81c4_48.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_48.office check_75d03c0d81c4_48.remit = .yes :=
  seen_iff check_75d03c0d81c4_48 e
example : tests check_75d03c0d81c4_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十九条（节选）　县级以上人民政府应当按照城乡融合发展要求，统筹建设城乡基础设施和公共服务设施，逐步实现旅游公共服务覆盖社区和乡村，完善老年人和残疾人旅游服务设施，建设老年人、残疾人旅游无障碍环境。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_49 : Rule :=
  ⟨"县级以上人民政府", "按照城乡融合发展要求，统筹建设城乡基础设施和公共服务设施，逐步实现旅游公共服务覆盖社区和乡村，完善老年人和残疾人旅游服务设施，建设老年人、残疾人旅游无障碍环境", .duty⟩
theorem rule_75d03c0d81c4_49 (e : Evidence) :
    review check_75d03c0d81c4_49 e = finding check_75d03c0d81c4_49.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_49.office check_75d03c0d81c4_49.remit = .yes :=
  seen_iff check_75d03c0d81c4_49 e
example : tests check_75d03c0d81c4_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十三条（节选）　县级以上人民政府文化和旅游主管部门应当会同有关部门建立健全旅游服务标准体系，推广实施旅游新业态服务标准，促进品牌化发展。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_53 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "会同有关部门建立健全旅游服务标准体系，推广实施旅游新业态服务标准，促进品牌化发展", .duty⟩
theorem rule_75d03c0d81c4_53 (e : Evidence) :
    review check_75d03c0d81c4_53 e = finding check_75d03c0d81c4_53.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_53.office check_75d03c0d81c4_53.remit = .yes :=
  seen_iff check_75d03c0d81c4_53 e
example : tests check_75d03c0d81c4_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十四条（节选）　旅游经营者应当加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_54 : Rule :=
  ⟨"旅游经营者", "加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务", .duty⟩
theorem rule_75d03c0d81c4_54 (e : Evidence) :
    review check_75d03c0d81c4_54 e = finding check_75d03c0d81c4_54.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_54.office check_75d03c0d81c4_54.remit = .yes :=
  seen_iff check_75d03c0d81c4_54 e
example : tests check_75d03c0d81c4_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十六条（节选）　县级以上人民政府文化和旅游主管部门应当会同发展和改革、市场监督管理等部门推进旅游诚信体系建设，建立健全旅游经营者、旅游从业人员的诚信记录和信息共享机制，完善旅游业信用公示制度、守信联合激励和失信联合惩戒制度。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_56 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "会同发展和改革、市场监督管理等部门推进旅游诚信体系建设，建立健全旅游经营者、旅游从业人员的诚信记录和信息共享机制，完善旅游业信用公示制度、守信联合激励和失信联合惩戒制度", .duty⟩
theorem rule_75d03c0d81c4_56 (e : Evidence) :
    review check_75d03c0d81c4_56 e = finding check_75d03c0d81c4_56.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_56.office check_75d03c0d81c4_56.remit = .yes :=
  seen_iff check_75d03c0d81c4_56 e
example : tests check_75d03c0d81c4_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十七条（节选）　县级以上人民政府文化和旅游主管部门应当建立旅游服务质量评价体系，组织或者委托第三方机构，通过旅游者问卷调查、网络评论调查、旅游投诉分析等方式，开展以旅游者满意度调查为核心的旅游服务质量评价，形成旅游服务质量报告，定期向社会公布。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_57 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "建立旅游服务质量评价体系，组织或者委托第三方机构，通过旅游者问卷调查、网络评论调查、旅游投诉分析等方式，开展以旅游者满意度调查为核心的旅游服务质量评价，形成旅游服务质量报告，定期向社会公布", .duty⟩
theorem rule_75d03c0d81c4_57 (e : Evidence) :
    review check_75d03c0d81c4_57 e = finding check_75d03c0d81c4_57.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_57.office check_75d03c0d81c4_57.remit = .yes :=
  seen_iff check_75d03c0d81c4_57 e
example : tests check_75d03c0d81c4_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六十一条（节选）　县级以上人民政府应当加强旅游统计工作。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_61 : Rule :=
  ⟨"县级以上人民政府", "加强旅游统计工作", .duty⟩
theorem rule_75d03c0d81c4_61 (e : Evidence) :
    review check_75d03c0d81c4_61 e = finding check_75d03c0d81c4_61.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_61.office check_75d03c0d81c4_61.remit = .yes :=
  seen_iff check_75d03c0d81c4_61 e
example : tests check_75d03c0d81c4_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十四条（节选）　县级以上人民政府民政部门应当明确相关内设机构或者专门人员，负责未成年人保护工作。
机构身份与应办事项记录
-/
def check_5206f77c34a1_34 : Rule :=
  ⟨"县级以上人民政府民政部门", "明确相关内设机构或者专门人员，负责未成年人保护工作", .duty⟩
theorem rule_5206f77c34a1_34 (e : Evidence) :
    review check_5206f77c34a1_34 e = finding check_5206f77c34a1_34.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_34.office check_5206f77c34a1_34.remit = .yes :=
  seen_iff check_5206f77c34a1_34 e
example : tests check_5206f77c34a1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十五条（节选）　各级人民政府应当保障未成年人依法接受教育的权利。
机构身份与应办事项记录
-/
def check_5206f77c34a1_35 : Rule :=
  ⟨"各级人民政府", "保障未成年人依法接受教育的权利", .duty⟩
theorem rule_5206f77c34a1_35 (e : Evidence) :
    review check_5206f77c34a1_35 e = finding check_5206f77c34a1_35.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_35.office check_5206f77c34a1_35.remit = .yes :=
  seen_iff check_5206f77c34a1_35 e
example : tests check_5206f77c34a1_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十六条（节选）　教育行政部门应当建立科学的教育教学评价制度，加大对中小学校未成年人保护工作的指导，采取措施督促学校减轻未成年学生过重的学习负担。
机构身份与应办事项记录
-/
def check_5206f77c34a1_36 : Rule :=
  ⟨"教育行政部门", "建立科学的教育教学评价制度，加大对中小学校未成年人保护工作的指导，采取措施督促学校减轻未成年学生过重的学习负担", .duty⟩
theorem rule_5206f77c34a1_36 (e : Evidence) :
    review check_5206f77c34a1_36 e = finding check_5206f77c34a1_36.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_36.office check_5206f77c34a1_36.remit = .yes :=
  seen_iff check_5206f77c34a1_36 e
example : tests check_5206f77c34a1_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十七条（节选）　教育行政部门和其他有关部门应当保障特殊教育学校（班）、幼儿园的办学、办园条件，指导学校、幼儿园加强无障碍环境建设，鼓励和支持社会力量举办特殊教育学校（班）、幼儿园。
机构身份与应办事项记录
-/
def check_5206f77c34a1_37 : Rule :=
  ⟨"教育行政部门和其他有关部门", "保障特殊教育学校（班）、幼儿园的办学、办园条件，指导学校、幼儿园加强无障碍环境建设，鼓励和支持社会力量举办特殊教育学校（班）、幼儿园", .duty⟩
theorem rule_5206f77c34a1_37 (e : Evidence) :
    review check_5206f77c34a1_37 e = finding check_5206f77c34a1_37.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_37.office check_5206f77c34a1_37.remit = .yes :=
  seen_iff check_5206f77c34a1_37 e
example : tests check_5206f77c34a1_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十八条（节选）　各级人民政府及有关部门应当按照国家和自治区有关规定，加强对图书、报刊、影视节目、音像制品、电子出版物等文化产品市场的监督管理，依法及时查处危害未成年人身心健康的文化产品。
机构身份与应办事项记录
-/
def check_5206f77c34a1_38 : Rule :=
  ⟨"各级人民政府及有关部门", "按照国家和自治区有关规定，加强对图书、报刊、影视节目、音像制品、电子出版物等文化产品市场的监督管理，依法及时查处危害未成年人身心健康的文化产品", .duty⟩
theorem rule_5206f77c34a1_38 (e : Evidence) :
    review check_5206f77c34a1_38 e = finding check_5206f77c34a1_38.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_38.office check_5206f77c34a1_38.remit = .yes :=
  seen_iff check_5206f77c34a1_38 e
example : tests check_5206f77c34a1_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十二条（节选）　民政部门应当建立收养信息档案，加强收养后续跟踪评估，动态掌握被收养人成长状况。
机构身份与应办事项记录
-/
def check_5206f77c34a1_42 : Rule :=
  ⟨"民政部门", "建立收养信息档案，加强收养后续跟踪评估，动态掌握被收养人成长状况", .duty⟩
theorem rule_5206f77c34a1_42 (e : Evidence) :
    review check_5206f77c34a1_42 e = finding check_5206f77c34a1_42.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_42.office check_5206f77c34a1_42.remit = .yes :=
  seen_iff check_5206f77c34a1_42 e
example : tests check_5206f77c34a1_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十四条（节选）　各级人民政府应当指导居民委员会、村民委员会、学校按照规定建立未成年人信息档案、改善学校寄宿条件、落实社会保障等关爱帮扶工作。
机构身份与应办事项记录
-/
def check_5206f77c34a1_44 : Rule :=
  ⟨"各级人民政府", "指导居民委员会、村民委员会、学校按照规定建立未成年人信息档案、改善学校寄宿条件、落实社会保障等关爱帮扶工作", .duty⟩
theorem rule_5206f77c34a1_44 (e : Evidence) :
    review check_5206f77c34a1_44 e = finding check_5206f77c34a1_44.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_44.office check_5206f77c34a1_44.remit = .yes :=
  seen_iff check_5206f77c34a1_44 e
example : tests check_5206f77c34a1_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十六条（节选）　县级以上人民政府应当建立未成年人保护管理信息系统，实现未成年人保护、救助信息互联互通、资源共享，提高协作水平。
机构身份与应办事项记录
-/
def check_5206f77c34a1_46 : Rule :=
  ⟨"县级以上人民政府", "建立未成年人保护管理信息系统，实现未成年人保护、救助信息互联互通、资源共享，提高协作水平", .duty⟩
theorem rule_5206f77c34a1_46 (e : Evidence) :
    review check_5206f77c34a1_46 e = finding check_5206f77c34a1_46.role true ↔ e.sameCase = true ∧
    e.identity check_5206f77c34a1_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5206f77c34a1_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5206f77c34a1_46.office check_5206f77c34a1_46.remit = .yes :=
  seen_iff check_5206f77c34a1_46 e
example : tests check_5206f77c34a1_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十三条（节选）　上届村民委员会应当及时公布村民选举委员会成员名单，并报乡级选举工作机构备案。
机构身份与应办事项记录
-/
def check_dbf913d3f972_13 : Rule :=
  ⟨"上届村民委员会", "及时公布村民选举委员会成员名单，并报乡级选举工作机构备案", .duty⟩
theorem rule_dbf913d3f972_13 (e : Evidence) :
    review check_dbf913d3f972_13 e = finding check_dbf913d3f972_13.role true ↔ e.sameCase = true ∧
    e.identity check_dbf913d3f972_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbf913d3f972_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbf913d3f972_13.office check_dbf913d3f972_13.remit = .yes :=
  seen_iff check_dbf913d3f972_13 e
example : tests check_dbf913d3f972_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十九条（节选）　村民选举委员会应当在选举日的二十日前公布登记参加选举的村民名单。
机构身份与应办事项记录
-/
def check_dbf913d3f972_19 : Rule :=
  ⟨"村民选举委员会", "在选举日的二十日前公布登记参加选举的村民名单", .duty⟩
theorem rule_dbf913d3f972_19 (e : Evidence) :
    review check_dbf913d3f972_19 e = finding check_dbf913d3f972_19.role true ↔ e.sameCase = true ∧
    e.identity check_dbf913d3f972_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbf913d3f972_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbf913d3f972_19.office check_dbf913d3f972_19.remit = .yes :=
  seen_iff check_dbf913d3f972_19 e
example : tests check_dbf913d3f972_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十九条（节选）　新一届村民委员会应当自上届村民委员会工作移交完毕之日起组织召开村民会议或者村民代表会议，组织召开各村民小组会议推选村民小组组长。
机构身份与应办事项记录
-/
def check_dbf913d3f972_39 : Rule :=
  ⟨"新一届村民委员会", "自上届村民委员会工作移交完毕之日起组织召开村民会议或者村民代表会议，组织召开各村民小组会议推选村民小组组长", .duty⟩
theorem rule_dbf913d3f972_39 (e : Evidence) :
    review check_dbf913d3f972_39 e = finding check_dbf913d3f972_39.role true ↔ e.sameCase = true ∧
    e.identity check_dbf913d3f972_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbf913d3f972_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbf913d3f972_39.office check_dbf913d3f972_39.remit = .yes :=
  seen_iff check_dbf913d3f972_39 e
example : tests check_dbf913d3f972_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十五条（节选）　起草单位应当将地方标准文本草案通过提出立项申请的行政主管部门向社会公开征求意见并进行相应修改，形成地方标准送审稿，并将送审稿、编制说明、征求意见采纳情况等材料一并报送标准化行政主管部门进行技术审查。
机构身份与应办事项记录
-/
def check_6faa9a96f8e2_15 : Rule :=
  ⟨"起草单位", "将地方标准文本草案通过提出立项申请的行政主管部门向社会公开征求意见并进行相应修改，形成地方标准送审稿，并将送审稿、编制说明、征求意见采纳情况等材料一并报送标准化行政主管部门进行技术审查", .duty⟩
theorem rule_6faa9a96f8e2_15 (e : Evidence) :
    review check_6faa9a96f8e2_15 e = finding check_6faa9a96f8e2_15.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_15.office check_6faa9a96f8e2_15.remit = .yes :=
  seen_iff check_6faa9a96f8e2_15 e
example : tests check_6faa9a96f8e2_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十九条（节选）　标准化行政主管部门可以根据有关行政主管部门的建议等，作出项目变更或者终止决定。
机构身份与可选事项记录
-/
def check_6faa9a96f8e2_19 : Rule :=
  ⟨"标准化行政主管部门", "根据有关行政主管部门的建议等，作出项目变更或者终止决定", .permission⟩
theorem rule_6faa9a96f8e2_19 (e : Evidence) :
    review check_6faa9a96f8e2_19 e = finding check_6faa9a96f8e2_19.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_19.office check_6faa9a96f8e2_19.remit = .yes :=
  seen_iff check_6faa9a96f8e2_19 e
example : tests check_6faa9a96f8e2_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十八条（节选）　县级以上人民政府标准化行政主管部门以及有关行政主管部门应当按照职责分工，组织标准的实施。
机构身份与应办事项记录
-/
def check_6faa9a96f8e2_28 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门以及有关行政主管部门", "按照职责分工，组织标准的实施", .duty⟩
theorem rule_6faa9a96f8e2_28 (e : Evidence) :
    review check_6faa9a96f8e2_28 e = finding check_6faa9a96f8e2_28.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_28.office check_6faa9a96f8e2_28.remit = .yes :=
  seen_iff check_6faa9a96f8e2_28 e
example : tests check_6faa9a96f8e2_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十七条（节选）　县级以上人民政府应当支持开展标准化试点示范活动，促进标准的实施，推广标准化经验，提高全社会的标准化意识。
机构身份与应办事项记录
-/
def check_6faa9a96f8e2_37 : Rule :=
  ⟨"县级以上人民政府", "支持开展标准化试点示范活动，促进标准的实施，推广标准化经验，提高全社会的标准化意识", .duty⟩
theorem rule_6faa9a96f8e2_37 (e : Evidence) :
    review check_6faa9a96f8e2_37 e = finding check_6faa9a96f8e2_37.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_37.office check_6faa9a96f8e2_37.remit = .yes :=
  seen_iff check_6faa9a96f8e2_37 e
example : tests check_6faa9a96f8e2_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十条（节选）　县级以上人民政府及其有关部门可以根据实际建立标准融资增信制度。
机构身份与可选事项记录
-/
def check_6faa9a96f8e2_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "根据实际建立标准融资增信制度", .permission⟩
theorem rule_6faa9a96f8e2_40 (e : Evidence) :
    review check_6faa9a96f8e2_40 e = finding check_6faa9a96f8e2_40.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_40.office check_6faa9a96f8e2_40.remit = .yes :=
  seen_iff check_6faa9a96f8e2_40 e
example : tests check_6faa9a96f8e2_40 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十四条（节选）　县级以上人民政府标准化行政主管部门以及有关行政主管部门应当向社会公开举报、投诉的渠道，并依法及时处理。
机构身份与应办事项记录
-/
def check_6faa9a96f8e2_44 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门以及有关行政主管部门", "向社会公开举报、投诉的渠道，并依法及时处理", .duty⟩
theorem rule_6faa9a96f8e2_44 (e : Evidence) :
    review check_6faa9a96f8e2_44 e = finding check_6faa9a96f8e2_44.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_44.office check_6faa9a96f8e2_44.remit = .yes :=
  seen_iff check_6faa9a96f8e2_44 e
example : tests check_6faa9a96f8e2_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十八条（节选）　县级以上人民政府应当支持标准化行政主管部门以及有关行政主管部门加强标准化法律法规、标准化知识、重要标准的宣传和培训工作，支持开展标准化公益宣传活动，传播标准化理念，提高标准化意识，推动全社会运用标准化方式组织生产、经营、管理和服务。
机构身份与应办事项记录
-/
def check_6faa9a96f8e2_48 : Rule :=
  ⟨"县级以上人民政府", "支持标准化行政主管部门以及有关行政主管部门加强标准化法律法规、标准化知识、重要标准的宣传和培训工作，支持开展标准化公益宣传活动，传播标准化理念，提高标准化意识，推动全社会运用标准化方式组织生产、经营、管理和服务", .duty⟩
theorem rule_6faa9a96f8e2_48 (e : Evidence) :
    review check_6faa9a96f8e2_48 e = finding check_6faa9a96f8e2_48.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_48.office check_6faa9a96f8e2_48.remit = .yes :=
  seen_iff check_6faa9a96f8e2_48 e
example : tests check_6faa9a96f8e2_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责棉花收购、加工、销售、承储等环节的质量监督管理。
机构身份与职责记录
-/
def check_f236b964ad48_5 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "棉花收购、加工、销售、承储等环节的质量监督管理", .responsible⟩
theorem rule_f236b964ad48_5 (e : Evidence) :
    review check_f236b964ad48_5 e = finding check_f236b964ad48_5.role true ↔ e.sameCase = true ∧
    e.identity check_f236b964ad48_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f236b964ad48_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f236b964ad48_5.office check_f236b964ad48_5.remit = .yes :=
  seen_iff check_f236b964ad48_5 e
example : tests check_f236b964ad48_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十三条（节选）　棉花生产经营者应当按照相关标准和技术规范执行棉花质量追溯制度，建立质量追溯台账，记录棉花种植者身份、地块、品种、收购加工数量和时间等信息，保存质量追溯载体，保证棉花种植、采收、收购、加工、销售、承储等环节信息可追溯。
机构身份与应办事项记录
-/
def check_f236b964ad48_13 : Rule :=
  ⟨"棉花生产经营者", "按照相关标准和技术规范执行棉花质量追溯制度，建立质量追溯台账，记录棉花种植者身份、地块、品种、收购加工数量和时间等信息，保存质量追溯载体，保证棉花种植、采收、收购、加工、销售、承储等环节信息可追溯", .duty⟩
theorem rule_f236b964ad48_13 (e : Evidence) :
    review check_f236b964ad48_13 e = finding check_f236b964ad48_13.role true ↔ e.sameCase = true ∧
    e.identity check_f236b964ad48_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f236b964ad48_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f236b964ad48_13.office check_f236b964ad48_13.remit = .yes :=
  seen_iff check_f236b964ad48_13 e
example : tests check_f236b964ad48_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十九条（节选）　县级以上人民政府市场监督管理、发展改革、农业农村部门应当加强协调配合，按照各自职责对棉花种植、采收、收购、加工、销售、承储等生产经营活动和质量追溯实施监督检查，推进智慧监管，按照规定实施动态管理、开展诚信经营评价。
机构身份与应办事项记录
-/
def check_f236b964ad48_19 : Rule :=
  ⟨"县级以上人民政府市场监督管理、发展改革、农业农村部门", "加强协调配合，按照各自职责对棉花种植、采收、收购、加工、销售、承储等生产经营活动和质量追溯实施监督检查，推进智慧监管，按照规定实施动态管理、开展诚信经营评价", .duty⟩
theorem rule_f236b964ad48_19 (e : Evidence) :
    review check_f236b964ad48_19 e = finding check_f236b964ad48_19.role true ↔ e.sameCase = true ∧
    e.identity check_f236b964ad48_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f236b964ad48_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f236b964ad48_19.office check_f236b964ad48_19.remit = .yes :=
  seen_iff check_f236b964ad48_19 e
example : tests check_f236b964ad48_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十五条（节选）　司法行政部门应当做好民族团结进步的法治宣传，将民族团结有关法律法规列入普法规划，完善国家机关工作人员学法用法制度，引导公民知法、守法。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_15 : Rule :=
  ⟨"司法行政部门", "做好民族团结进步的法治宣传，将民族团结有关法律法规列入普法规划，完善国家机关工作人员学法用法制度，引导公民知法、守法", .duty⟩
theorem rule_8a20a2d4bd7c_15 (e : Evidence) :
    review check_8a20a2d4bd7c_15 e = finding check_8a20a2d4bd7c_15.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_15.office check_8a20a2d4bd7c_15.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_15 e
example : tests check_8a20a2d4bd7c_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十七条（节选）　教育部门应当将民族团结教育纳入学校德育、思想政治教育的重要内容，贯穿于各级各类学校教育的各个环节，推动党的民族理论、民族政策、国家法律法规和民族知识进课堂、进教材。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_17 : Rule :=
  ⟨"教育部门", "将民族团结教育纳入学校德育、思想政治教育的重要内容，贯穿于各级各类学校教育的各个环节，推动党的民族理论、民族政策、国家法律法规和民族知识进课堂、进教材", .duty⟩
theorem rule_8a20a2d4bd7c_17 (e : Evidence) :
    review check_8a20a2d4bd7c_17 e = finding check_8a20a2d4bd7c_17.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_17.office check_8a20a2d4bd7c_17.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_17 e
example : tests check_8a20a2d4bd7c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十八条（节选）　文化、体育、新闻出版广电等部门应当以现代文化引领民族团结进步工作，坚持文化的问题用文化的方式去解决。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_18 : Rule :=
  ⟨"文化、体育、新闻出版广电等部门", "以现代文化引领民族团结进步工作，坚持文化的问题用文化的方式去解决", .duty⟩
theorem rule_8a20a2d4bd7c_18 (e : Evidence) :
    review check_8a20a2d4bd7c_18 e = finding check_8a20a2d4bd7c_18.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_18.office check_8a20a2d4bd7c_18.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_18 e
example : tests check_8a20a2d4bd7c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十九条（节选）　人力资源和社会保障、教育部门应当加强职业技能培训，逐步实现初高中未就业毕业生职业技术教育培训全覆盖。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_19 : Rule :=
  ⟨"人力资源和社会保障、教育部门", "加强职业技能培训，逐步实现初高中未就业毕业生职业技术教育培训全覆盖", .duty⟩
theorem rule_8a20a2d4bd7c_19 (e : Evidence) :
    review check_8a20a2d4bd7c_19 e = finding check_8a20a2d4bd7c_19.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_19.office check_8a20a2d4bd7c_19.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_19 e
example : tests check_8a20a2d4bd7c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十条（节选）　工商、城市管理等部门应当创新社会治理模式，引导进入城市的各族公民自觉遵守城市管理规定，形成有利于各族公民平等进入市场、融入城市的社会环境。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_20 : Rule :=
  ⟨"工商、城市管理等部门", "创新社会治理模式，引导进入城市的各族公民自觉遵守城市管理规定，形成有利于各族公民平等进入市场、融入城市的社会环境", .duty⟩
theorem rule_8a20a2d4bd7c_20 (e : Evidence) :
    review check_8a20a2d4bd7c_20 e = finding check_8a20a2d4bd7c_20.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_20.office check_8a20a2d4bd7c_20.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_20 e
example : tests check_8a20a2d4bd7c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十一条（节选）　华侨、华人和留学生服务管理部门及单位应当加强海外新疆籍华侨、华人和留学生的民族团结宣传教育工作，扩大交流交往，维护祖国统一。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_21 : Rule :=
  ⟨"华侨、华人和留学生服务管理部门及单位", "加强海外新疆籍华侨、华人和留学生的民族团结宣传教育工作，扩大交流交往，维护祖国统一", .duty⟩
theorem rule_8a20a2d4bd7c_21 (e : Evidence) :
    review check_8a20a2d4bd7c_21 e = finding check_8a20a2d4bd7c_21.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_21.office check_8a20a2d4bd7c_21.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_21 e
example : tests check_8a20a2d4bd7c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十三条（节选）　发展与改革、环境保护、国土资源等部门应当落实国家资源有偿使用和生态补偿制度，合理开发利用生态资源和自然资源，促进资源开发利用更多惠及当地各族群众。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_23 : Rule :=
  ⟨"发展与改革、环境保护、国土资源等部门", "落实国家资源有偿使用和生态补偿制度，合理开发利用生态资源和自然资源，促进资源开发利用更多惠及当地各族群众", .duty⟩
theorem rule_8a20a2d4bd7c_23 (e : Evidence) :
    review check_8a20a2d4bd7c_23 e = finding check_8a20a2d4bd7c_23.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_23.office check_8a20a2d4bd7c_23.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_23 e
example : tests check_8a20a2d4bd7c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十四条（节选）　国土资源、发展与改革、交通、水利等部门应当在资源勘探开发、交通、能源、水利项目建设方面，提高当地企业和劳动力的参与度。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_24 : Rule :=
  ⟨"国土资源、发展与改革、交通、水利等部门", "在资源勘探开发、交通、能源、水利项目建设方面，提高当地企业和劳动力的参与度", .duty⟩
theorem rule_8a20a2d4bd7c_24 (e : Evidence) :
    review check_8a20a2d4bd7c_24 e = finding check_8a20a2d4bd7c_24.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_24.office check_8a20a2d4bd7c_24.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_24 e
example : tests check_8a20a2d4bd7c_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十八条（节选）　农业、林业、畜牧等有关部门应当推动特色农牧业基地建设、科技支撑、加工转化、市场开拓等方面能力建设，构建现代农牧业体系，促进特色农牧业产业可持续发展，实现各族农牧民长期稳定增收，打牢民族团结进步事业的物质基础。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_28 : Rule :=
  ⟨"农业、林业、畜牧等有关部门", "推动特色农牧业基地建设、科技支撑、加工转化、市场开拓等方面能力建设，构建现代农牧业体系，促进特色农牧业产业可持续发展，实现各族农牧民长期稳定增收，打牢民族团结进步事业的物质基础", .duty⟩
theorem rule_8a20a2d4bd7c_28 (e : Evidence) :
    review check_8a20a2d4bd7c_28 e = finding check_8a20a2d4bd7c_28.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_28.office check_8a20a2d4bd7c_28.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_28 e
example : tests check_8a20a2d4bd7c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十九条（节选）　发展和改革、财政、旅游、民族事务、商务、税务、金融等部门应当落实国家和自治区扶持民族贸易、民族特需商品生产、民族手工业、旅游业的优惠政策，培育民族品牌，推动民族特色产业发展。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_29 : Rule :=
  ⟨"发展和改革、财政、旅游、民族事务、商务、税务、金融等部门", "落实国家和自治区扶持民族贸易、民族特需商品生产、民族手工业、旅游业的优惠政策，培育民族品牌，推动民族特色产业发展", .duty⟩
theorem rule_8a20a2d4bd7c_29 (e : Evidence) :
    review check_8a20a2d4bd7c_29 e = finding check_8a20a2d4bd7c_29.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_29.office check_8a20a2d4bd7c_29.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_29 e
example : tests check_8a20a2d4bd7c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十三条（节选）　各级群团组织应当发挥群众工作优势，创造性地开展民族团结进步工作，营造全社会共同推动民族团结进步的氛围。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_33 : Rule :=
  ⟨"各级群团组织", "发挥群众工作优势，创造性地开展民族团结进步工作，营造全社会共同推动民族团结进步的氛围", .duty⟩
theorem rule_8a20a2d4bd7c_33 (e : Evidence) :
    review check_8a20a2d4bd7c_33 e = finding check_8a20a2d4bd7c_33.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_33.office check_8a20a2d4bd7c_33.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_33 e
example : tests check_8a20a2d4bd7c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十四条（节选）　工商联、文联、社科联等各类社会团体应当发挥各自特点和优势，积极做好民族团结工作。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_34 : Rule :=
  ⟨"工商联、文联、社科联等各类社会团体", "发挥各自特点和优势，积极做好民族团结工作", .duty⟩
theorem rule_8a20a2d4bd7c_34 (e : Evidence) :
    review check_8a20a2d4bd7c_34 e = finding check_8a20a2d4bd7c_34.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_34.office check_8a20a2d4bd7c_34.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_34 e
example : tests check_8a20a2d4bd7c_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十六条（节选）　各级党校、行政学院、社会主义学院等各类培训机构应当将民族团结教育纳入教学计划，大力开展民族团结进步、党的民族宗教政策等教育活动，发挥民族团结进步教育主阵地作用。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_36 : Rule :=
  ⟨"各级党校、行政学院、社会主义学院等各类培训机构", "将民族团结教育纳入教学计划，大力开展民族团结进步、党的民族宗教政策等教育活动，发挥民族团结进步教育主阵地作用", .duty⟩
theorem rule_8a20a2d4bd7c_36 (e : Evidence) :
    review check_8a20a2d4bd7c_36 e = finding check_8a20a2d4bd7c_36.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_36.office check_8a20a2d4bd7c_36.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_36 e
example : tests check_8a20a2d4bd7c_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十八条（节选）　各类企业应当发挥吸纳各族公民就业的主渠道作用，履行加强民族团结、维护社会稳定的政治责任和社会责任。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_38 : Rule :=
  ⟨"各类企业", "发挥吸纳各族公民就业的主渠道作用，履行加强民族团结、维护社会稳定的政治责任和社会责任", .duty⟩
theorem rule_8a20a2d4bd7c_38 (e : Evidence) :
    review check_8a20a2d4bd7c_38 e = finding check_8a20a2d4bd7c_38.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_38.office check_8a20a2d4bd7c_38.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_38 e
example : tests check_8a20a2d4bd7c_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十七条（节选）　县级以上人民政府应当保障民族团结进步工作所需经费。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_47 : Rule :=
  ⟨"县级以上人民政府", "保障民族团结进步工作所需经费", .duty⟩
theorem rule_8a20a2d4bd7c_47 (e : Evidence) :
    review check_8a20a2d4bd7c_47 e = finding check_8a20a2d4bd7c_47.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_47.office check_8a20a2d4bd7c_47.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_47 e
example : tests check_8a20a2d4bd7c_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十九条（节选）　各级人民政府应当把加强民族团结作为战略性、基础性、长远性工作来做，充分运用民族团结进步成果，教育群众、宣传群众，凝聚人心。
机构身份与应办事项记录
-/
def check_8a20a2d4bd7c_49 : Rule :=
  ⟨"各级人民政府", "把加强民族团结作为战略性、基础性、长远性工作来做，充分运用民族团结进步成果，教育群众、宣传群众，凝聚人心", .duty⟩
theorem rule_8a20a2d4bd7c_49 (e : Evidence) :
    review check_8a20a2d4bd7c_49 e = finding check_8a20a2d4bd7c_49.role true ↔ e.sameCase = true ∧
    e.identity check_8a20a2d4bd7c_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a20a2d4bd7c_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a20a2d4bd7c_49.office check_8a20a2d4bd7c_49.remit = .yes :=
  seen_iff check_8a20a2d4bd7c_49 e
example : tests check_8a20a2d4bd7c_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第五条（节选）　县级以上人民政府应当加强对气候资源保护和开发利用工作的领导和协调，将其纳入国民经济和社会发展规划以及相关国土空间规划、可再生能源开发利用规划，制定气候资源保护和开发利用的政策措施，所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_23e9330b4222_5 : Rule :=
  ⟨"县级以上人民政府", "加强对气候资源保护和开发利用工作的领导和协调，将其纳入国民经济和社会发展规划以及相关国土空间规划、可再生能源开发利用规划，制定气候资源保护和开发利用的政策措施，所需经费列入本级财政预算", .duty⟩
theorem rule_23e9330b4222_5 (e : Evidence) :
    review check_23e9330b4222_5 e = finding check_23e9330b4222_5.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_5.office check_23e9330b4222_5.remit = .yes :=
  seen_iff check_23e9330b4222_5 e
example : tests check_23e9330b4222_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第七条（节选）　县级以上人民政府应当加强气候资源保护和开发利用、气候变化的科学技术研究，加大投入，采取有效措施，积极应对气候变化。
机构身份与应办事项记录
-/
def check_23e9330b4222_7 : Rule :=
  ⟨"县级以上人民政府", "加强气候资源保护和开发利用、气候变化的科学技术研究，加大投入，采取有效措施，积极应对气候变化", .duty⟩
theorem rule_23e9330b4222_7 (e : Evidence) :
    review check_23e9330b4222_7 e = finding check_23e9330b4222_7.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_7.office check_23e9330b4222_7.remit = .yes :=
  seen_iff check_23e9330b4222_7 e
example : tests check_23e9330b4222_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第八条（节选）　县级以上人民政府以及有关部门、气象主管机构应当组织开展气候资源保护和开发利用法律法规、政策及相关知识的宣传教育，增强社会公众对气候资源保护和利用的意识。
机构身份与应办事项记录
-/
def check_23e9330b4222_8 : Rule :=
  ⟨"县级以上人民政府以及有关部门、气象主管机构", "组织开展气候资源保护和开发利用法律法规、政策及相关知识的宣传教育，增强社会公众对气候资源保护和利用的意识", .duty⟩
theorem rule_23e9330b4222_8 (e : Evidence) :
    review check_23e9330b4222_8 e = finding check_23e9330b4222_8.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_8.office check_23e9330b4222_8.remit = .yes :=
  seen_iff check_23e9330b4222_8 e
example : tests check_23e9330b4222_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十五条（节选）　县级以上气象主管机构应当定期对本行政区域气候资源状况、分布、变化及可利用程度开展综合调查，对气候承载力、气候资源的有效性等作出评估，为保护和利用气候资源提供科学依据。
机构身份与应办事项记录
-/
def check_23e9330b4222_15 : Rule :=
  ⟨"县级以上气象主管机构", "定期对本行政区域气候资源状况、分布、变化及可利用程度开展综合调查，对气候承载力、气候资源的有效性等作出评估，为保护和利用气候资源提供科学依据", .duty⟩
theorem rule_23e9330b4222_15 (e : Evidence) :
    review check_23e9330b4222_15 e = finding check_23e9330b4222_15.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_15.office check_23e9330b4222_15.remit = .yes :=
  seen_iff check_23e9330b4222_15 e
example : tests check_23e9330b4222_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十七条（节选）　县级以上气象主管机构应当向本级人民政府提出推广应用气候资源区划成果及保护和开发利用气候资源的建议。
机构身份与应办事项记录
-/
def check_23e9330b4222_17 : Rule :=
  ⟨"县级以上气象主管机构", "向本级人民政府提出推广应用气候资源区划成果及保护和开发利用气候资源的建议", .duty⟩
theorem rule_23e9330b4222_17 (e : Evidence) :
    review check_23e9330b4222_17 e = finding check_23e9330b4222_17.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_17.office check_23e9330b4222_17.remit = .yes :=
  seen_iff check_23e9330b4222_17 e
example : tests check_23e9330b4222_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十八条（节选）　县级以上人民政府应当根据全区气候资源综合区划，组织编制和实施本行政区域气候资源保护和开发利用规划。
机构身份与应办事项记录
-/
def check_23e9330b4222_18 : Rule :=
  ⟨"县级以上人民政府", "根据全区气候资源综合区划，组织编制和实施本行政区域气候资源保护和开发利用规划", .duty⟩
theorem rule_23e9330b4222_18 (e : Evidence) :
    review check_23e9330b4222_18 e = finding check_23e9330b4222_18.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_18.office check_23e9330b4222_18.remit = .yes :=
  seen_iff check_23e9330b4222_18 e
example : tests check_23e9330b4222_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十一条（节选）　县级以上人民政府应当采取封山禁（限）牧、退耕还林（草、湿）、水土保持、河湖整治、防风治沙、节能减排、植树造林、云水利用等措施，加强山水林田湖草系统及冰川的保护和自然修复，改善气候条件，优化生态环境，保护气候资源。
机构身份与应办事项记录
-/
def check_23e9330b4222_21 : Rule :=
  ⟨"县级以上人民政府", "采取封山禁（限）牧、退耕还林（草、湿）、水土保持、河湖整治、防风治沙、节能减排、植树造林、云水利用等措施，加强山水林田湖草系统及冰川的保护和自然修复，改善气候条件，优化生态环境，保护气候资源", .duty⟩
theorem rule_23e9330b4222_21 (e : Evidence) :
    review check_23e9330b4222_21 e = finding check_23e9330b4222_21.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_21.office check_23e9330b4222_21.remit = .yes :=
  seen_iff check_23e9330b4222_21 e
example : tests check_23e9330b4222_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十八条（节选）　县级以上人民政府应当根据气候资源区划、气候资源保护和开发利用规划，因地制宜选择气候资源开发利用项目，促进气候资源科学、合理利用。
机构身份与应办事项记录
-/
def check_23e9330b4222_28 : Rule :=
  ⟨"县级以上人民政府", "根据气候资源区划、气候资源保护和开发利用规划，因地制宜选择气候资源开发利用项目，促进气候资源科学、合理利用", .duty⟩
theorem rule_23e9330b4222_28 (e : Evidence) :
    review check_23e9330b4222_28 e = finding check_23e9330b4222_28.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_28.office check_23e9330b4222_28.remit = .yes :=
  seen_iff check_23e9330b4222_28 e
example : tests check_23e9330b4222_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十九条（节选）　县级以上人民政府以及有关部门应当科学布局大中型太阳能利用项目，鼓励引导单位和个人安装使用太阳能热水系统、供热采暖和制冷系统、光伏发电系统等太阳能利用系统，提高太阳能利用率。
机构身份与应办事项记录
-/
def check_23e9330b4222_29 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "科学布局大中型太阳能利用项目，鼓励引导单位和个人安装使用太阳能热水系统、供热采暖和制冷系统、光伏发电系统等太阳能利用系统，提高太阳能利用率", .duty⟩
theorem rule_23e9330b4222_29 (e : Evidence) :
    review check_23e9330b4222_29 e = finding check_23e9330b4222_29.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_29.office check_23e9330b4222_29.remit = .yes :=
  seen_iff check_23e9330b4222_29 e
example : tests check_23e9330b4222_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十条（节选）　县级以上人民政府以及有关部门应当统筹考虑当地风能可利用程度，科学规划和合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励引导风电企业利用风电功率预报，提高风电利用效率。
机构身份与应办事项记录
-/
def check_23e9330b4222_30 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "统筹考虑当地风能可利用程度，科学规划和合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励引导风电企业利用风电功率预报，提高风电利用效率", .duty⟩
theorem rule_23e9330b4222_30 (e : Evidence) :
    review check_23e9330b4222_30 e = finding check_23e9330b4222_30.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_30.office check_23e9330b4222_30.remit = .yes :=
  seen_iff check_23e9330b4222_30 e
example : tests check_23e9330b4222_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十一条（节选）　县级以上人民政府应当加强人工影响天气作业基础设施、技术装备和业务能力建设，组织气象主管机构和生态环境、农业农村、林业和草原、水利等有关部门开展人工影响天气作业，统筹协调周边地区降水的需求量，合理开发利用云水资源，提高评估、利用和调控能力。
机构身份与应办事项记录
-/
def check_23e9330b4222_31 : Rule :=
  ⟨"县级以上人民政府", "加强人工影响天气作业基础设施、技术装备和业务能力建设，组织气象主管机构和生态环境、农业农村、林业和草原、水利等有关部门开展人工影响天气作业，统筹协调周边地区降水的需求量，合理开发利用云水资源，提高评估、利用和调控能力", .duty⟩
theorem rule_23e9330b4222_31 (e : Evidence) :
    review check_23e9330b4222_31 e = finding check_23e9330b4222_31.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_31.office check_23e9330b4222_31.remit = .yes :=
  seen_iff check_23e9330b4222_31 e
example : tests check_23e9330b4222_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十二条（节选）　县级以上人民政府应当根据农业、林业等专业气候资源区划，调整农业产业结构，引导农民和农业经营主体发展设施农业、特色林果业、观光农业，提高农业生产效率和效益，促进乡村振兴。
机构身份与应办事项记录
-/
def check_23e9330b4222_32 : Rule :=
  ⟨"县级以上人民政府", "根据农业、林业等专业气候资源区划，调整农业产业结构，引导农民和农业经营主体发展设施农业、特色林果业、观光农业，提高农业生产效率和效益，促进乡村振兴", .duty⟩
theorem rule_23e9330b4222_32 (e : Evidence) :
    review check_23e9330b4222_32 e = finding check_23e9330b4222_32.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_32.office check_23e9330b4222_32.remit = .yes :=
  seen_iff check_23e9330b4222_32 e
example : tests check_23e9330b4222_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十四条（节选）　县级以上人民政府应当结合当地特有的物候景观和气候条件，提升雪都、彩虹之都、天然氧吧等国家气候标志品牌知名度，设立康养、避暑、休闲、观光等地域气候性标志，促进旅游产业发展。
机构身份与应办事项记录
-/
def check_23e9330b4222_34 : Rule :=
  ⟨"县级以上人民政府", "结合当地特有的物候景观和气候条件，提升雪都、彩虹之都、天然氧吧等国家气候标志品牌知名度，设立康养、避暑、休闲、观光等地域气候性标志，促进旅游产业发展", .duty⟩
theorem rule_23e9330b4222_34 (e : Evidence) :
    review check_23e9330b4222_34 e = finding check_23e9330b4222_34.role true ↔ e.sameCase = true ∧
    e.identity check_23e9330b4222_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23e9330b4222_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23e9330b4222_34.office check_23e9330b4222_34.remit = .yes :=
  seen_iff check_23e9330b4222_34 e
example : tests check_23e9330b4222_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十九条（节选）　县级以上人民政府应当加强对人工影响天气工作的科学研究和资金投入，充分利用人工影响天气技术，组织开展增雨（雪）、防雹、消雨（雾）等工作。
机构身份与应办事项记录
-/
def check_be94c747ad50_19 : Rule :=
  ⟨"县级以上人民政府", "加强对人工影响天气工作的科学研究和资金投入，充分利用人工影响天气技术，组织开展增雨（雪）、防雹、消雨（雾）等工作", .duty⟩
theorem rule_be94c747ad50_19 (e : Evidence) :
    review check_be94c747ad50_19 e = finding check_be94c747ad50_19.role true ↔ e.sameCase = true ∧
    e.identity check_be94c747ad50_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be94c747ad50_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be94c747ad50_19.office check_be94c747ad50_19.remit = .yes :=
  seen_iff check_be94c747ad50_19 e
example : tests check_be94c747ad50_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十六条（节选）　用人单位应当根据生产经营特点和防灾减灾需要，采取临时停产、停工、停业、停运或者调整工作时间等措施。
机构身份与应办事项记录
-/
def check_be94c747ad50_36 : Rule :=
  ⟨"用人单位", "根据生产经营特点和防灾减灾需要，采取临时停产、停工、停业、停运或者调整工作时间等措施", .duty⟩
theorem rule_be94c747ad50_36 (e : Evidence) :
    review check_be94c747ad50_36 e = finding check_be94c747ad50_36.role true ↔ e.sameCase = true ∧
    e.identity check_be94c747ad50_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be94c747ad50_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be94c747ad50_36.office check_be94c747ad50_36.remit = .yes :=
  seen_iff check_be94c747ad50_36 e
example : tests check_be94c747ad50_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第六条（节选）　各级人民政府应当对加强河道管理工作的领导，支持、督促有关部门认真履行河道管理职责，实现河道管理良性发展，为自治区的经济建设服务。
机构身份与应办事项记录
-/
def check_4345d7e6c99b_6 : Rule :=
  ⟨"各级人民政府", "对加强河道管理工作的领导，支持、督促有关部门认真履行河道管理职责，实现河道管理良性发展，为自治区的经济建设服务", .duty⟩
theorem rule_4345d7e6c99b_6 (e : Evidence) :
    review check_4345d7e6c99b_6 e = finding check_4345d7e6c99b_6.role true ↔ e.sameCase = true ∧
    e.identity check_4345d7e6c99b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4345d7e6c99b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4345d7e6c99b_6.office check_4345d7e6c99b_6.remit = .yes :=
  seen_iff check_4345d7e6c99b_6 e
example : tests check_4345d7e6c99b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十四条（节选）　河道主管机关应当协同环境保护行政主管机关对河道水质进行监督、管理。
机构身份与应办事项记录
-/
def check_4345d7e6c99b_24 : Rule :=
  ⟨"河道主管机关", "协同环境保护行政主管机关对河道水质进行监督、管理", .duty⟩
theorem rule_4345d7e6c99b_24 (e : Evidence) :
    review check_4345d7e6c99b_24 e = finding check_4345d7e6c99b_24.role true ↔ e.sameCase = true ∧
    e.identity check_4345d7e6c99b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4345d7e6c99b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4345d7e6c99b_24.office check_4345d7e6c99b_24.remit = .yes :=
  seen_iff check_4345d7e6c99b_24 e
example : tests check_4345d7e6c99b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第八条（节选）　县级以上人民政府应当将法治宣传教育纳入国民经济和社会发展规划以及政府公共服务体系，组织制定、实施法治宣传教育规划，并将法治宣传教育工作经费列入本级财政预算，建立经费保障动态调整机制，实行专款专用。
机构身份与应办事项记录
-/
def check_ac328a986f09_8 : Rule :=
  ⟨"县级以上人民政府", "将法治宣传教育纳入国民经济和社会发展规划以及政府公共服务体系，组织制定、实施法治宣传教育规划，并将法治宣传教育工作经费列入本级财政预算，建立经费保障动态调整机制，实行专款专用", .duty⟩
theorem rule_ac328a986f09_8 (e : Evidence) :
    review check_ac328a986f09_8 e = finding check_ac328a986f09_8.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_8.office check_ac328a986f09_8.remit = .yes :=
  seen_iff check_ac328a986f09_8 e
example : tests check_ac328a986f09_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处应当根据法治宣传教育规划，开展法治宣传教育活动，加强法治文化阵地建设，指导、支持和帮助村民委员会、居民委员会（社区）制定村（居）民自治章程、村规民约、居民公约。
机构身份与应办事项记录
-/
def check_ac328a986f09_10 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "根据法治宣传教育规划，开展法治宣传教育活动，加强法治文化阵地建设，指导、支持和帮助村民委员会、居民委员会（社区）制定村（居）民自治章程、村规民约、居民公约", .duty⟩
theorem rule_ac328a986f09_10 (e : Evidence) :
    review check_ac328a986f09_10 e = finding check_ac328a986f09_10.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_10.office check_ac328a986f09_10.remit = .yes :=
  seen_iff check_ac328a986f09_10 e
example : tests check_ac328a986f09_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十一条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当在每年国家宪法日、宪法宣传周和自治区宪法法律宣传月，集中开展多种形式的宪法法律宣传教育活动。
机构身份与应办事项记录
-/
def check_ac328a986f09_11 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "在每年国家宪法日、宪法宣传周和自治区宪法法律宣传月，集中开展多种形式的宪法法律宣传教育活动", .duty⟩
theorem rule_ac328a986f09_11 (e : Evidence) :
    review check_ac328a986f09_11 e = finding check_ac328a986f09_11.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_11.office check_ac328a986f09_11.remit = .yes :=
  seen_iff check_ac328a986f09_11 e
example : tests check_ac328a986f09_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十二条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当按照谁执法谁普法、谁管理谁普法、谁服务谁普法、谁用工谁普法的原则，履行普法责任。
机构身份与应办事项记录
-/
def check_ac328a986f09_12 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "按照谁执法谁普法、谁管理谁普法、谁服务谁普法、谁用工谁普法的原则，履行普法责任", .duty⟩
theorem rule_ac328a986f09_12 (e : Evidence) :
    review check_ac328a986f09_12 e = finding check_ac328a986f09_12.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_12.office check_ac328a986f09_12.remit = .yes :=
  seen_iff check_ac328a986f09_12 e
example : tests check_ac328a986f09_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十六条（节选）　教育部门应当将法治教育列入学校教学计划和课程内容，并加强指导、监督。
机构身份与应办事项记录
-/
def check_ac328a986f09_16 : Rule :=
  ⟨"教育部门", "将法治教育列入学校教学计划和课程内容，并加强指导、监督", .duty⟩
theorem rule_ac328a986f09_16 (e : Evidence) :
    review check_ac328a986f09_16 e = finding check_ac328a986f09_16.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_16.office check_ac328a986f09_16.remit = .yes :=
  seen_iff check_ac328a986f09_16 e
example : tests check_ac328a986f09_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十七条（节选）　各级各类学校应当组织开展多种形式的法治宣传教育，增强学生法治观念和参与法治实践的能力。
机构身份与应办事项记录
-/
def check_ac328a986f09_17 : Rule :=
  ⟨"各级各类学校", "组织开展多种形式的法治宣传教育，增强学生法治观念和参与法治实践的能力", .duty⟩
theorem rule_ac328a986f09_17 (e : Evidence) :
    review check_ac328a986f09_17 e = finding check_ac328a986f09_17.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_17.office check_ac328a986f09_17.remit = .yes :=
  seen_iff check_ac328a986f09_17 e
example : tests check_ac328a986f09_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十条（节选）　宗教事务部门应当坚持我国宗教中国化方向，依法管理宗教事务，对宗教教职人员和信教公民开展宪法法律知识培训，引导其践行社会主义核心价值观，自觉维护国家统一、民族团结、宗教和谐、社会稳定。
机构身份与应办事项记录
-/
def check_ac328a986f09_20 : Rule :=
  ⟨"宗教事务部门", "坚持我国宗教中国化方向，依法管理宗教事务，对宗教教职人员和信教公民开展宪法法律知识培训，引导其践行社会主义核心价值观，自觉维护国家统一、民族团结、宗教和谐、社会稳定", .duty⟩
theorem rule_ac328a986f09_20 (e : Evidence) :
    review check_ac328a986f09_20 e = finding check_ac328a986f09_20.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_20.office check_ac328a986f09_20.remit = .yes :=
  seen_iff check_ac328a986f09_20 e
example : tests check_ac328a986f09_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十四条（节选）　发展和改革、工业和信息化、市场监督管理、文化和旅游、生态环境、自然资源、国有资产监督管理、金融监管、税务等部门应当按照各自职责，对生产经营者或者服务对象进行法治宣传教育与培训，引导其依法经营、规范管理、诚实守信。
机构身份与应办事项记录
-/
def check_ac328a986f09_24 : Rule :=
  ⟨"发展和改革、工业和信息化、市场监督管理、文化和旅游、生态环境、自然资源、国有资产监督管理、金融监管、税务等部门", "按照各自职责，对生产经营者或者服务对象进行法治宣传教育与培训，引导其依法经营、规范管理、诚实守信", .duty⟩
theorem rule_ac328a986f09_24 (e : Evidence) :
    review check_ac328a986f09_24 e = finding check_ac328a986f09_24.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_24.office check_ac328a986f09_24.remit = .yes :=
  seen_iff check_ac328a986f09_24 e
example : tests check_ac328a986f09_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体、消费者协会、行业协会应当结合工作职能和特点开展法治宣传教育，支持和引导职工、青少年、妇女、残疾人、消费者、协会会员依法维护自身合法权益，履行法定义务。
机构身份与应办事项记录
-/
def check_ac328a986f09_25 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体、消费者协会、行业协会", "结合工作职能和特点开展法治宣传教育，支持和引导职工、青少年、妇女、残疾人、消费者、协会会员依法维护自身合法权益，履行法定义务", .duty⟩
theorem rule_ac328a986f09_25 (e : Evidence) :
    review check_ac328a986f09_25 e = finding check_ac328a986f09_25.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_25.office check_ac328a986f09_25.remit = .yes :=
  seen_iff check_ac328a986f09_25 e
example : tests check_ac328a986f09_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当加强对社会力量法治宣传教育的管理服务、组织引导以及政策、资金、项目扶持，完善政府购买、社会投入、公益赞助等相结合的社会法治宣传教育运行模式，推动法治宣传教育工作社会化、项目化。
机构身份与应办事项记录
-/
def check_ac328a986f09_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强对社会力量法治宣传教育的管理服务、组织引导以及政策、资金、项目扶持，完善政府购买、社会投入、公益赞助等相结合的社会法治宣传教育运行模式，推动法治宣传教育工作社会化、项目化", .duty⟩
theorem rule_ac328a986f09_27 (e : Evidence) :
    review check_ac328a986f09_27 e = finding check_ac328a986f09_27.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_27.office check_ac328a986f09_27.remit = .yes :=
  seen_iff check_ac328a986f09_27 e
example : tests check_ac328a986f09_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十八条（节选）　县级以上人民政府应当将法治文化纳入现代公共文化服务体系，加强法治文化公园、广场、长廊等法治文化阵地建设，组织开展群众性法治文化活动，保障法治文化与地方文化、行业文化、民族文化融合发展。
机构身份与应办事项记录
-/
def check_ac328a986f09_28 : Rule :=
  ⟨"县级以上人民政府", "将法治文化纳入现代公共文化服务体系，加强法治文化公园、广场、长廊等法治文化阵地建设，组织开展群众性法治文化活动，保障法治文化与地方文化、行业文化、民族文化融合发展", .duty⟩
theorem rule_ac328a986f09_28 (e : Evidence) :
    review check_ac328a986f09_28 e = finding check_ac328a986f09_28.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_28.office check_ac328a986f09_28.remit = .yes :=
  seen_iff check_ac328a986f09_28 e
example : tests check_ac328a986f09_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十九条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当加强法治宣传教育资料和文艺作品的编印、译制工作，满足各族群众学法用法需要。
机构身份与应办事项记录
-/
def check_ac328a986f09_29 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "加强法治宣传教育资料和文艺作品的编印、译制工作，满足各族群众学法用法需要", .duty⟩
theorem rule_ac328a986f09_29 (e : Evidence) :
    review check_ac328a986f09_29 e = finding check_ac328a986f09_29.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_29.office check_ac328a986f09_29.remit = .yes :=
  seen_iff check_ac328a986f09_29 e
example : tests check_ac328a986f09_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十四条（节选）　县级以上人民政府应当将法治宣传教育工作纳入精神文明建设、平安建设、民族团结进步创建以及绩效考核内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的组织、个人，按照有关规定给予表彰和奖励。
机构身份与应办事项记录
-/
def check_ac328a986f09_34 : Rule :=
  ⟨"县级以上人民政府", "将法治宣传教育工作纳入精神文明建设、平安建设、民族团结进步创建以及绩效考核内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的组织、个人，按照有关规定给予表彰和奖励", .duty⟩
theorem rule_ac328a986f09_34 (e : Evidence) :
    review check_ac328a986f09_34 e = finding check_ac328a986f09_34.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_34.office check_ac328a986f09_34.remit = .yes :=
  seen_iff check_ac328a986f09_34 e
example : tests check_ac328a986f09_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十五条（节选）　县级以上人民代表大会及其常务委员会应当通过听取和审议工作报告、执法检查、组织代表视察、专题调研等方式，加强对法治宣传教育工作的监督检查。
机构身份与应办事项记录
-/
def check_ac328a986f09_35 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "通过听取和审议工作报告、执法检查、组织代表视察、专题调研等方式，加强对法治宣传教育工作的监督检查", .duty⟩
theorem rule_ac328a986f09_35 (e : Evidence) :
    review check_ac328a986f09_35 e = finding check_ac328a986f09_35.role true ↔ e.sameCase = true ∧
    e.identity check_ac328a986f09_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac328a986f09_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac328a986f09_35.office check_ac328a986f09_35.remit = .yes :=
  seen_iff check_ac328a986f09_35 e
example : tests check_ac328a986f09_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内流动人口的服务管理工作，将流动人口服务管理工作纳入国民经济和社会发展规划，推进基本公共服务均等化，所需经费纳入本级人民政府财政预算。
机构身份与职责记录
-/
def check_d4995dd07292_6 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内流动人口的服务管理工作，将流动人口服务管理工作纳入国民经济和社会发展规划，推进基本公共服务均等化，所需经费纳入本级人民政府财政预算", .responsible⟩
theorem rule_d4995dd07292_6 (e : Evidence) :
    review check_d4995dd07292_6 e = finding check_d4995dd07292_6.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_6.office check_d4995dd07292_6.remit = .yes :=
  seen_iff check_d4995dd07292_6 e
example : tests check_d4995dd07292_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十条（节选）　各级人民政府应当加强流动人口服务管理工作宣传，在全社会营造理解、尊重、关心流动人口的良好氛围，帮助流动人口适应居住地生活，促进人民群众安居乐业。
机构身份与应办事项记录
-/
def check_d4995dd07292_10 : Rule :=
  ⟨"各级人民政府", "加强流动人口服务管理工作宣传，在全社会营造理解、尊重、关心流动人口的良好氛围，帮助流动人口适应居住地生活，促进人民群众安居乐业", .duty⟩
theorem rule_d4995dd07292_10 (e : Evidence) :
    review check_d4995dd07292_10 e = finding check_d4995dd07292_10.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_10.office check_d4995dd07292_10.remit = .yes :=
  seen_iff check_d4995dd07292_10 e
example : tests check_d4995dd07292_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十六条（节选）　各级人民政府及其有关部门应当积极创造条件，在国家、自治区规定的基本公共服务和便利基础上，扩大为居住证持有人提供公共服务和便利的范围，提高服务标准，定期向社会公布居住证持有人享有的公共服务和便利的范围。
机构身份与应办事项记录
-/
def check_d4995dd07292_26 : Rule :=
  ⟨"各级人民政府及其有关部门", "积极创造条件，在国家、自治区规定的基本公共服务和便利基础上，扩大为居住证持有人提供公共服务和便利的范围，提高服务标准，定期向社会公布居住证持有人享有的公共服务和便利的范围", .duty⟩
theorem rule_d4995dd07292_26 (e : Evidence) :
    review check_d4995dd07292_26 e = finding check_d4995dd07292_26.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_26.office check_d4995dd07292_26.remit = .yes :=
  seen_iff check_d4995dd07292_26 e
example : tests check_d4995dd07292_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十一条（节选）　教育部门应当落实以居住证为主要依据的随迁子女入学政策，保障符合条件的随迁子女依法在居住地接受义务教育。
机构身份与应办事项记录
-/
def check_d4995dd07292_31 : Rule :=
  ⟨"教育部门", "落实以居住证为主要依据的随迁子女入学政策，保障符合条件的随迁子女依法在居住地接受义务教育", .duty⟩
theorem rule_d4995dd07292_31 (e : Evidence) :
    review check_d4995dd07292_31 e = finding check_d4995dd07292_31.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_31.office check_d4995dd07292_31.remit = .yes :=
  seen_iff check_d4995dd07292_31 e
example : tests check_d4995dd07292_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十二条（节选）　司法行政部门应当按照规定组织、指导、协调和检查对流动人口的法治宣传教育工作，组织开展对流动人口的法律咨询和人民调解工作，引导流动人口依法维护合法权益。
机构身份与应办事项记录
-/
def check_d4995dd07292_32 : Rule :=
  ⟨"司法行政部门", "按照规定组织、指导、协调和检查对流动人口的法治宣传教育工作，组织开展对流动人口的法律咨询和人民调解工作，引导流动人口依法维护合法权益", .duty⟩
theorem rule_d4995dd07292_32 (e : Evidence) :
    review check_d4995dd07292_32 e = finding check_d4995dd07292_32.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_32.office check_d4995dd07292_32.remit = .yes :=
  seen_iff check_d4995dd07292_32 e
example : tests check_d4995dd07292_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十三条（节选）　民政部门应当将流动人口困难群体临时救助纳入城乡社会救助体系，依法做好生活无着的流浪乞讨人员救助服务管理和流浪未成年人的救助保护等相关社会救助管理工作。
机构身份与应办事项记录
-/
def check_d4995dd07292_33 : Rule :=
  ⟨"民政部门", "将流动人口困难群体临时救助纳入城乡社会救助体系，依法做好生活无着的流浪乞讨人员救助服务管理和流浪未成年人的救助保护等相关社会救助管理工作", .duty⟩
theorem rule_d4995dd07292_33 (e : Evidence) :
    review check_d4995dd07292_33 e = finding check_d4995dd07292_33.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_33.office check_d4995dd07292_33.remit = .yes :=
  seen_iff check_d4995dd07292_33 e
example : tests check_d4995dd07292_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十四条（节选）　文化和旅游部门应当为流动人口提供公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求。
机构身份与应办事项记录
-/
def check_d4995dd07292_34 : Rule :=
  ⟨"文化和旅游部门", "为流动人口提供公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求", .duty⟩
theorem rule_d4995dd07292_34 (e : Evidence) :
    review check_d4995dd07292_34 e = finding check_d4995dd07292_34.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_34.office check_d4995dd07292_34.remit = .yes :=
  seen_iff check_d4995dd07292_34 e
example : tests check_d4995dd07292_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格认定工作的指导、协调和监督管理。
机构身份与职责记录
-/
def check_597bb242d9a8_5 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "本行政区域内涉案财物价格认定工作的指导、协调和监督管理", .responsible⟩
theorem rule_597bb242d9a8_5 (e : Evidence) :
    review check_597bb242d9a8_5 e = finding check_597bb242d9a8_5.role true ↔ e.sameCase = true ∧
    e.identity check_597bb242d9a8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_597bb242d9a8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_597bb242d9a8_5.office check_597bb242d9a8_5.remit = .yes :=
  seen_iff check_597bb242d9a8_5 e
example : tests check_597bb242d9a8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十六条（节选）　价格认定机构应当根据涉案财物特点、认定目的、价格内涵和价格认定基准日状况，采用科学方法，通过市场调查、结合涉案财物的实际因素进行分析测算，形成客观结论。
机构身份与应办事项记录
-/
def check_597bb242d9a8_16 : Rule :=
  ⟨"价格认定机构", "根据涉案财物特点、认定目的、价格内涵和价格认定基准日状况，采用科学方法，通过市场调查、结合涉案财物的实际因素进行分析测算，形成客观结论", .duty⟩
theorem rule_597bb242d9a8_16 (e : Evidence) :
    review check_597bb242d9a8_16 e = finding check_597bb242d9a8_16.role true ↔ e.sameCase = true ∧
    e.identity check_597bb242d9a8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_597bb242d9a8_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_597bb242d9a8_16.office check_597bb242d9a8_16.remit = .yes :=
  seen_iff check_597bb242d9a8_16 e
example : tests check_597bb242d9a8_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十四条（节选）　价格认定机构应当建立健全档案管理制度，对价格认定协助书、调查资料、测算记录、价格认定结论书等材料及时归档，确保档案完整、准确、可追溯。
机构身份与应办事项记录
-/
def check_597bb242d9a8_24 : Rule :=
  ⟨"价格认定机构", "建立健全档案管理制度，对价格认定协助书、调查资料、测算记录、价格认定结论书等材料及时归档，确保档案完整、准确、可追溯", .duty⟩
theorem rule_597bb242d9a8_24 (e : Evidence) :
    review check_597bb242d9a8_24 e = finding check_597bb242d9a8_24.role true ↔ e.sameCase = true ∧
    e.identity check_597bb242d9a8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_597bb242d9a8_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_597bb242d9a8_24.office check_597bb242d9a8_24.remit = .yes :=
  seen_iff check_597bb242d9a8_24 e
example : tests check_597bb242d9a8_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第五条（节选）　各级人民政府应当鼓励和支持研制、开发具有民族地方特色的清真食品，并根据国家有关规定在投资、税收、信贷等方面给予优惠。
机构身份与应办事项记录
-/
def check_570a15be391c_5 : Rule :=
  ⟨"各级人民政府", "鼓励和支持研制、开发具有民族地方特色的清真食品，并根据国家有关规定在投资、税收、信贷等方面给予优惠", .duty⟩
theorem rule_570a15be391c_5 (e : Evidence) :
    review check_570a15be391c_5 e = finding check_570a15be391c_5.role true ↔ e.sameCase = true ∧
    e.identity check_570a15be391c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_570a15be391c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_570a15be391c_5.office check_570a15be391c_5.remit = .yes :=
  seen_iff check_570a15be391c_5 e
example : tests check_570a15be391c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十八条（节选）　县级以上人民政府民族事务主管部门应当加强对本行政区域内生产、经营清真食品的企业、个体经营者以及商场、超市、集贸市场、宾馆、单位内设清真食堂的监督检查。
机构身份与应办事项记录
-/
def check_570a15be391c_18 : Rule :=
  ⟨"县级以上人民政府民族事务主管部门", "加强对本行政区域内生产、经营清真食品的企业、个体经营者以及商场、超市、集贸市场、宾馆、单位内设清真食堂的监督检查", .duty⟩
theorem rule_570a15be391c_18 (e : Evidence) :
    review check_570a15be391c_18 e = finding check_570a15be391c_18.role true ↔ e.sameCase = true ∧
    e.identity check_570a15be391c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_570a15be391c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_570a15be391c_18.office check_570a15be391c_18.remit = .yes :=
  seen_iff check_570a15be391c_18 e
example : tests check_570a15be391c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划和相关标准拟定、湿地开发利用的监督管理、湿地生态保护修复工作。
机构身份与职责记录
-/
def check_a8a0ffc29d56_5 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "本行政区域内湿地资源的监督管理，负责湿地保护规划和相关标准拟定、湿地开发利用的监督管理、湿地生态保护修复工作", .responsible⟩
theorem rule_a8a0ffc29d56_5 (e : Evidence) :
    review check_a8a0ffc29d56_5 e = finding check_a8a0ffc29d56_5.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_5.office check_a8a0ffc29d56_5.remit = .yes :=
  seen_iff check_a8a0ffc29d56_5 e
example : tests check_a8a0ffc29d56_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第六条（节选）　各级人民政府以及林业草原、教育等部门和新闻媒体等单位应当加强湿地保护宣传教育和科学知识普及工作，利用湿地保护宣传教育基地，通过湿地保护宣传日等开展宣传教育活动，提高全社会湿地保护意识。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_6 : Rule :=
  ⟨"各级人民政府以及林业草原、教育等部门和新闻媒体等单位", "加强湿地保护宣传教育和科学知识普及工作，利用湿地保护宣传教育基地，通过湿地保护宣传日等开展宣传教育活动，提高全社会湿地保护意识", .duty⟩
theorem rule_a8a0ffc29d56_6 (e : Evidence) :
    review check_a8a0ffc29d56_6 e = finding check_a8a0ffc29d56_6.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_6.office check_a8a0ffc29d56_6.remit = .yes :=
  seen_iff check_a8a0ffc29d56_6 e
example : tests check_a8a0ffc29d56_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第八条（节选）　接到举报或者控告的机关应当及时处理，并依法保护举报人、控告人的合法权益。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_8 : Rule :=
  ⟨"接到举报或者控告的机关", "及时处理，并依法保护举报人、控告人的合法权益", .duty⟩
theorem rule_a8a0ffc29d56_8 (e : Evidence) :
    review check_a8a0ffc29d56_8 e = finding check_a8a0ffc29d56_8.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_8.office check_a8a0ffc29d56_8.remit = .yes :=
  seen_iff check_a8a0ffc29d56_8 e
example : tests check_a8a0ffc29d56_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十条（节选）　各级人民政府应当采取有效措施，落实湿地面积总量管控目标的要求。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_10 : Rule :=
  ⟨"各级人民政府", "采取有效措施，落实湿地面积总量管控目标的要求", .duty⟩
theorem rule_a8a0ffc29d56_10 (e : Evidence) :
    review check_a8a0ffc29d56_10 e = finding check_a8a0ffc29d56_10.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_10.office check_a8a0ffc29d56_10.remit = .yes :=
  seen_iff check_a8a0ffc29d56_10 e
example : tests check_a8a0ffc29d56_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十二条（节选）　县级以上人民政府林业草原主管部门应当依法建立湿地资源档案以及湿地资源数据库，妥善保管湿地资源保护管理、科学研究工作中形成的各种档案资料。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_22 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "依法建立湿地资源档案以及湿地资源数据库，妥善保管湿地资源保护管理、科学研究工作中形成的各种档案资料", .duty⟩
theorem rule_a8a0ffc29d56_22 (e : Evidence) :
    review check_a8a0ffc29d56_22 e = finding check_a8a0ffc29d56_22.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_22.office check_a8a0ffc29d56_22.remit = .yes :=
  seen_iff check_a8a0ffc29d56_22 e
example : tests check_a8a0ffc29d56_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十三条（节选）　县级以上人民政府应当建立健全湿地生态保护补偿机制。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_23 : Rule :=
  ⟨"县级以上人民政府", "建立健全湿地生态保护补偿机制", .duty⟩
theorem rule_a8a0ffc29d56_23 (e : Evidence) :
    review check_a8a0ffc29d56_23 e = finding check_a8a0ffc29d56_23.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_23.office check_a8a0ffc29d56_23.remit = .yes :=
  seen_iff check_a8a0ffc29d56_23 e
example : tests check_a8a0ffc29d56_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当加强湿地利用活动的分类指导，鼓励单位和个人结合本地区人文元素、历史文化、自然景观等开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓宽湿地生态产品价值实现路径。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强湿地利用活动的分类指导，鼓励单位和个人结合本地区人文元素、历史文化、自然景观等开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓宽湿地生态产品价值实现路径", .duty⟩
theorem rule_a8a0ffc29d56_24 (e : Evidence) :
    review check_a8a0ffc29d56_24 e = finding check_a8a0ffc29d56_24.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_24.office check_a8a0ffc29d56_24.remit = .yes :=
  seen_iff check_a8a0ffc29d56_24 e
example : tests check_a8a0ffc29d56_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十六条（节选）　县级以上人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，科学论证，对具备恢复条件的原有湿地、退化湿地、盐碱化湿地等，因地制宜采取有效措施，恢复湿地面积和生态功能，提高湿地生态系统质量。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_26 : Rule :=
  ⟨"县级以上人民政府", "坚持自然恢复为主、自然恢复和人工修复相结合的原则，科学论证，对具备恢复条件的原有湿地、退化湿地、盐碱化湿地等，因地制宜采取有效措施，恢复湿地面积和生态功能，提高湿地生态系统质量", .duty⟩
theorem rule_a8a0ffc29d56_26 (e : Evidence) :
    review check_a8a0ffc29d56_26 e = finding check_a8a0ffc29d56_26.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_26.office check_a8a0ffc29d56_26.remit = .yes :=
  seen_iff check_a8a0ffc29d56_26 e
example : tests check_a8a0ffc29d56_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三十条（节选）　县级以上人民政府应当加强部门协同、兵地联动。
机构身份与应办事项记录
-/
def check_a8a0ffc29d56_30 : Rule :=
  ⟨"县级以上人民政府", "加强部门协同、兵地联动", .duty⟩
theorem rule_a8a0ffc29d56_30 (e : Evidence) :
    review check_a8a0ffc29d56_30 e = finding check_a8a0ffc29d56_30.role true ↔ e.sameCase = true ∧
    e.identity check_a8a0ffc29d56_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a0ffc29d56_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a0ffc29d56_30.office check_a8a0ffc29d56_30.remit = .yes :=
  seen_iff check_a8a0ffc29d56_30 e
example : tests check_a8a0ffc29d56_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第四条（节选）　各级人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，制定和完善相关政策措施，组织开展爱国卫生工作，所需经费列入本级人民政府预算予以保障。
机构身份与应办事项记录
-/
def check_a50b22545b23_4 : Rule :=
  ⟨"各级人民政府", "加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，制定和完善相关政策措施，组织开展爱国卫生工作，所需经费列入本级人民政府预算予以保障", .duty⟩
theorem rule_a50b22545b23_4 (e : Evidence) :
    review check_a50b22545b23_4 e = finding check_a50b22545b23_4.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_4.office check_a50b22545b23_4.remit = .yes :=
  seen_iff check_a50b22545b23_4 e
example : tests check_a50b22545b23_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第五条（节选）　县级以上人民政府爱国卫生运动委员会负责统筹部署、协调推进、监督管理本行政区域内爱国卫生工作，推动实施健康新疆行动。
机构身份与职责记录
-/
def check_a50b22545b23_5 : Rule :=
  ⟨"县级以上人民政府爱国卫生运动委员会", "统筹部署、协调推进、监督管理本行政区域内爱国卫生工作，推动实施健康新疆行动", .responsible⟩
theorem rule_a50b22545b23_5 (e : Evidence) :
    review check_a50b22545b23_5 e = finding check_a50b22545b23_5.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_5.office check_a50b22545b23_5.remit = .yes :=
  seen_iff check_a50b22545b23_5 e
example : tests check_a50b22545b23_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第六条（节选）　各行业主管部门负责督促和指导本行业、本领域有关单位和个人开展爱国卫生工作。
机构身份与职责记录
-/
def check_a50b22545b23_6 : Rule :=
  ⟨"各行业主管部门", "督促和指导本行业、本领域有关单位和个人开展爱国卫生工作", .responsible⟩
theorem rule_a50b22545b23_6 (e : Evidence) :
    review check_a50b22545b23_6 e = finding check_a50b22545b23_6.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_6.office check_a50b22545b23_6.remit = .yes :=
  seen_iff check_a50b22545b23_6 e
example : tests check_a50b22545b23_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
