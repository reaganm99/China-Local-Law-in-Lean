import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十九条（节选）　县级以上人民政府应当加强粮食流通管理，培育和发展统一开放、竞争有序的粮食市场体系，鼓励和引导多元市场主体开展粮食经营，确保粮食有序流通。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_29 : Rule :=
  ⟨"县级以上人民政府", "加强粮食流通管理，培育和发展统一开放、竞争有序的粮食市场体系，鼓励和引导多元市场主体开展粮食经营，确保粮食有序流通", .duty⟩
theorem rule_66cf3fe83bc4_29 (e : Evidence) :
    review check_66cf3fe83bc4_29 e = finding check_66cf3fe83bc4_29.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_29.office check_66cf3fe83bc4_29.remit = .yes :=
  seen_iff check_66cf3fe83bc4_29 e
example : tests check_66cf3fe83bc4_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十一条（节选）　县级以上人民政府应当统筹保障粮食运输能力。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_31 : Rule :=
  ⟨"县级以上人民政府", "统筹保障粮食运输能力", .duty⟩
theorem rule_66cf3fe83bc4_31 (e : Evidence) :
    review check_66cf3fe83bc4_31 e = finding check_66cf3fe83bc4_31.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_31.office check_66cf3fe83bc4_31.remit = .yes :=
  seen_iff check_66cf3fe83bc4_31 e
example : tests check_66cf3fe83bc4_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十二条（节选）　县级以上人民政府应当科学规划布局粮食加工能力，统筹推进粮食初加工、精深加工、综合利用加工协调发展。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_32 : Rule :=
  ⟨"县级以上人民政府", "科学规划布局粮食加工能力，统筹推进粮食初加工、精深加工、综合利用加工协调发展", .duty⟩
theorem rule_66cf3fe83bc4_32 (e : Evidence) :
    review check_66cf3fe83bc4_32 e = finding check_66cf3fe83bc4_32.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_32.office check_66cf3fe83bc4_32.remit = .yes :=
  seen_iff check_66cf3fe83bc4_32 e
example : tests check_66cf3fe83bc4_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十三条（节选）　县级以上人民政府应当支持和引导粮食企业、农民专业合作社等市场主体建设产后服务中心，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化产后服务。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_33 : Rule :=
  ⟨"县级以上人民政府", "支持和引导粮食企业、农民专业合作社等市场主体建设产后服务中心，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化产后服务", .duty⟩
theorem rule_66cf3fe83bc4_33 (e : Evidence) :
    review check_66cf3fe83bc4_33 e = finding check_66cf3fe83bc4_33.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_33.office check_66cf3fe83bc4_33.remit = .yes :=
  seen_iff check_66cf3fe83bc4_33 e
example : tests check_66cf3fe83bc4_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十四条（节选）　县级以上人民政府应当建立健全粮食产销合作机制，鼓励粮食企业参与国内、国际合作，调剂余缺，促进粮食供需平衡，提高掌握粮源能力。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_34 : Rule :=
  ⟨"县级以上人民政府", "建立健全粮食产销合作机制，鼓励粮食企业参与国内、国际合作，调剂余缺，促进粮食供需平衡，提高掌握粮源能力", .duty⟩
theorem rule_66cf3fe83bc4_34 (e : Evidence) :
    review check_66cf3fe83bc4_34 e = finding check_66cf3fe83bc4_34.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_34.office check_66cf3fe83bc4_34.remit = .yes :=
  seen_iff check_66cf3fe83bc4_34 e
example : tests check_66cf3fe83bc4_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十九条（节选）　县级以上人民政府粮食和储备行政管理部门应当健全粮食库存检查制度，会同有关部门对库存粮食的数量、质量和储存安全等情况进行检查，并按照各自职责对粮食生产、流通、消费环节和供需平衡情况进行统计调查。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_39 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理部门", "健全粮食库存检查制度，会同有关部门对库存粮食的数量、质量和储存安全等情况进行检查，并按照各自职责对粮食生产、流通、消费环节和供需平衡情况进行统计调查", .duty⟩
theorem rule_66cf3fe83bc4_39 (e : Evidence) :
    review check_66cf3fe83bc4_39 e = finding check_66cf3fe83bc4_39.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_39.office check_66cf3fe83bc4_39.remit = .yes :=
  seen_iff check_66cf3fe83bc4_39 e
example : tests check_66cf3fe83bc4_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十条（节选）　县级以上人民政府发展和改革、市场监督管理、粮食和储备行政管理等部门应当建立健全粮食经营者粮食质量安全信用档案，根据日常监督检查结果、违法行为查处情况，实施信用等级分类监管，并会同有关部门完善规模以上粮食经营企业信用体系，建立健全守信联合激励和失信联合惩戒机制。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_40 : Rule :=
  ⟨"县级以上人民政府发展和改革、市场监督管理、粮食和储备行政管理等部门", "建立健全粮食经营者粮食质量安全信用档案，根据日常监督检查结果、违法行为查处情况，实施信用等级分类监管，并会同有关部门完善规模以上粮食经营企业信用体系，建立健全守信联合激励和失信联合惩戒机制", .duty⟩
theorem rule_66cf3fe83bc4_40 (e : Evidence) :
    review check_66cf3fe83bc4_40 e = finding check_66cf3fe83bc4_40.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_40.office check_66cf3fe83bc4_40.remit = .yes :=
  seen_iff check_66cf3fe83bc4_40 e
example : tests check_66cf3fe83bc4_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十五条（节选）　县级以上人民政府应当加强粮食生产、流通执法能力建设，配备与工作相适应的行政执法人员、设备，保障执法经费，充实基层粮食安全保障执法力量。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_45 : Rule :=
  ⟨"县级以上人民政府", "加强粮食生产、流通执法能力建设，配备与工作相适应的行政执法人员、设备，保障执法经费，充实基层粮食安全保障执法力量", .duty⟩
theorem rule_66cf3fe83bc4_45 (e : Evidence) :
    review check_66cf3fe83bc4_45 e = finding check_66cf3fe83bc4_45.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_45.office check_66cf3fe83bc4_45.remit = .yes :=
  seen_iff check_66cf3fe83bc4_45 e
example : tests check_66cf3fe83bc4_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十一条（节选）　县级以上人民政府应当建立低收入群体和受灾村（居）民粮食供应救助制度，保障其基本的粮食需要。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_51 : Rule :=
  ⟨"县级以上人民政府", "建立低收入群体和受灾村（居）民粮食供应救助制度，保障其基本的粮食需要", .duty⟩
theorem rule_66cf3fe83bc4_51 (e : Evidence) :
    review check_66cf3fe83bc4_51 e = finding check_66cf3fe83bc4_51.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_51.office check_66cf3fe83bc4_51.remit = .yes :=
  seen_iff check_66cf3fe83bc4_51 e
example : tests check_66cf3fe83bc4_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第二条（节选）　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，支持红十字事业发展，将所需经费列入本级财政预算，保障红十字会依法履行职责。
机构身份与应办事项记录
-/
def check_e1d3c94569c8_2 : Rule :=
  ⟨"县级以上人民政府", "将红十字事业纳入国民经济和社会发展规划，支持红十字事业发展，将所需经费列入本级财政预算，保障红十字会依法履行职责", .duty⟩
theorem rule_e1d3c94569c8_2 (e : Evidence) :
    review check_e1d3c94569c8_2 e = finding check_e1d3c94569c8_2.role true ↔ e.sameCase = true ∧
    e.identity check_e1d3c94569c8_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1d3c94569c8_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1d3c94569c8_2.office check_e1d3c94569c8_2.remit = .yes :=
  seen_iff check_e1d3c94569c8_2 e
example : tests check_e1d3c94569c8_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第五条（节选）　各级人民政府应当支持红十字会在乡镇（街道）、村（社区）、企业事业单位及其他组织中开展红十字工作。
机构身份与应办事项记录
-/
def check_e1d3c94569c8_5 : Rule :=
  ⟨"各级人民政府", "支持红十字会在乡镇（街道）、村（社区）、企业事业单位及其他组织中开展红十字工作", .duty⟩
theorem rule_e1d3c94569c8_5 (e : Evidence) :
    review check_e1d3c94569c8_5 e = finding check_e1d3c94569c8_5.role true ↔ e.sameCase = true ∧
    e.identity check_e1d3c94569c8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1d3c94569c8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1d3c94569c8_5.office check_e1d3c94569c8_5.remit = .yes :=
  seen_iff check_e1d3c94569c8_5 e
example : tests check_e1d3c94569c8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第三条（节选）　县级以上人民政府统计机构负责组织领导和协调本行政区域内的统计工作，监督检查统计法律、法规的实施，负责本行政区域内国民经济和社会发展情况的统计调查、统计分析、提供统计资料和统计咨询意见，实行统计监督。
机构身份与职责记录
-/
def check_411e0661be46_3 : Rule :=
  ⟨"县级以上人民政府统计机构", "组织领导和协调本行政区域内的统计工作，监督检查统计法律、法规的实施，负责本行政区域内国民经济和社会发展情况的统计调查、统计分析、提供统计资料和统计咨询意见，实行统计监督", .responsible⟩
theorem rule_411e0661be46_3 (e : Evidence) :
    review check_411e0661be46_3 e = finding check_411e0661be46_3.role true ↔ e.sameCase = true ∧
    e.identity check_411e0661be46_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_411e0661be46_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_411e0661be46_3.office check_411e0661be46_3.remit = .yes :=
  seen_iff check_411e0661be46_3 e
example : tests check_411e0661be46_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第九条（节选）　县级以上人民政府统计机构及乡(镇)统计人员、企业、事业组织必须加强统计基础建设，建立健全统计档案、原始记录、统计台账、原始凭证、统计资料的审核、交接等资料管理制度。
机构身份与应办事项记录
-/
def check_411e0661be46_9 : Rule :=
  ⟨"县级以上人民政府统计机构及乡(镇)统计人员、企业、事业组织", "加强统计基础建设，建立健全统计档案、原始记录、统计台账、原始凭证、统计资料的审核、交接等资料管理制度", .duty⟩
theorem rule_411e0661be46_9 (e : Evidence) :
    review check_411e0661be46_9 e = finding check_411e0661be46_9.role true ↔ e.sameCase = true ∧
    e.identity check_411e0661be46_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_411e0661be46_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_411e0661be46_9.office check_411e0661be46_9.remit = .yes :=
  seen_iff check_411e0661be46_9 e
example : tests check_411e0661be46_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十条（节选）　县级以上人民政府统计机构应当建立统计登记制度。
机构身份与应办事项记录
-/
def check_411e0661be46_10 : Rule :=
  ⟨"县级以上人民政府统计机构", "建立统计登记制度", .duty⟩
theorem rule_411e0661be46_10 (e : Evidence) :
    review check_411e0661be46_10 e = finding check_411e0661be46_10.role true ↔ e.sameCase = true ∧
    e.identity check_411e0661be46_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_411e0661be46_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_411e0661be46_10.office check_411e0661be46_10.remit = .yes :=
  seen_iff check_411e0661be46_10 e
example : tests check_411e0661be46_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、社会科学界联合会、残疾人联合会等群团组织应当在各自职责范围内做好网络文明建设相关工作。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、社会科学界联合会、残疾人联合会等群团组织", "在各自职责范围内做好网络文明建设相关工作", .duty⟩
theorem rule_d5b18d4c8fee_7 (e : Evidence) :
    review check_d5b18d4c8fee_7 e = finding check_d5b18d4c8fee_7.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_7.office check_d5b18d4c8fee_7.remit = .yes :=
  seen_iff check_d5b18d4c8fee_7 e
example : tests check_d5b18d4c8fee_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十三条（节选）　县级以上人民政府应当依托自然人文景观、历史名胜古迹和铸牢中华民族共同体意识教育实践基地、爱国主义教育基地、新时代文明实践中心（所、站）等，开展网络文明主题实践活动，创建网络文明特色品牌，推动网络文明宣介、经验交流、成果展示和国际互鉴。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_13 : Rule :=
  ⟨"县级以上人民政府", "依托自然人文景观、历史名胜古迹和铸牢中华民族共同体意识教育实践基地、爱国主义教育基地、新时代文明实践中心（所、站）等，开展网络文明主题实践活动，创建网络文明特色品牌，推动网络文明宣介、经验交流、成果展示和国际互鉴", .duty⟩
theorem rule_d5b18d4c8fee_13 (e : Evidence) :
    review check_d5b18d4c8fee_13 e = finding check_d5b18d4c8fee_13.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_13.office check_d5b18d4c8fee_13.remit = .yes :=
  seen_iff check_d5b18d4c8fee_13 e
example : tests check_d5b18d4c8fee_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十四条（节选）　县级以上人民政府应当加强对坚持正确政治方向、舆论导向、价值取向的原创网络文化产品以及相关网络信息内容生产者、传播者的扶持。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_14 : Rule :=
  ⟨"县级以上人民政府", "加强对坚持正确政治方向、舆论导向、价值取向的原创网络文化产品以及相关网络信息内容生产者、传播者的扶持", .duty⟩
theorem rule_d5b18d4c8fee_14 (e : Evidence) :
    review check_d5b18d4c8fee_14 e = finding check_d5b18d4c8fee_14.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_14.office check_d5b18d4c8fee_14.remit = .yes :=
  seen_iff check_d5b18d4c8fee_14 e
example : tests check_d5b18d4c8fee_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十五条（节选）　县级以上宣传、网信、教育、农业农村、文化和旅游、广播电视等部门应当加强对具有社会影响力的互联网用户的支持服务，鼓励其积极传播正能量、普及科学知识、推广优秀文化。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_15 : Rule :=
  ⟨"县级以上宣传、网信、教育、农业农村、文化和旅游、广播电视等部门", "加强对具有社会影响力的互联网用户的支持服务，鼓励其积极传播正能量、普及科学知识、推广优秀文化", .duty⟩
theorem rule_d5b18d4c8fee_15 (e : Evidence) :
    review check_d5b18d4c8fee_15 e = finding check_d5b18d4c8fee_15.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_15.office check_d5b18d4c8fee_15.remit = .yes :=
  seen_iff check_d5b18d4c8fee_15 e
example : tests check_d5b18d4c8fee_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十八条（节选）　互联网界联合会等网络社会组织应当将网络文明建设融入行业管理规范，引导网络运营者积极参与网络文明建设、依法提供网络服务、履行管理义务、接受社会监督。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_18 : Rule :=
  ⟨"互联网界联合会等网络社会组织", "将网络文明建设融入行业管理规范，引导网络运营者积极参与网络文明建设、依法提供网络服务、履行管理义务、接受社会监督", .duty⟩
theorem rule_d5b18d4c8fee_18 (e : Evidence) :
    review check_d5b18d4c8fee_18 e = finding check_d5b18d4c8fee_18.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_18.office check_d5b18d4c8fee_18.remit = .yes :=
  seen_iff check_d5b18d4c8fee_18 e
example : tests check_d5b18d4c8fee_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十九条（节选）　网信、宣传等部门应当组织开展网络文明建设评估工作。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_19 : Rule :=
  ⟨"网信、宣传等部门", "组织开展网络文明建设评估工作", .duty⟩
theorem rule_d5b18d4c8fee_19 (e : Evidence) :
    review check_d5b18d4c8fee_19 e = finding check_d5b18d4c8fee_19.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_19.office check_d5b18d4c8fee_19.remit = .yes :=
  seen_iff check_d5b18d4c8fee_19 e
example : tests check_d5b18d4c8fee_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十五条（节选）　网络信息内容多渠道分发服务机构应当遵守法律、法规规定，遵循公序良俗，遵守商业道德，履行签约账号管理责任，建立日常监管、信息披露等制度，规范网络信息内容。
机构身份与应办事项记录
-/
def check_d5b18d4c8fee_25 : Rule :=
  ⟨"网络信息内容多渠道分发服务机构", "遵守法律、法规规定，遵循公序良俗，遵守商业道德，履行签约账号管理责任，建立日常监管、信息披露等制度，规范网络信息内容", .duty⟩
theorem rule_d5b18d4c8fee_25 (e : Evidence) :
    review check_d5b18d4c8fee_25 e = finding check_d5b18d4c8fee_25.role true ↔ e.sameCase = true ∧
    e.identity check_d5b18d4c8fee_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5b18d4c8fee_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5b18d4c8fee_25.office check_d5b18d4c8fee_25.remit = .yes :=
  seen_iff check_d5b18d4c8fee_25 e
example : tests check_d5b18d4c8fee_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第五条（节选）　县级以上人民政府应当将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，鼓励支持社会力量参与养老服务，加大监管力度，将老龄事业经费列入本级财政预算，建立与经济社会发展水平和老龄化程度相适应的经费保障机制，并在福利彩票公益金留成部分中安排一定比例的资金用于养老服务事业。
机构身份与应办事项记录
-/
def check_5483536fd485_5 : Rule :=
  ⟨"县级以上人民政府", "将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，鼓励支持社会力量参与养老服务，加大监管力度，将老龄事业经费列入本级财政预算，建立与经济社会发展水平和老龄化程度相适应的经费保障机制，并在福利彩票公益金留成部分中安排一定比例的资金用于养老服务事业", .duty⟩
theorem rule_5483536fd485_5 (e : Evidence) :
    review check_5483536fd485_5 e = finding check_5483536fd485_5.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_5.office check_5483536fd485_5.remit = .yes :=
  seen_iff check_5483536fd485_5 e
example : tests check_5483536fd485_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第七条（节选）　工会、共青团、妇联、残联等社会团体和企事业单位应当按照各自职责做好老年人权益保障工作。
机构身份与应办事项记录
-/
def check_5483536fd485_7 : Rule :=
  ⟨"工会、共青团、妇联、残联等社会团体和企事业单位", "按照各自职责做好老年人权益保障工作", .duty⟩
theorem rule_5483536fd485_7 (e : Evidence) :
    review check_5483536fd485_7 e = finding check_5483536fd485_7.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_7.office check_5483536fd485_7.remit = .yes :=
  seen_iff check_5483536fd485_7 e
example : tests check_5483536fd485_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第九条（节选）　县级以上人民政府应当加强老龄工作信息化建设，推动老年人基本情况统计、老年人优待维权、养老服务业发展等方面的大数据应用，实现涉及老年人的人口、保障、服务、信用等基础信息跨领域、跨部门、跨层级互联共享。
机构身份与应办事项记录
-/
def check_5483536fd485_9 : Rule :=
  ⟨"县级以上人民政府", "加强老龄工作信息化建设，推动老年人基本情况统计、老年人优待维权、养老服务业发展等方面的大数据应用，实现涉及老年人的人口、保障、服务、信用等基础信息跨领域、跨部门、跨层级互联共享", .duty⟩
theorem rule_5483536fd485_9 (e : Evidence) :
    review check_5483536fd485_9 e = finding check_5483536fd485_9.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_9.office check_5483536fd485_9.remit = .yes :=
  seen_iff check_5483536fd485_9 e
example : tests check_5483536fd485_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十二条（节选）　各级人民政府应当依照有关规定统筹做好无劳动能力、无生活来源、无赡养人和扶养人，或者赡养人和扶养人确无赡养能力或者扶养能力的特困老年人供养或者救助工作。
机构身份与应办事项记录
-/
def check_5483536fd485_22 : Rule :=
  ⟨"各级人民政府", "依照有关规定统筹做好无劳动能力、无生活来源、无赡养人和扶养人，或者赡养人和扶养人确无赡养能力或者扶养能力的特困老年人供养或者救助工作", .duty⟩
theorem rule_5483536fd485_22 (e : Evidence) :
    review check_5483536fd485_22 e = finding check_5483536fd485_22.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_22.office check_5483536fd485_22.remit = .yes :=
  seen_iff check_5483536fd485_22 e
example : tests check_5483536fd485_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十五条（节选）　政务服务场所、城乡社区为民服务机构应当完善老年人服务设施，设置老年人优待标识，公布优待服务项目和内容，为老年人提供咨询引导、操作指导、优先办理等优待服务。
机构身份与应办事项记录
-/
def check_5483536fd485_25 : Rule :=
  ⟨"政务服务场所、城乡社区为民服务机构", "完善老年人服务设施，设置老年人优待标识，公布优待服务项目和内容，为老年人提供咨询引导、操作指导、优先办理等优待服务", .duty⟩
theorem rule_5483536fd485_25 (e : Evidence) :
    review check_5483536fd485_25 e = finding check_5483536fd485_25.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_25.office check_5483536fd485_25.remit = .yes :=
  seen_iff check_5483536fd485_25 e
example : tests check_5483536fd485_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十七条（节选）　县级以上人民政府应当建立和完善居家社区机构相协调、医养康养相结合的养老服务体系。
机构身份与应办事项记录
-/
def check_5483536fd485_27 : Rule :=
  ⟨"县级以上人民政府", "建立和完善居家社区机构相协调、医养康养相结合的养老服务体系", .duty⟩
theorem rule_5483536fd485_27 (e : Evidence) :
    review check_5483536fd485_27 e = finding check_5483536fd485_27.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_27.office check_5483536fd485_27.remit = .yes :=
  seen_iff check_5483536fd485_27 e
example : tests check_5483536fd485_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十八条（节选）　县级以上人民政府应当结合实际，制定基本养老服务清单。
机构身份与应办事项记录
-/
def check_5483536fd485_28 : Rule :=
  ⟨"县级以上人民政府", "结合实际，制定基本养老服务清单", .duty⟩
theorem rule_5483536fd485_28 (e : Evidence) :
    review check_5483536fd485_28 e = finding check_5483536fd485_28.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_28.office check_5483536fd485_28.remit = .yes :=
  seen_iff check_5483536fd485_28 e
example : tests check_5483536fd485_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十九条（节选）　县级以上人民政府和有关部门应当通过购买服务、委托运营的方式，为居家的老年人提供助餐、助洁、助浴、护理、托养等居家照料服务。
机构身份与应办事项记录
-/
def check_5483536fd485_29 : Rule :=
  ⟨"县级以上人民政府和有关部门", "通过购买服务、委托运营的方式，为居家的老年人提供助餐、助洁、助浴、护理、托养等居家照料服务", .duty⟩
theorem rule_5483536fd485_29 (e : Evidence) :
    review check_5483536fd485_29 e = finding check_5483536fd485_29.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_29.office check_5483536fd485_29.remit = .yes :=
  seen_iff check_5483536fd485_29 e
example : tests check_5483536fd485_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十条（节选）　县级以上人民政府和有关部门可以通过直接建设、委托运营、购买服务、鼓励社会投资等方式发展机构养老。
机构身份与可选事项记录
-/
def check_5483536fd485_30 : Rule :=
  ⟨"县级以上人民政府和有关部门", "通过直接建设、委托运营、购买服务、鼓励社会投资等方式发展机构养老", .permission⟩
theorem rule_5483536fd485_30 (e : Evidence) :
    review check_5483536fd485_30 e = finding check_5483536fd485_30.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_30.office check_5483536fd485_30.remit = .yes :=
  seen_iff check_5483536fd485_30 e
example : tests check_5483536fd485_30 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十一条（节选）　县级以上人民政府应当将养老服务设施建设纳入国土空间规划，按照国家规定的标准，分区分级规划设置适合老年人需要的生活服务、文化娱乐、体育健康、日间照料、康复护理等养老服务设施。
机构身份与应办事项记录
-/
def check_5483536fd485_31 : Rule :=
  ⟨"县级以上人民政府", "将养老服务设施建设纳入国土空间规划，按照国家规定的标准，分区分级规划设置适合老年人需要的生活服务、文化娱乐、体育健康、日间照料、康复护理等养老服务设施", .duty⟩
theorem rule_5483536fd485_31 (e : Evidence) :
    review check_5483536fd485_31 e = finding check_5483536fd485_31.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_31.office check_5483536fd485_31.remit = .yes :=
  seen_iff check_5483536fd485_31 e
example : tests check_5483536fd485_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十二条（节选）　县级以上人民政府应当采取盘活存量用地、改造利用闲置厂房、社区用房等措施用于养老服务设施建设。
机构身份与应办事项记录
-/
def check_5483536fd485_32 : Rule :=
  ⟨"县级以上人民政府", "采取盘活存量用地、改造利用闲置厂房、社区用房等措施用于养老服务设施建设", .duty⟩
theorem rule_5483536fd485_32 (e : Evidence) :
    review check_5483536fd485_32 e = finding check_5483536fd485_32.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_32.office check_5483536fd485_32.remit = .yes :=
  seen_iff check_5483536fd485_32 e
example : tests check_5483536fd485_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十六条（节选）　县级以上人民政府民政部门应当按照国家和自治区有关规定，为符合条件的亡故老年人给予殡葬救助。
机构身份与应办事项记录
-/
def check_5483536fd485_36 : Rule :=
  ⟨"县级以上人民政府民政部门", "按照国家和自治区有关规定，为符合条件的亡故老年人给予殡葬救助", .duty⟩
theorem rule_5483536fd485_36 (e : Evidence) :
    review check_5483536fd485_36 e = finding check_5483536fd485_36.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_36.office check_5483536fd485_36.remit = .yes :=
  seen_iff check_5483536fd485_36 e
example : tests check_5483536fd485_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十七条（节选）　县级以上人民政府和有关部门应当为特困老年人、低保家庭老年人、低收入家庭老年人、孤寡优抚老年人和计划生育特殊家庭老年人自愿改造生活设施及无障碍设施提供资助。
机构身份与应办事项记录
-/
def check_5483536fd485_37 : Rule :=
  ⟨"县级以上人民政府和有关部门", "为特困老年人、低保家庭老年人、低收入家庭老年人、孤寡优抚老年人和计划生育特殊家庭老年人自愿改造生活设施及无障碍设施提供资助", .duty⟩
theorem rule_5483536fd485_37 (e : Evidence) :
    review check_5483536fd485_37 e = finding check_5483536fd485_37.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_37.office check_5483536fd485_37.remit = .yes :=
  seen_iff check_5483536fd485_37 e
example : tests check_5483536fd485_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十八条（节选）　县级以上人民政府应当培育、发展和扶持老年人组织，并指导其规范化建设。
机构身份与应办事项记录
-/
def check_5483536fd485_38 : Rule :=
  ⟨"县级以上人民政府", "培育、发展和扶持老年人组织，并指导其规范化建设", .duty⟩
theorem rule_5483536fd485_38 (e : Evidence) :
    review check_5483536fd485_38 e = finding check_5483536fd485_38.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_38.office check_5483536fd485_38.remit = .yes :=
  seen_iff check_5483536fd485_38 e
example : tests check_5483536fd485_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十九条（节选）　县级以上人民政府应当加强老年人才资源开发，建立老年人才信息库，为有劳动意愿的老年人提供职业介绍、职业技能培训和创新创业指导服务。
机构身份与应办事项记录
-/
def check_5483536fd485_39 : Rule :=
  ⟨"县级以上人民政府", "加强老年人才资源开发，建立老年人才信息库，为有劳动意愿的老年人提供职业介绍、职业技能培训和创新创业指导服务", .duty⟩
theorem rule_5483536fd485_39 (e : Evidence) :
    review check_5483536fd485_39 e = finding check_5483536fd485_39.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_39.office check_5483536fd485_39.remit = .yes :=
  seen_iff check_5483536fd485_39 e
example : tests check_5483536fd485_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十一条（节选）　县级以上人民政府教育行政部门应当将老年教育纳入终身教育体系，建立健全老年继续教育机制，加强对老年教育设施、师资力量、课程开发等方面建设，配置各类老年学校和学习点，促进老年教育资源向城乡老年人公平开放。
机构身份与应办事项记录
-/
def check_5483536fd485_41 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "将老年教育纳入终身教育体系，建立健全老年继续教育机制，加强对老年教育设施、师资力量、课程开发等方面建设，配置各类老年学校和学习点，促进老年教育资源向城乡老年人公平开放", .duty⟩
theorem rule_5483536fd485_41 (e : Evidence) :
    review check_5483536fd485_41 e = finding check_5483536fd485_41.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_41.office check_5483536fd485_41.remit = .yes :=
  seen_iff check_5483536fd485_41 e
example : tests check_5483536fd485_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十二条（节选）　县级以上人民政府应当为老年人提供教育、文化、健身等活动场所，并配备文体器材。
机构身份与应办事项记录
-/
def check_5483536fd485_42 : Rule :=
  ⟨"县级以上人民政府", "为老年人提供教育、文化、健身等活动场所，并配备文体器材", .duty⟩
theorem rule_5483536fd485_42 (e : Evidence) :
    review check_5483536fd485_42 e = finding check_5483536fd485_42.role true ↔ e.sameCase = true ∧
    e.identity check_5483536fd485_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5483536fd485_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5483536fd485_42.office check_5483536fd485_42.remit = .yes :=
  seen_iff check_5483536fd485_42 e
example : tests check_5483536fd485_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三条（节选）　企业事业单位、社会组织应当依法建立以职工代表大会为基本形式的民主管理制度。
机构身份与应办事项记录
-/
def check_f5bd4de48afe_3 : Rule :=
  ⟨"企业事业单位、社会组织", "依法建立以职工代表大会为基本形式的民主管理制度", .duty⟩
theorem rule_f5bd4de48afe_3 (e : Evidence) :
    review check_f5bd4de48afe_3 e = finding check_f5bd4de48afe_3.role true ↔ e.sameCase = true ∧
    e.identity check_f5bd4de48afe_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f5bd4de48afe_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f5bd4de48afe_3.office check_f5bd4de48afe_3.remit = .yes :=
  seen_iff check_f5bd4de48afe_3 e
example : tests check_f5bd4de48afe_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第八条（节选）　企业事业单位、社会组织应当支持职工代表大会依法开展工作，组织实施职工代表大会做出的有关决议和决定，接受职工代表大会的监督。
机构身份与应办事项记录
-/
def check_f5bd4de48afe_8 : Rule :=
  ⟨"企业事业单位、社会组织", "支持职工代表大会依法开展工作，组织实施职工代表大会做出的有关决议和决定，接受职工代表大会的监督", .duty⟩
theorem rule_f5bd4de48afe_8 (e : Evidence) :
    review check_f5bd4de48afe_8 e = finding check_f5bd4de48afe_8.role true ↔ e.sameCase = true ∧
    e.identity check_f5bd4de48afe_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f5bd4de48afe_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f5bd4de48afe_8.office check_f5bd4de48afe_8.remit = .yes :=
  seen_iff check_f5bd4de48afe_8 e
example : tests check_f5bd4de48afe_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十九条（节选）　企业事业单位、社会组织工会委员会应当提前七个工作日将职工代表大会的议题和议案送达职工代表。
机构身份与应办事项记录
-/
def check_f5bd4de48afe_29 : Rule :=
  ⟨"企业事业单位、社会组织工会委员会", "提前七个工作日将职工代表大会的议题和议案送达职工代表", .duty⟩
theorem rule_f5bd4de48afe_29 (e : Evidence) :
    review check_f5bd4de48afe_29 e = finding check_f5bd4de48afe_29.role true ↔ e.sameCase = true ∧
    e.identity check_f5bd4de48afe_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f5bd4de48afe_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f5bd4de48afe_29.office check_f5bd4de48afe_29.remit = .yes :=
  seen_iff check_f5bd4de48afe_29 e
example : tests check_f5bd4de48afe_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第七条（节选）　工会、共青团、妇联、红十字会、计划生育协会、科协等社会团体应当协助当地人民政府开展艾滋病防治的宣传教育、社会帮扶、志愿者服务等工作。
机构身份与应办事项记录
-/
def check_ff72401dd178_7 : Rule :=
  ⟨"工会、共青团、妇联、红十字会、计划生育协会、科协等社会团体", "协助当地人民政府开展艾滋病防治的宣传教育、社会帮扶、志愿者服务等工作", .duty⟩
theorem rule_ff72401dd178_7 (e : Evidence) :
    review check_ff72401dd178_7 e = finding check_ff72401dd178_7.role true ↔ e.sameCase = true ∧
    e.identity check_ff72401dd178_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff72401dd178_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff72401dd178_7.office check_ff72401dd178_7.remit = .yes :=
  seen_iff check_ff72401dd178_7 e
example : tests check_ff72401dd178_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第九条（节选）　各级人民政府及有关部门应当鼓励支持公民、法人和其他组织参与艾滋病防治工作，开展宣传教育、关怀救助、捐款捐物、志愿服务等活动。
机构身份与应办事项记录
-/
def check_ff72401dd178_9 : Rule :=
  ⟨"各级人民政府及有关部门", "鼓励支持公民、法人和其他组织参与艾滋病防治工作，开展宣传教育、关怀救助、捐款捐物、志愿服务等活动", .duty⟩
theorem rule_ff72401dd178_9 (e : Evidence) :
    review check_ff72401dd178_9 e = finding check_ff72401dd178_9.role true ↔ e.sameCase = true ∧
    e.identity check_ff72401dd178_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff72401dd178_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff72401dd178_9.office check_ff72401dd178_9.remit = .yes :=
  seen_iff check_ff72401dd178_9 e
example : tests check_ff72401dd178_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十五条（节选）　用工单位应当对劳动者加强艾滋病防治的宣传，将艾滋病防治知识纳入岗位培训和安全教育。
机构身份与应办事项记录
-/
def check_ff72401dd178_15 : Rule :=
  ⟨"用工单位", "对劳动者加强艾滋病防治的宣传，将艾滋病防治知识纳入岗位培训和安全教育", .duty⟩
theorem rule_ff72401dd178_15 (e : Evidence) :
    review check_ff72401dd178_15 e = finding check_ff72401dd178_15.role true ↔ e.sameCase = true ∧
    e.identity check_ff72401dd178_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff72401dd178_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff72401dd178_15.office check_ff72401dd178_15.remit = .yes :=
  seen_iff check_ff72401dd178_15 e
example : tests check_ff72401dd178_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十七条（节选）　各级人民政府及有关部门和组织应当结合科技、文化、卫生下乡、健康扶贫等活动，加强农村艾滋病防治知识的宣传教育，采取组织演出、播放艾滋病防治宣传教育片、干部入户宣传等方式，提升农牧民防范艾滋病传播的意识和能力，遏制艾滋病在农村地区的传播和蔓延。
机构身份与应办事项记录
-/
def check_ff72401dd178_17 : Rule :=
  ⟨"各级人民政府及有关部门和组织", "结合科技、文化、卫生下乡、健康扶贫等活动，加强农村艾滋病防治知识的宣传教育，采取组织演出、播放艾滋病防治宣传教育片、干部入户宣传等方式，提升农牧民防范艾滋病传播的意识和能力，遏制艾滋病在农村地区的传播和蔓延", .duty⟩
theorem rule_ff72401dd178_17 (e : Evidence) :
    review check_ff72401dd178_17 e = finding check_ff72401dd178_17.role true ↔ e.sameCase = true ∧
    e.identity check_ff72401dd178_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff72401dd178_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff72401dd178_17.office check_ff72401dd178_17.remit = .yes :=
  seen_iff check_ff72401dd178_17 e
example : tests check_ff72401dd178_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十九条（节选）　机关、社会团体、企业事业单位、个体经济组织应当对本单位人员进行艾滋病防治宣传教育。
机构身份与应办事项记录
-/
def check_ff72401dd178_19 : Rule :=
  ⟨"机关、社会团体、企业事业单位、个体经济组织", "对本单位人员进行艾滋病防治宣传教育", .duty⟩
theorem rule_ff72401dd178_19 (e : Evidence) :
    review check_ff72401dd178_19 e = finding check_ff72401dd178_19.role true ↔ e.sameCase = true ∧
    e.identity check_ff72401dd178_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff72401dd178_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff72401dd178_19.office check_ff72401dd178_19.remit = .yes :=
  seen_iff check_ff72401dd178_19 e
example : tests check_ff72401dd178_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第五条（节选）　县级以上人民政府应当推动建立自治区、州（市、地）、县（市、区）和乡（镇）四级全覆盖的行政执法协调监督工作体系，加强行政执法监督机制和能力建设。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_5 : Rule :=
  ⟨"县级以上人民政府", "推动建立自治区、州（市、地）、县（市、区）和乡（镇）四级全覆盖的行政执法协调监督工作体系，加强行政执法监督机制和能力建设", .duty⟩
theorem rule_a1852eeacfb2_5 (e : Evidence) :
    review check_a1852eeacfb2_5 e = finding check_a1852eeacfb2_5.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_5.office check_a1852eeacfb2_5.remit = .yes :=
  seen_iff check_a1852eeacfb2_5 e
example : tests check_a1852eeacfb2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第六条（节选）　行政执法机关应当按照有关规定做好行政执法全流程数据归集，并确保数据符合标准要求。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_6 : Rule :=
  ⟨"行政执法机关", "按照有关规定做好行政执法全流程数据归集，并确保数据符合标准要求", .duty⟩
theorem rule_a1852eeacfb2_6 (e : Evidence) :
    review check_a1852eeacfb2_6 e = finding check_a1852eeacfb2_6.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_6.office check_a1852eeacfb2_6.remit = .yes :=
  seen_iff check_a1852eeacfb2_6 e
example : tests check_a1852eeacfb2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第七条（节选）　行政执法监督机关应当公开网络、电话、信箱等投诉举报渠道，受理投诉举报。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_7 : Rule :=
  ⟨"行政执法监督机关", "公开网络、电话、信箱等投诉举报渠道，受理投诉举报", .duty⟩
theorem rule_a1852eeacfb2_7 (e : Evidence) :
    review check_a1852eeacfb2_7 e = finding check_a1852eeacfb2_7.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_7.office check_a1852eeacfb2_7.remit = .yes :=
  seen_iff check_a1852eeacfb2_7 e
example : tests check_a1852eeacfb2_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第九条（节选）　县级以上人民政府负责本行政区域内的行政执法监督工作，司法行政部门承担本级人民政府行政执法监督具体工作。
机构身份与职责记录
-/
def check_a1852eeacfb2_9 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内的行政执法监督工作，司法行政部门承担本级人民政府行政执法监督具体工作", .responsible⟩
theorem rule_a1852eeacfb2_9 (e : Evidence) :
    review check_a1852eeacfb2_9 e = finding check_a1852eeacfb2_9.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_9.office check_a1852eeacfb2_9.remit = .yes :=
  seen_iff check_a1852eeacfb2_9 e
example : tests check_a1852eeacfb2_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十一条（节选）　县级以上人民政府应当将行政执法监督工作纳入法治政府建设实施规划和年度计划，县级以上人民政府司法行政部门负责制定年度行政执法监督工作方案，统筹安排部署。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_21 : Rule :=
  ⟨"县级以上人民政府", "将行政执法监督工作纳入法治政府建设实施规划和年度计划，县级以上人民政府司法行政部门负责制定年度行政执法监督工作方案，统筹安排部署", .duty⟩
theorem rule_a1852eeacfb2_21 (e : Evidence) :
    review check_a1852eeacfb2_21 e = finding check_a1852eeacfb2_21.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_21.office check_a1852eeacfb2_21.remit = .yes :=
  seen_iff check_a1852eeacfb2_21 e
example : tests check_a1852eeacfb2_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十二条（节选）　行政执法监督机关应当根据日常工作中发现的问题、人大代表建议、政协委员提案、社会公众投诉举报、社会普遍关注的热点问题，动态调整行政执法监督工作的重点。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_22 : Rule :=
  ⟨"行政执法监督机关", "根据日常工作中发现的问题、人大代表建议、政协委员提案、社会公众投诉举报、社会普遍关注的热点问题，动态调整行政执法监督工作的重点", .duty⟩
theorem rule_a1852eeacfb2_22 (e : Evidence) :
    review check_a1852eeacfb2_22 e = finding check_a1852eeacfb2_22.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_22.office check_a1852eeacfb2_22.remit = .yes :=
  seen_iff check_a1852eeacfb2_22 e
example : tests check_a1852eeacfb2_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十条（节选）　行政执法监督机关应当建立违法案例通报机制，根据监督情况，对典型违法案例进行研究、分析，并在一定范围内通报。
机构身份与应办事项记录
-/
def check_a1852eeacfb2_30 : Rule :=
  ⟨"行政执法监督机关", "建立违法案例通报机制，根据监督情况，对典型违法案例进行研究、分析，并在一定范围内通报", .duty⟩
theorem rule_a1852eeacfb2_30 (e : Evidence) :
    review check_a1852eeacfb2_30 e = finding check_a1852eeacfb2_30.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_30.office check_a1852eeacfb2_30.remit = .yes :=
  seen_iff check_a1852eeacfb2_30 e
example : tests check_a1852eeacfb2_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第六条（节选）　街道办事处或者有关单位应当将研究处理情况书面报送人大街道工作委员会，并由人大街道工作委员会向人大代表和人民群众反馈，或者组织人大代表见面会，当面答复人大代表或者群众代表。
机构身份与应办事项记录
-/
def check_1c65f2acec7a_6 : Rule :=
  ⟨"街道办事处或者有关单位", "将研究处理情况书面报送人大街道工作委员会，并由人大街道工作委员会向人大代表和人民群众反馈，或者组织人大代表见面会，当面答复人大代表或者群众代表", .duty⟩
theorem rule_1c65f2acec7a_6 (e : Evidence) :
    review check_1c65f2acec7a_6 e = finding check_1c65f2acec7a_6.role true ↔ e.sameCase = true ∧
    e.identity check_1c65f2acec7a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c65f2acec7a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c65f2acec7a_6.office check_1c65f2acec7a_6.remit = .yes :=
  seen_iff check_1c65f2acec7a_6 e
example : tests check_1c65f2acec7a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第七条（节选）　区市人大常委会应当将街道人大工作纳入总体工作安排，定期听取人大街道工作委员会的工作情况报告，研究解决问题，推动街道人大工作依法有序开展。
机构身份与应办事项记录
-/
def check_1c65f2acec7a_7 : Rule :=
  ⟨"区市人大常委会", "将街道人大工作纳入总体工作安排，定期听取人大街道工作委员会的工作情况报告，研究解决问题，推动街道人大工作依法有序开展", .duty⟩
theorem rule_1c65f2acec7a_7 (e : Evidence) :
    review check_1c65f2acec7a_7 e = finding check_1c65f2acec7a_7.role true ↔ e.sameCase = true ∧
    e.identity check_1c65f2acec7a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c65f2acec7a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c65f2acec7a_7.office check_1c65f2acec7a_7.remit = .yes :=
  seen_iff check_1c65f2acec7a_7 e
example : tests check_1c65f2acec7a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第八条（节选）　人大街道工作委员会应当加强与街道办事处、区市直属部门设在街道的机构的工作联系与沟通，督促其建立联系人大代表的工作机制，支持和保障人大代表依法履职，充分发挥人大代表作用。
机构身份与应办事项记录
-/
def check_1c65f2acec7a_8 : Rule :=
  ⟨"人大街道工作委员会", "加强与街道办事处、区市直属部门设在街道的机构的工作联系与沟通，督促其建立联系人大代表的工作机制，支持和保障人大代表依法履职，充分发挥人大代表作用", .duty⟩
theorem rule_1c65f2acec7a_8 (e : Evidence) :
    review check_1c65f2acec7a_8 e = finding check_1c65f2acec7a_8.role true ↔ e.sameCase = true ∧
    e.identity check_1c65f2acec7a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c65f2acec7a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c65f2acec7a_8.office check_1c65f2acec7a_8.remit = .yes :=
  seen_iff check_1c65f2acec7a_8 e
example : tests check_1c65f2acec7a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第九条（节选）　人大街道工作委员会应当加强代表联络站规范化建设，充分利用代表联络站和代表履职网络服务平台，加强与人民群众的联系，公开街道辖区内的人大代表的基本信息、联系方式和履职情况，组织人大代表进代表联络站学习交流，开展代表接待日、议政日和向选民述职等活动，收集和反映人民群众的意见、建议。
机构身份与应办事项记录
-/
def check_1c65f2acec7a_9 : Rule :=
  ⟨"人大街道工作委员会", "加强代表联络站规范化建设，充分利用代表联络站和代表履职网络服务平台，加强与人民群众的联系，公开街道辖区内的人大代表的基本信息、联系方式和履职情况，组织人大代表进代表联络站学习交流，开展代表接待日、议政日和向选民述职等活动，收集和反映人民群众的意见、建议", .duty⟩
theorem rule_1c65f2acec7a_9 (e : Evidence) :
    review check_1c65f2acec7a_9 e = finding check_1c65f2acec7a_9.role true ↔ e.sameCase = true ∧
    e.identity check_1c65f2acec7a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c65f2acec7a_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c65f2acec7a_9.office check_1c65f2acec7a_9.remit = .yes :=
  seen_iff check_1c65f2acec7a_9 e
example : tests check_1c65f2acec7a_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第四条（节选）　各级人民政府应当有计划地发展计量事业，鼓励计量科学技术研究，推广先进的计量科学技术和管理方法。
机构身份与应办事项记录
-/
def check_5b2bb085cd4e_4 : Rule :=
  ⟨"各级人民政府", "有计划地发展计量事业，鼓励计量科学技术研究，推广先进的计量科学技术和管理方法", .duty⟩
theorem rule_5b2bb085cd4e_4 (e : Evidence) :
    review check_5b2bb085cd4e_4 e = finding check_5b2bb085cd4e_4.role true ↔ e.sameCase = true ∧
    e.identity check_5b2bb085cd4e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b2bb085cd4e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b2bb085cd4e_4.office check_5b2bb085cd4e_4.remit = .yes :=
  seen_iff check_5b2bb085cd4e_4 e
example : tests check_5b2bb085cd4e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十四条（节选）　计量行政执法人员应当秉公执法、文明执法。
机构身份与应办事项记录
-/
def check_5b2bb085cd4e_14 : Rule :=
  ⟨"计量行政执法人员", "秉公执法、文明执法", .duty⟩
theorem rule_5b2bb085cd4e_14 (e : Evidence) :
    review check_5b2bb085cd4e_14 e = finding check_5b2bb085cd4e_14.role true ↔ e.sameCase = true ∧
    e.identity check_5b2bb085cd4e_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b2bb085cd4e_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b2bb085cd4e_14.office check_5b2bb085cd4e_14.remit = .yes :=
  seen_iff check_5b2bb085cd4e_14 e
example : tests check_5b2bb085cd4e_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内质量促进的组织、协调、指导等工作。
机构身份与职责记录
-/
def check_a65e1a4bdf0d_5 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "本行政区域内质量促进的组织、协调、指导等工作", .responsible⟩
theorem rule_a65e1a4bdf0d_5 (e : Evidence) :
    review check_a65e1a4bdf0d_5 e = finding check_a65e1a4bdf0d_5.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_5.office check_a65e1a4bdf0d_5.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_5 e
example : tests check_a65e1a4bdf0d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第七条（节选）　行业协会应当按照章程建立健全行业经营自律规范、自律公约，加强行业自律管理，增强行业质量意识。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_7 : Rule :=
  ⟨"行业协会", "按照章程建立健全行业经营自律规范、自律公约，加强行业自律管理，增强行业质量意识", .duty⟩
theorem rule_a65e1a4bdf0d_7 (e : Evidence) :
    review check_a65e1a4bdf0d_7 e = finding check_a65e1a4bdf0d_7.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_7.office check_a65e1a4bdf0d_7.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_7 e
example : tests check_a65e1a4bdf0d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十条（节选）　县级以上人民政府应当加强先进测量体系建设，完善量值传递与溯源体系，规范和引导计量技术服务市场发展。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_10 : Rule :=
  ⟨"县级以上人民政府", "加强先进测量体系建设，完善量值传递与溯源体系，规范和引导计量技术服务市场发展", .duty⟩
theorem rule_a65e1a4bdf0d_10 (e : Evidence) :
    review check_a65e1a4bdf0d_10 e = finding check_a65e1a4bdf0d_10.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_10.office check_a65e1a4bdf0d_10.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_10 e
example : tests check_a65e1a4bdf0d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十一条（节选）　县级以上人民政府应当推动质量基础设施助力产业链供应链质量联动提升，推进质量基础设施集成服务，利用数智化平台，实现资源开放、共享和应用。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_11 : Rule :=
  ⟨"县级以上人民政府", "推动质量基础设施助力产业链供应链质量联动提升，推进质量基础设施集成服务，利用数智化平台，实现资源开放、共享和应用", .duty⟩
theorem rule_a65e1a4bdf0d_11 (e : Evidence) :
    review check_a65e1a4bdf0d_11 e = finding check_a65e1a4bdf0d_11.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_11.office check_a65e1a4bdf0d_11.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_11 e
example : tests check_a65e1a4bdf0d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十六条（节选）　县级以上人民政府应当采取措施，推动实施质量分级制度，倡导优质优价，引导、保护质量创新和质量提升。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_16 : Rule :=
  ⟨"县级以上人民政府", "采取措施，推动实施质量分级制度，倡导优质优价，引导、保护质量创新和质量提升", .duty⟩
theorem rule_a65e1a4bdf0d_16 (e : Evidence) :
    review check_a65e1a4bdf0d_16 e = finding check_a65e1a4bdf0d_16.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_16.office check_a65e1a4bdf0d_16.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_16 e
example : tests check_a65e1a4bdf0d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当推动质量创新成果应用，加快产品质量提档升级、提升建设工程品质、增加优质服务供给。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推动质量创新成果应用，加快产品质量提档升级、提升建设工程品质、增加优质服务供给", .duty⟩
theorem rule_a65e1a4bdf0d_17 (e : Evidence) :
    review check_a65e1a4bdf0d_17 e = finding check_a65e1a4bdf0d_17.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_17.office check_a65e1a4bdf0d_17.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_17 e
example : tests check_a65e1a4bdf0d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十八条（节选）　县级以上人民政府有关部门应当建立健全品牌培育、建设、激励等机制，完善和落实品牌建设支持措施，培育产业、区域和具有国际影响力的品牌。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_18 : Rule :=
  ⟨"县级以上人民政府有关部门", "建立健全品牌培育、建设、激励等机制，完善和落实品牌建设支持措施，培育产业、区域和具有国际影响力的品牌", .duty⟩
theorem rule_a65e1a4bdf0d_18 (e : Evidence) :
    review check_a65e1a4bdf0d_18 e = finding check_a65e1a4bdf0d_18.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_18.office check_a65e1a4bdf0d_18.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_18 e
example : tests check_a65e1a4bdf0d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十条（节选）　县级以上人民政府应当加强质量强区标杆建设，促进企业做强做优做大、支撑产业建圈强链和推动城市可持续发展。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_20 : Rule :=
  ⟨"县级以上人民政府", "加强质量强区标杆建设，促进企业做强做优做大、支撑产业建圈强链和推动城市可持续发展", .duty⟩
theorem rule_a65e1a4bdf0d_20 (e : Evidence) :
    review check_a65e1a4bdf0d_20 e = finding check_a65e1a4bdf0d_20.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_20.office check_a65e1a4bdf0d_20.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_20 e
example : tests check_a65e1a4bdf0d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十一条（节选）　县级以上人民政府有关部门应当加强对中华老字号、新疆老字号等品牌以及地理标志产品的保护，培育百年老店和民族品牌，维护有利于品牌发展的环境。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_21 : Rule :=
  ⟨"县级以上人民政府有关部门", "加强对中华老字号、新疆老字号等品牌以及地理标志产品的保护，培育百年老店和民族品牌，维护有利于品牌发展的环境", .duty⟩
theorem rule_a65e1a4bdf0d_21 (e : Evidence) :
    review check_a65e1a4bdf0d_21 e = finding check_a65e1a4bdf0d_21.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_21.office check_a65e1a4bdf0d_21.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_21 e
example : tests check_a65e1a4bdf0d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当组织开展全国质量月、中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益日、世界知识产权日等活动，加强质量公益宣传教育，促进质量文化传承发展，弘扬企业家精神和工匠精神，增强全民质量、诚信和责任意识。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "组织开展全国质量月、中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益日、世界知识产权日等活动，加强质量公益宣传教育，促进质量文化传承发展，弘扬企业家精神和工匠精神，增强全民质量、诚信和责任意识", .duty⟩
theorem rule_a65e1a4bdf0d_23 (e : Evidence) :
    review check_a65e1a4bdf0d_23 e = finding check_a65e1a4bdf0d_23.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_23.office check_a65e1a4bdf0d_23.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_23 e
example : tests check_a65e1a4bdf0d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十五条（节选）　县级以上人民政府发展和改革、工业和信息化、市场监督管理等部门应当会同金融监管部门按照国家有关规定，建立质量融资增信制度体系。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_25 : Rule :=
  ⟨"县级以上人民政府发展和改革、工业和信息化、市场监督管理等部门", "会同金融监管部门按照国家有关规定，建立质量融资增信制度体系", .duty⟩
theorem rule_a65e1a4bdf0d_25 (e : Evidence) :
    review check_a65e1a4bdf0d_25 e = finding check_a65e1a4bdf0d_25.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_25.office check_a65e1a4bdf0d_25.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_25 e
example : tests check_a65e1a4bdf0d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十六条（节选）　县级以上人民政府应当支持企业运用保险等手段促进质量提升和新技术、新材料、新模式、新工艺的推广应用。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_26 : Rule :=
  ⟨"县级以上人民政府", "支持企业运用保险等手段促进质量提升和新技术、新材料、新模式、新工艺的推广应用", .duty⟩
theorem rule_a65e1a4bdf0d_26 (e : Evidence) :
    review check_a65e1a4bdf0d_26 e = finding check_a65e1a4bdf0d_26.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_26.office check_a65e1a4bdf0d_26.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_26 e
example : tests check_a65e1a4bdf0d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十七条（节选）　县级以上人民政府有关部门应当加强对质量促进活动的监督检查，建立和完善质量问题投诉处理、跟踪评价、争议解决制度，依法查处质量违法行为，推动跨行业跨区域监管执法合作。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_27 : Rule :=
  ⟨"县级以上人民政府有关部门", "加强对质量促进活动的监督检查，建立和完善质量问题投诉处理、跟踪评价、争议解决制度，依法查处质量违法行为，推动跨行业跨区域监管执法合作", .duty⟩
theorem rule_a65e1a4bdf0d_27 (e : Evidence) :
    review check_a65e1a4bdf0d_27 e = finding check_a65e1a4bdf0d_27.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_27.office check_a65e1a4bdf0d_27.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_27 e
example : tests check_a65e1a4bdf0d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当建设先进适用的质量追溯体系，引导企业运用现代信息技术提高全生命周期质量追溯能力。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_28 : Rule :=
  ⟨"县级以上人民政府有关部门", "建设先进适用的质量追溯体系，引导企业运用现代信息技术提高全生命周期质量追溯能力", .duty⟩
theorem rule_a65e1a4bdf0d_28 (e : Evidence) :
    review check_a65e1a4bdf0d_28 e = finding check_a65e1a4bdf0d_28.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_28.office check_a65e1a4bdf0d_28.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_28 e
example : tests check_a65e1a4bdf0d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三十一条（节选）　县级以上人民政府市场监督管理等有关部门应当定期分析评估区域质量状况、行业质量状况。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_31 : Rule :=
  ⟨"县级以上人民政府市场监督管理等有关部门", "定期分析评估区域质量状况、行业质量状况", .duty⟩
theorem rule_a65e1a4bdf0d_31 (e : Evidence) :
    review check_a65e1a4bdf0d_31 e = finding check_a65e1a4bdf0d_31.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_31.office check_a65e1a4bdf0d_31.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_31 e
example : tests check_a65e1a4bdf0d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三十二条（节选）　县级以上人民政府发展和改革部门应当会同市场监督管理等部门建立并实施质量守信激励和失信惩戒制度，对失信主体依法予以惩戒。
机构身份与应办事项记录
-/
def check_a65e1a4bdf0d_32 : Rule :=
  ⟨"县级以上人民政府发展和改革部门", "会同市场监督管理等部门建立并实施质量守信激励和失信惩戒制度，对失信主体依法予以惩戒", .duty⟩
theorem rule_a65e1a4bdf0d_32 (e : Evidence) :
    review check_a65e1a4bdf0d_32 e = finding check_a65e1a4bdf0d_32.role true ↔ e.sameCase = true ∧
    e.identity check_a65e1a4bdf0d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65e1a4bdf0d_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65e1a4bdf0d_32.office check_a65e1a4bdf0d_32.remit = .yes :=
  seen_iff check_a65e1a4bdf0d_32 e
example : tests check_a65e1a4bdf0d_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当统筹规划建设综合交通枢纽和道路运输站（场），推动交通物流行业健康发展，实现城市公共交通、公路、铁路、航空等运输方式的相互衔接，充分发挥综合运输的优势。
机构身份与应办事项记录
-/
def check_cf90d061170f_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "统筹规划建设综合交通枢纽和道路运输站（场），推动交通物流行业健康发展，实现城市公共交通、公路、铁路、航空等运输方式的相互衔接，充分发挥综合运输的优势", .duty⟩
theorem rule_cf90d061170f_6 (e : Evidence) :
    review check_cf90d061170f_6 e = finding check_cf90d061170f_6.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_6.office check_cf90d061170f_6.remit = .yes :=
  seen_iff check_cf90d061170f_6 e
example : tests check_cf90d061170f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第八条（节选）　交通运输主管部门应当按照各自职责对道路运输以及道路运输相关业务经营者及其从业人员实行质量信誉考核制度，并将考核结果定期向社会公布。
机构身份与应办事项记录
-/
def check_cf90d061170f_8 : Rule :=
  ⟨"交通运输主管部门", "按照各自职责对道路运输以及道路运输相关业务经营者及其从业人员实行质量信誉考核制度，并将考核结果定期向社会公布", .duty⟩
theorem rule_cf90d061170f_8 (e : Evidence) :
    review check_cf90d061170f_8 e = finding check_cf90d061170f_8.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_8.office check_cf90d061170f_8.remit = .yes :=
  seen_iff check_cf90d061170f_8 e
example : tests check_cf90d061170f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十三条（节选）　县级以上人民政府应当根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求、社会公众安全等因素，采取措施引导城市客运市场合理配置运力规模和结构。
机构身份与应办事项记录
-/
def check_cf90d061170f_13 : Rule :=
  ⟨"县级以上人民政府", "根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求、社会公众安全等因素，采取措施引导城市客运市场合理配置运力规模和结构", .duty⟩
theorem rule_cf90d061170f_13 (e : Evidence) :
    review check_cf90d061170f_13 e = finding check_cf90d061170f_13.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_13.office check_cf90d061170f_13.remit = .yes :=
  seen_iff check_cf90d061170f_13 e
example : tests check_cf90d061170f_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十九条（节选）　县级以上人民政府应当加强对城市货物配送运输的组织协调，采取积极有效措施，为货物配送车辆在城区昼夜正常通行、停靠、装卸作业等提供便利条件，保障城市货物的及时配送。
机构身份与应办事项记录
-/
def check_cf90d061170f_19 : Rule :=
  ⟨"县级以上人民政府", "加强对城市货物配送运输的组织协调，采取积极有效措施，为货物配送车辆在城区昼夜正常通行、停靠、装卸作业等提供便利条件，保障城市货物的及时配送", .duty⟩
theorem rule_cf90d061170f_19 (e : Evidence) :
    review check_cf90d061170f_19 e = finding check_cf90d061170f_19.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_19.office check_cf90d061170f_19.remit = .yes :=
  seen_iff check_cf90d061170f_19 e
example : tests check_cf90d061170f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十条（节选）　网络货运经营者应当健全完善公平交易规则和服务协议，合理确定、调整计价规则、竞价机制、派单规则等，建立实际承运人服务评价体系，公示服务评价结果。
机构身份与应办事项记录
-/
def check_cf90d061170f_20 : Rule :=
  ⟨"网络货运经营者", "健全完善公平交易规则和服务协议，合理确定、调整计价规则、竞价机制、派单规则等，建立实际承运人服务评价体系，公示服务评价结果", .duty⟩
theorem rule_cf90d061170f_20 (e : Evidence) :
    review check_cf90d061170f_20 e = finding check_cf90d061170f_20.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_20.office check_cf90d061170f_20.remit = .yes :=
  seen_iff check_cf90d061170f_20 e
example : tests check_cf90d061170f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十四条（节选）　机动车驾驶员培训机构应当按照经营类别和国家制定的教学大纲，为学员提供合格的师资、教材和必要的场地、设备。
机构身份与应办事项记录
-/
def check_cf90d061170f_24 : Rule :=
  ⟨"机动车驾驶员培训机构", "按照经营类别和国家制定的教学大纲，为学员提供合格的师资、教材和必要的场地、设备", .duty⟩
theorem rule_cf90d061170f_24 (e : Evidence) :
    review check_cf90d061170f_24 e = finding check_cf90d061170f_24.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_24.office check_cf90d061170f_24.remit = .yes :=
  seen_iff check_cf90d061170f_24 e
example : tests check_cf90d061170f_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十五条（节选）　小微型客车租赁经营者应当遵守法律、法规和规章的规定。
机构身份与应办事项记录
-/
def check_cf90d061170f_25 : Rule :=
  ⟨"小微型客车租赁经营者", "遵守法律、法规和规章的规定", .duty⟩
theorem rule_cf90d061170f_25 (e : Evidence) :
    review check_cf90d061170f_25 e = finding check_cf90d061170f_25.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_25.office check_cf90d061170f_25.remit = .yes :=
  seen_iff check_cf90d061170f_25 e
example : tests check_cf90d061170f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十七条（节选）　外国国际道路旅客运输经营者应当按照批准的行车路线、班次及停靠站点运行车辆，在批准的站点上下旅客。
机构身份与应办事项记录
-/
def check_cf90d061170f_27 : Rule :=
  ⟨"外国国际道路旅客运输经营者", "按照批准的行车路线、班次及停靠站点运行车辆，在批准的站点上下旅客", .duty⟩
theorem rule_cf90d061170f_27 (e : Evidence) :
    review check_cf90d061170f_27 e = finding check_cf90d061170f_27.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_27.office check_cf90d061170f_27.remit = .yes :=
  seen_iff check_cf90d061170f_27 e
example : tests check_cf90d061170f_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十五条（节选）　道路运输经营者应当按照规定使用税务机关印制的道路运输发票和交通运输主管部门印制的道路运输证牌、客票、路单、运单和费用结算凭证。
机构身份与应办事项记录
-/
def check_cf90d061170f_35 : Rule :=
  ⟨"道路运输经营者", "按照规定使用税务机关印制的道路运输发票和交通运输主管部门印制的道路运输证牌、客票、路单、运单和费用结算凭证", .duty⟩
theorem rule_cf90d061170f_35 (e : Evidence) :
    review check_cf90d061170f_35 e = finding check_cf90d061170f_35.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_35.office check_cf90d061170f_35.remit = .yes :=
  seen_iff check_cf90d061170f_35 e
example : tests check_cf90d061170f_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十六条（节选）　道路运输经营者应当服从统一调度、指挥，相关费用按照国家和自治区有关规定给予补偿。
机构身份与应办事项记录
-/
def check_cf90d061170f_36 : Rule :=
  ⟨"道路运输经营者", "服从统一调度、指挥，相关费用按照国家和自治区有关规定给予补偿", .duty⟩
theorem rule_cf90d061170f_36 (e : Evidence) :
    review check_cf90d061170f_36 e = finding check_cf90d061170f_36.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_36.office check_cf90d061170f_36.remit = .yes :=
  seen_iff check_cf90d061170f_36 e
example : tests check_cf90d061170f_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十八条（节选）　交通运输主管部门应当建立健全监督检查制度，依法对道路运输以及道路运输相关业务经营活动进行监督检查。
机构身份与应办事项记录
-/
def check_cf90d061170f_38 : Rule :=
  ⟨"交通运输主管部门", "建立健全监督检查制度，依法对道路运输以及道路运输相关业务经营活动进行监督检查", .duty⟩
theorem rule_cf90d061170f_38 (e : Evidence) :
    review check_cf90d061170f_38 e = finding check_cf90d061170f_38.role true ↔ e.sameCase = true ∧
    e.identity check_cf90d061170f_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90d061170f_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90d061170f_38.office check_cf90d061170f_38.remit = .yes :=
  seen_iff check_cf90d061170f_38 e
example : tests check_cf90d061170f_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第六条（节选）　邮政企业、快递企业应当加强收寄、查询、投诉等环节的服务质量管理，完善安全保障措施，为用户提供迅速、准确、安全、方便的服务。
机构身份与应办事项记录
-/
def check_2a37d639f7de_6 : Rule :=
  ⟨"邮政企业、快递企业", "加强收寄、查询、投诉等环节的服务质量管理，完善安全保障措施，为用户提供迅速、准确、安全、方便的服务", .duty⟩
theorem rule_2a37d639f7de_6 (e : Evidence) :
    review check_2a37d639f7de_6 e = finding check_2a37d639f7de_6.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_6.office check_2a37d639f7de_6.remit = .yes :=
  seen_iff check_2a37d639f7de_6 e
example : tests check_2a37d639f7de_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十一条（节选）　县、乡（镇）人民政府应当在行政村设置村邮站，并纳入村级公共服务平台建设。
机构身份与应办事项记录
-/
def check_2a37d639f7de_11 : Rule :=
  ⟨"县、乡（镇）人民政府", "在行政村设置村邮站，并纳入村级公共服务平台建设", .duty⟩
theorem rule_2a37d639f7de_11 (e : Evidence) :
    review check_2a37d639f7de_11 e = finding check_2a37d639f7de_11.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_11.office check_2a37d639f7de_11.remit = .yes :=
  seen_iff check_2a37d639f7de_11 e
example : tests check_2a37d639f7de_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十二条（节选）　社区居民委员会应当根据实际需要设立邮政服务站，确定专人代办邮政业务，邮政企业按照规定支付代办人员业务酬金。
机构身份与应办事项记录
-/
def check_2a37d639f7de_12 : Rule :=
  ⟨"社区居民委员会", "根据实际需要设立邮政服务站，确定专人代办邮政业务，邮政企业按照规定支付代办人员业务酬金", .duty⟩
theorem rule_2a37d639f7de_12 (e : Evidence) :
    review check_2a37d639f7de_12 e = finding check_2a37d639f7de_12.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_12.office check_2a37d639f7de_12.remit = .yes :=
  seen_iff check_2a37d639f7de_12 e
example : tests check_2a37d639f7de_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十三条（节选）　邮政企业应当负责对村邮站、社区邮政服务站业务指导和培训。
机构身份与应办事项记录
-/
def check_2a37d639f7de_13 : Rule :=
  ⟨"邮政企业", "负责对村邮站、社区邮政服务站业务指导和培训", .duty⟩
theorem rule_2a37d639f7de_13 (e : Evidence) :
    review check_2a37d639f7de_13 e = finding check_2a37d639f7de_13.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_13.office check_2a37d639f7de_13.remit = .yes :=
  seen_iff check_2a37d639f7de_13 e
example : tests check_2a37d639f7de_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十九条（节选）　邮政企业应当在邮政信筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开取邮政信筒（箱）。
机构身份与应办事项记录
-/
def check_2a37d639f7de_19 : Rule :=
  ⟨"邮政企业", "在邮政信筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开取邮政信筒（箱）", .duty⟩
theorem rule_2a37d639f7de_19 (e : Evidence) :
    review check_2a37d639f7de_19 e = finding check_2a37d639f7de_19.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_19.office check_2a37d639f7de_19.remit = .yes :=
  seen_iff check_2a37d639f7de_19 e
example : tests check_2a37d639f7de_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十一条（节选）　机关、团体、企业事业单位应当设置接收邮件的收发场所，便于邮政企业准确、及时提供服务。
机构身份与应办事项记录
-/
def check_2a37d639f7de_21 : Rule :=
  ⟨"机关、团体、企业事业单位", "设置接收邮件的收发场所，便于邮政企业准确、及时提供服务", .duty⟩
theorem rule_2a37d639f7de_21 (e : Evidence) :
    review check_2a37d639f7de_21 e = finding check_2a37d639f7de_21.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_21.office check_2a37d639f7de_21.remit = .yes :=
  seen_iff check_2a37d639f7de_21 e
example : tests check_2a37d639f7de_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十七条（节选）　州、市（地）、县（市）邮政管理机构应当及时向上一级邮政管理机构报告邮政业安全信息，并及时通报网信等相关部门。
机构身份与应办事项记录
-/
def check_2a37d639f7de_47 : Rule :=
  ⟨"州、市（地）、县（市）邮政管理机构", "及时向上一级邮政管理机构报告邮政业安全信息，并及时通报网信等相关部门", .duty⟩
theorem rule_2a37d639f7de_47 (e : Evidence) :
    review check_2a37d639f7de_47 e = finding check_2a37d639f7de_47.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_47.office check_2a37d639f7de_47.remit = .yes :=
  seen_iff check_2a37d639f7de_47 e
example : tests check_2a37d639f7de_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十九条（节选）　邮政企业、快递企业应当按照国家有关规定，按时向自治区邮政管理机构上报真实、准确、完整的统计资料。
机构身份与应办事项记录
-/
def check_2a37d639f7de_49 : Rule :=
  ⟨"邮政企业、快递企业", "按照国家有关规定，按时向自治区邮政管理机构上报真实、准确、完整的统计资料", .duty⟩
theorem rule_2a37d639f7de_49 (e : Evidence) :
    review check_2a37d639f7de_49 e = finding check_2a37d639f7de_49.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_49.office check_2a37d639f7de_49.remit = .yes :=
  seen_iff check_2a37d639f7de_49 e
example : tests check_2a37d639f7de_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第五条（节选）　县级以上人民政府林业行政主管部门主管本行政区域内野生植物保护的监督管理工作。
机构身份与职责记录
-/
def check_e2f21b789202_5 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "本行政区域内野生植物保护的监督管理工作", .responsible⟩
theorem rule_e2f21b789202_5 (e : Evidence) :
    review check_e2f21b789202_5 e = finding check_e2f21b789202_5.role true ↔ e.sameCase = true ∧
    e.identity check_e2f21b789202_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2f21b789202_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2f21b789202_5.office check_e2f21b789202_5.remit = .yes :=
  seen_iff check_e2f21b789202_5 e
example : tests check_e2f21b789202_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第八条（节选）　县级以上人民政府应当组织林业、畜牧(以下统称野生植物行政主管部门)等行政主管部门，每5年对野生植物资源的种类、数量、生长和分布状况等进行一次调查，并建立资源档案。
机构身份与应办事项记录
-/
def check_e2f21b789202_8 : Rule :=
  ⟨"县级以上人民政府", "组织林业、畜牧(以下统称野生植物行政主管部门)等行政主管部门，每5年对野生植物资源的种类、数量、生长和分布状况等进行一次调查，并建立资源档案", .duty⟩
theorem rule_e2f21b789202_8 (e : Evidence) :
    review check_e2f21b789202_8 e = finding check_e2f21b789202_8.role true ↔ e.sameCase = true ∧
    e.identity check_e2f21b789202_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2f21b789202_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2f21b789202_8.office check_e2f21b789202_8.remit = .yes :=
  seen_iff check_e2f21b789202_8 e
example : tests check_e2f21b789202_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十九条（节选）　野生植物行政主管部门应当在野生植物年度采集限额内核发采集证。
机构身份与应办事项记录
-/
def check_e2f21b789202_19 : Rule :=
  ⟨"野生植物行政主管部门", "在野生植物年度采集限额内核发采集证", .duty⟩
theorem rule_e2f21b789202_19 (e : Evidence) :
    review check_e2f21b789202_19 e = finding check_e2f21b789202_19.role true ↔ e.sameCase = true ∧
    e.identity check_e2f21b789202_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2f21b789202_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2f21b789202_19.office check_e2f21b789202_19.remit = .yes :=
  seen_iff check_e2f21b789202_19 e
example : tests check_e2f21b789202_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十一条（节选）　各级铁路护路联防工作主管部门应当加强铁路护路联防队伍建设，建立健全铁路护路联防队伍管理制度，开展对铁路的巡防管控，落实护路安全责任。
机构身份与应办事项记录
-/
def check_4dbc59060259_11 : Rule :=
  ⟨"各级铁路护路联防工作主管部门", "加强铁路护路联防队伍建设，建立健全铁路护路联防队伍管理制度，开展对铁路的巡防管控，落实护路安全责任", .duty⟩
theorem rule_4dbc59060259_11 (e : Evidence) :
    review check_4dbc59060259_11 e = finding check_4dbc59060259_11.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_11.office check_4dbc59060259_11.remit = .yes :=
  seen_iff check_4dbc59060259_11 e
example : tests check_4dbc59060259_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十二条（节选）　铁路沿线县级以上人民政府和铁路运输企业应当按照各自管辖范围，强化铁路护路联防基础设施建设。
机构身份与应办事项记录
-/
def check_4dbc59060259_12 : Rule :=
  ⟨"铁路沿线县级以上人民政府和铁路运输企业", "按照各自管辖范围，强化铁路护路联防基础设施建设", .duty⟩
theorem rule_4dbc59060259_12 (e : Evidence) :
    review check_4dbc59060259_12 e = finding check_4dbc59060259_12.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_12.office check_4dbc59060259_12.remit = .yes :=
  seen_iff check_4dbc59060259_12 e
example : tests check_4dbc59060259_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十二条（节选）　铁路建设单位或者铁路运输企业应当在铁路隧道上方设置隧道保护标志，公告保护范围和联系方式。
机构身份与应办事项记录
-/
def check_4dbc59060259_22 : Rule :=
  ⟨"铁路建设单位或者铁路运输企业", "在铁路隧道上方设置隧道保护标志，公告保护范围和联系方式", .duty⟩
theorem rule_4dbc59060259_22 (e : Evidence) :
    review check_4dbc59060259_22 e = finding check_4dbc59060259_22.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_22.office check_4dbc59060259_22.remit = .yes :=
  seen_iff check_4dbc59060259_22 e
example : tests check_4dbc59060259_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
