import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第五条（节选）　州、县（市）人民政府农业农村行政主管部门负责乡村清洁工作统筹协调、督促指导和监督检查。
机构身份与职责记录
-/
def check_d0d36481cb91_5 : Rule :=
  ⟨"州、县（市）人民政府农业农村行政主管部门", "乡村清洁工作统筹协调、督促指导和监督检查", .responsible⟩
theorem rule_d0d36481cb91_5 (e : Evidence) :
    review check_d0d36481cb91_5 e = finding check_d0d36481cb91_5.role true ↔ e.sameCase = true ∧
    e.identity check_d0d36481cb91_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0d36481cb91_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0d36481cb91_5.office check_d0d36481cb91_5.remit = .yes :=
  seen_iff check_d0d36481cb91_5 e
example : tests check_d0d36481cb91_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第八条（节选）　乡村范围内的机关、企业事业单位、其他组织和个体经营者负责其管理使用区域的清扫、卫生保洁、垃圾清运等清洁工作，并落实污水处理的相关要求。
机构身份与职责记录
-/
def check_d0d36481cb91_8 : Rule :=
  ⟨"乡村范围内的机关、企业事业单位、其他组织和个体经营者", "其管理使用区域的清扫、卫生保洁、垃圾清运等清洁工作，并落实污水处理的相关要求", .responsible⟩
theorem rule_d0d36481cb91_8 (e : Evidence) :
    review check_d0d36481cb91_8 e = finding check_d0d36481cb91_8.role true ↔ e.sameCase = true ∧
    e.identity check_d0d36481cb91_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0d36481cb91_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0d36481cb91_8.office check_d0d36481cb91_8.remit = .yes :=
  seen_iff check_d0d36481cb91_8 e
example : tests check_d0d36481cb91_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第十条（节选）　州、县（市）、乡（镇）人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制。
机构身份与应办事项记录
-/
def check_d0d36481cb91_10 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "建立政府扶持、村集体经济组织投入、村民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制", .duty⟩
theorem rule_d0d36481cb91_10 (e : Evidence) :
    review check_d0d36481cb91_10 e = finding check_d0d36481cb91_10.role true ↔ e.sameCase = true ∧
    e.identity check_d0d36481cb91_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0d36481cb91_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0d36481cb91_10.office check_d0d36481cb91_10.remit = .yes :=
  seen_iff check_d0d36481cb91_10 e
example : tests check_d0d36481cb91_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第十四条（节选）　县（市）、乡（镇）人民政府应当推进乡村厕所无害化改造，合理设置乡村卫生公厕。
机构身份与应办事项记录
-/
def check_d0d36481cb91_14 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "推进乡村厕所无害化改造，合理设置乡村卫生公厕", .duty⟩
theorem rule_d0d36481cb91_14 (e : Evidence) :
    review check_d0d36481cb91_14 e = finding check_d0d36481cb91_14.role true ↔ e.sameCase = true ∧
    e.identity check_d0d36481cb91_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0d36481cb91_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0d36481cb91_14.office check_d0d36481cb91_14.remit = .yes :=
  seen_iff check_d0d36481cb91_14 e
example : tests check_d0d36481cb91_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第四条（节选）　元谋人遗址所在地的乡（镇）人民政府应当配合做好元谋人遗址保护工作。
机构身份与应办事项记录
-/
def check_faceed255dce_4 : Rule :=
  ⟨"元谋人遗址所在地的乡（镇）人民政府", "配合做好元谋人遗址保护工作", .duty⟩
theorem rule_faceed255dce_4 (e : Evidence) :
    review check_faceed255dce_4 e = finding check_faceed255dce_4.role true ↔ e.sameCase = true ∧
    e.identity check_faceed255dce_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faceed255dce_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faceed255dce_4.office check_faceed255dce_4.remit = .yes :=
  seen_iff check_faceed255dce_4 e
example : tests check_faceed255dce_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第六条（节选）　元谋县人民政府自然资源、住房城乡建设、文物行政等部门应当结合实际研究制定引导历史文化遗产合理利用的规划，建立历史风貌分类管控机制。
机构身份与应办事项记录
-/
def check_faceed255dce_6 : Rule :=
  ⟨"元谋县人民政府自然资源、住房城乡建设、文物行政等部门", "结合实际研究制定引导历史文化遗产合理利用的规划，建立历史风貌分类管控机制", .duty⟩
theorem rule_faceed255dce_6 (e : Evidence) :
    review check_faceed255dce_6 e = finding check_faceed255dce_6.role true ↔ e.sameCase = true ∧
    e.identity check_faceed255dce_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faceed255dce_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faceed255dce_6.office check_faceed255dce_6.remit = .yes :=
  seen_iff check_faceed255dce_6 e
example : tests check_faceed255dce_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第八条（节选）　元谋人遗址保护管理机构应当多渠道筹集资金，用于元谋人遗址的保护、管理和利用工作。
机构身份与应办事项记录
-/
def check_faceed255dce_8 : Rule :=
  ⟨"元谋人遗址保护管理机构", "多渠道筹集资金，用于元谋人遗址的保护、管理和利用工作", .duty⟩
theorem rule_faceed255dce_8 (e : Evidence) :
    review check_faceed255dce_8 e = finding check_faceed255dce_8.role true ↔ e.sameCase = true ∧
    e.identity check_faceed255dce_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faceed255dce_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faceed255dce_8.office check_faceed255dce_8.remit = .yes :=
  seen_iff check_faceed255dce_8 e
example : tests check_faceed255dce_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十六条（节选）　州、县人民政府应当在确保文物安全的前提下，遵循科学、适度、可持续的原则，活化利用元谋人遗址资源，发展特色文化、休闲旅游等产业，开展文化交流、文艺创作和文化创意产品开发等活动。
机构身份与应办事项记录
-/
def check_faceed255dce_16 : Rule :=
  ⟨"州、县人民政府", "在确保文物安全的前提下，遵循科学、适度、可持续的原则，活化利用元谋人遗址资源，发展特色文化、休闲旅游等产业，开展文化交流、文艺创作和文化创意产品开发等活动", .duty⟩
theorem rule_faceed255dce_16 (e : Evidence) :
    review check_faceed255dce_16 e = finding check_faceed255dce_16.role true ↔ e.sameCase = true ∧
    e.identity check_faceed255dce_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faceed255dce_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faceed255dce_16.office check_faceed255dce_16.remit = .yes :=
  seen_iff check_faceed255dce_16 e
example : tests check_faceed255dce_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十七条（节选）　州、县人民政府应当健全完善元谋人遗址保护利用的支持政策，保障利益相关方合法权益。
机构身份与应办事项记录
-/
def check_faceed255dce_17 : Rule :=
  ⟨"州、县人民政府", "健全完善元谋人遗址保护利用的支持政策，保障利益相关方合法权益", .duty⟩
theorem rule_faceed255dce_17 (e : Evidence) :
    review check_faceed255dce_17 e = finding check_faceed255dce_17.role true ↔ e.sameCase = true ∧
    e.identity check_faceed255dce_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faceed255dce_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faceed255dce_17.office check_faceed255dce_17.remit = .yes :=
  seen_iff check_faceed255dce_17 e
example : tests check_faceed255dce_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第五条（节选）　州人民政府应当加强对元谋土林保护管理和开发利用的监督指导，统筹协调元谋土林的规划、保护、科研、利用等工作。
机构身份与应办事项记录
-/
def check_bbf0491bf909_5 : Rule :=
  ⟨"州人民政府", "加强对元谋土林保护管理和开发利用的监督指导，统筹协调元谋土林的规划、保护、科研、利用等工作", .duty⟩
theorem rule_bbf0491bf909_5 (e : Evidence) :
    review check_bbf0491bf909_5 e = finding check_bbf0491bf909_5.role true ↔ e.sameCase = true ∧
    e.identity check_bbf0491bf909_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbf0491bf909_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbf0491bf909_5.office check_bbf0491bf909_5.remit = .yes :=
  seen_iff check_bbf0491bf909_5 e
example : tests check_bbf0491bf909_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第六条（节选）　元谋县人民政府应当将元谋土林保护管理和开发利用纳入国民经济和社会发展规划，所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_bbf0491bf909_6 : Rule :=
  ⟨"元谋县人民政府", "将元谋土林保护管理和开发利用纳入国民经济和社会发展规划，所需经费列入本级财政预算", .duty⟩
theorem rule_bbf0491bf909_6 (e : Evidence) :
    review check_bbf0491bf909_6 e = finding check_bbf0491bf909_6.role true ↔ e.sameCase = true ∧
    e.identity check_bbf0491bf909_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbf0491bf909_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbf0491bf909_6.office check_bbf0491bf909_6.remit = .yes :=
  seen_iff check_bbf0491bf909_6 e
example : tests check_bbf0491bf909_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十五条（节选）　元谋县人民政府应当根据元谋土林保护总体规划确定的具体范围，设立界桩、标志，并向社会公布。
机构身份与应办事项记录
-/
def check_bbf0491bf909_15 : Rule :=
  ⟨"元谋县人民政府", "根据元谋土林保护总体规划确定的具体范围，设立界桩、标志，并向社会公布", .duty⟩
theorem rule_bbf0491bf909_15 (e : Evidence) :
    review check_bbf0491bf909_15 e = finding check_bbf0491bf909_15.role true ↔ e.sameCase = true ∧
    e.identity check_bbf0491bf909_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbf0491bf909_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbf0491bf909_15.office check_bbf0491bf909_15.remit = .yes :=
  seen_iff check_bbf0491bf909_15 e
example : tests check_bbf0491bf909_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十二条（节选）　元谋县人民政府应当对元谋土林保护范围内与保护无关的建筑物、构筑物、设施等进行清理整顿。
机构身份与应办事项记录
-/
def check_bbf0491bf909_22 : Rule :=
  ⟨"元谋县人民政府", "对元谋土林保护范围内与保护无关的建筑物、构筑物、设施等进行清理整顿", .duty⟩
theorem rule_bbf0491bf909_22 (e : Evidence) :
    review check_bbf0491bf909_22 e = finding check_bbf0491bf909_22.role true ↔ e.sameCase = true ∧
    e.identity check_bbf0491bf909_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbf0491bf909_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbf0491bf909_22.office check_bbf0491bf909_22.remit = .yes :=
  seen_iff check_bbf0491bf909_22 e
example : tests check_bbf0491bf909_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十四条（节选）　元谋县人民政府应当根据元谋土林保护总体规划，组织编制开发利用规划，报州人民政府备案，并予以公告。
机构身份与应办事项记录
-/
def check_bbf0491bf909_24 : Rule :=
  ⟨"元谋县人民政府", "根据元谋土林保护总体规划，组织编制开发利用规划，报州人民政府备案，并予以公告", .duty⟩
theorem rule_bbf0491bf909_24 (e : Evidence) :
    review check_bbf0491bf909_24 e = finding check_bbf0491bf909_24.role true ↔ e.sameCase = true ∧
    e.identity check_bbf0491bf909_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbf0491bf909_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbf0491bf909_24.office check_bbf0491bf909_24.remit = .yes :=
  seen_iff check_bbf0491bf909_24 e
example : tests check_bbf0491bf909_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十三条（节选）　县（市）自然资源规划行政主管部门应当将城乡特色风貌控制和引导要求纳入规划条件，并一次性书面告知建设主体。
机构身份与应办事项记录
-/
def check_0425870c453e_13 : Rule :=
  ⟨"县（市）自然资源规划行政主管部门", "将城乡特色风貌控制和引导要求纳入规划条件，并一次性书面告知建设主体", .duty⟩
theorem rule_0425870c453e_13 (e : Evidence) :
    review check_0425870c453e_13 e = finding check_0425870c453e_13.role true ↔ e.sameCase = true ∧
    e.identity check_0425870c453e_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0425870c453e_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0425870c453e_13.office check_0425870c453e_13.remit = .yes :=
  seen_iff check_0425870c453e_13 e
example : tests check_0425870c453e_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十四条（节选）　州、县（市）住房城乡建设行政主管部门应当组织设计适应本行政区域自然环境、气候条件、民风民俗，适应现代生产生活需求的特色建筑设计方案图，无偿提供给本行政区域居民使用。
机构身份与应办事项记录
-/
def check_0425870c453e_14 : Rule :=
  ⟨"州、县（市）住房城乡建设行政主管部门", "组织设计适应本行政区域自然环境、气候条件、民风民俗，适应现代生产生活需求的特色建筑设计方案图，无偿提供给本行政区域居民使用", .duty⟩
theorem rule_0425870c453e_14 (e : Evidence) :
    review check_0425870c453e_14 e = finding check_0425870c453e_14.role true ↔ e.sameCase = true ∧
    e.identity check_0425870c453e_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0425870c453e_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0425870c453e_14.office check_0425870c453e_14.remit = .yes :=
  seen_iff check_0425870c453e_14 e
example : tests check_0425870c453e_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五条（节选）　州、县（市）、乡（镇）人民政府应当将城乡规划、建设、管理经费纳入本级财政预算，多渠道、多形式筹集资金，加大对城乡规划、建设、管理的投入。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_5 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "将城乡规划、建设、管理经费纳入本级财政预算，多渠道、多形式筹集资金，加大对城乡规划、建设、管理的投入", .duty⟩
theorem rule_64ed5c446ae3_5 (e : Evidence) :
    review check_64ed5c446ae3_5 e = finding check_64ed5c446ae3_5.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_5.office check_64ed5c446ae3_5.remit = .yes :=
  seen_iff check_64ed5c446ae3_5 e
example : tests check_64ed5c446ae3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第六条（节选）　州、县（市）、乡（镇）人民政府应当结合本地区实际，建立城乡人居环境提升长效机制，建设舒适、宜居、宜业的环境，创建民族特色村镇、文明城镇、园林城镇、卫生城镇、森林城镇、节水城镇。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_6 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "结合本地区实际，建立城乡人居环境提升长效机制，建设舒适、宜居、宜业的环境，创建民族特色村镇、文明城镇、园林城镇、卫生城镇、森林城镇、节水城镇", .duty⟩
theorem rule_64ed5c446ae3_6 (e : Evidence) :
    review check_64ed5c446ae3_6 e = finding check_64ed5c446ae3_6.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_6.office check_64ed5c446ae3_6.remit = .yes :=
  seen_iff check_64ed5c446ae3_6 e
example : tests check_64ed5c446ae3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十二条（节选）　县（市）、乡（镇）人民政府应当加强城市（镇）设计和乡村风貌设计。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_12 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "加强城市（镇）设计和乡村风貌设计", .duty⟩
theorem rule_64ed5c446ae3_12 (e : Evidence) :
    review check_64ed5c446ae3_12 e = finding check_64ed5c446ae3_12.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_12.office check_64ed5c446ae3_12.remit = .yes :=
  seen_iff check_64ed5c446ae3_12 e
example : tests check_64ed5c446ae3_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十八条（节选）　州、县（市）、乡（镇）人民政府应当结合扶贫、土地整理、危房改造、新农村建设和环境整治等工作，统筹推进农村旧村庄改造和建设。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_18 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "结合扶贫、土地整理、危房改造、新农村建设和环境整治等工作，统筹推进农村旧村庄改造和建设", .duty⟩
theorem rule_64ed5c446ae3_18 (e : Evidence) :
    review check_64ed5c446ae3_18 e = finding check_64ed5c446ae3_18.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_18.office check_64ed5c446ae3_18.remit = .yes :=
  seen_iff check_64ed5c446ae3_18 e
example : tests check_64ed5c446ae3_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十九条（节选）　州、县（市）城乡规划建设行政主管部门应当根据不同地域民居特点，向村（居）民提供设施完善、功能齐全、布局合理、造型多样、具有民族特色的通用标准住宅设计图。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_19 : Rule :=
  ⟨"州、县（市）城乡规划建设行政主管部门", "根据不同地域民居特点，向村（居）民提供设施完善、功能齐全、布局合理、造型多样、具有民族特色的通用标准住宅设计图", .duty⟩
theorem rule_64ed5c446ae3_19 (e : Evidence) :
    review check_64ed5c446ae3_19 e = finding check_64ed5c446ae3_19.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_19.office check_64ed5c446ae3_19.remit = .yes :=
  seen_iff check_64ed5c446ae3_19 e
example : tests check_64ed5c446ae3_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十条（节选）　县（市）城市管理综合执法机构负责管理本行政区域内市政公用设施。
机构身份与职责记录
-/
def check_64ed5c446ae3_20 : Rule :=
  ⟨"县（市）城市管理综合执法机构", "管理本行政区域内市政公用设施", .responsible⟩
theorem rule_64ed5c446ae3_20 (e : Evidence) :
    review check_64ed5c446ae3_20 e = finding check_64ed5c446ae3_20.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_20.office check_64ed5c446ae3_20.remit = .yes :=
  seen_iff check_64ed5c446ae3_20 e
example : tests check_64ed5c446ae3_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十三条（节选）　县（市）、乡（镇）人民政府应当在保证交通安全畅通的前提下，利用有条件的城镇道路、公共场地增加公共停车泊位、停车场。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_23 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "在保证交通安全畅通的前提下，利用有条件的城镇道路、公共场地增加公共停车泊位、停车场", .duty⟩
theorem rule_64ed5c446ae3_23 (e : Evidence) :
    review check_64ed5c446ae3_23 e = finding check_64ed5c446ae3_23.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_23.office check_64ed5c446ae3_23.remit = .yes :=
  seen_iff check_64ed5c446ae3_23 e
example : tests check_64ed5c446ae3_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十五条（节选）　临街商场、门店的经营者不得超出门窗外摆摊经营、作业、展示或者堆放物品。
机构身份与禁止事项记录
-/
def check_64ed5c446ae3_25 : Rule :=
  ⟨"临街商场、门店的经营者", "超出门窗外摆摊经营、作业、展示或者堆放物品", .prohibition⟩
theorem rule_64ed5c446ae3_25 (e : Evidence) :
    review check_64ed5c446ae3_25 e = finding check_64ed5c446ae3_25.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_25.office check_64ed5c446ae3_25.remit = .yes :=
  seen_iff check_64ed5c446ae3_25 e
example : tests check_64ed5c446ae3_25 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十四条（节选）　县（市）城乡规划建设行政主管部门、乡（镇）人民政府应当合理设置城乡垃圾收集站（点）、垃圾回收装置等环境卫生设施。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_34 : Rule :=
  ⟨"县（市）城乡规划建设行政主管部门、乡（镇）人民政府", "合理设置城乡垃圾收集站（点）、垃圾回收装置等环境卫生设施", .duty⟩
theorem rule_64ed5c446ae3_34 (e : Evidence) :
    review check_64ed5c446ae3_34 e = finding check_64ed5c446ae3_34.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_34.office check_64ed5c446ae3_34.remit = .yes :=
  seen_iff check_64ed5c446ae3_34 e
example : tests check_64ed5c446ae3_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十八条（节选）　县（市）人民政府应当根据经济社会发展和民生需求，规划引导建材、车辆销售、农产品交易、社区商业服务、加工制造、废旧物品交易等专业市场（场地）建设。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_38 : Rule :=
  ⟨"县（市）人民政府", "根据经济社会发展和民生需求，规划引导建材、车辆销售、农产品交易、社区商业服务、加工制造、废旧物品交易等专业市场（场地）建设", .duty⟩
theorem rule_64ed5c446ae3_38 (e : Evidence) :
    review check_64ed5c446ae3_38 e = finding check_64ed5c446ae3_38.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_38.office check_64ed5c446ae3_38.remit = .yes :=
  seen_iff check_64ed5c446ae3_38 e
example : tests check_64ed5c446ae3_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十一条（节选）　州、县（市）人民政府应当建立完善城乡规划督察员制度。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_41 : Rule :=
  ⟨"州、县（市）人民政府", "建立完善城乡规划督察员制度", .duty⟩
theorem rule_64ed5c446ae3_41 (e : Evidence) :
    review check_64ed5c446ae3_41 e = finding check_64ed5c446ae3_41.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_41.office check_64ed5c446ae3_41.remit = .yes :=
  seen_iff check_64ed5c446ae3_41 e
example : tests check_64ed5c446ae3_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十二条（节选）　县（市）人民政府有关职能部门、乡（镇）人民政府应当建立日常巡查制度，及时制止和处置违反城乡规划、建设、管理法律、法规的行为。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_42 : Rule :=
  ⟨"县（市）人民政府有关职能部门、乡（镇）人民政府", "建立日常巡查制度，及时制止和处置违反城乡规划、建设、管理法律、法规的行为", .duty⟩
theorem rule_64ed5c446ae3_42 (e : Evidence) :
    review check_64ed5c446ae3_42 e = finding check_64ed5c446ae3_42.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_42.office check_64ed5c446ae3_42.remit = .yes :=
  seen_iff check_64ed5c446ae3_42 e
example : tests check_64ed5c446ae3_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十三条（节选）　州、县（市）人民政府应当建立数字化城市管理平台，推进智慧城市建设。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_43 : Rule :=
  ⟨"州、县（市）人民政府", "建立数字化城市管理平台，推进智慧城市建设", .duty⟩
theorem rule_64ed5c446ae3_43 (e : Evidence) :
    review check_64ed5c446ae3_43 e = finding check_64ed5c446ae3_43.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_43.office check_64ed5c446ae3_43.remit = .yes :=
  seen_iff check_64ed5c446ae3_43 e
example : tests check_64ed5c446ae3_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十四条（节选）　州、县（市）人民政府应当根据城乡发展的需要，合理配备城市管理综合执法人员和装备，保障必要的经费。
机构身份与应办事项记录
-/
def check_64ed5c446ae3_44 : Rule :=
  ⟨"州、县（市）人民政府", "根据城乡发展的需要，合理配备城市管理综合执法人员和装备，保障必要的经费", .duty⟩
theorem rule_64ed5c446ae3_44 (e : Evidence) :
    review check_64ed5c446ae3_44 e = finding check_64ed5c446ae3_44.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_44.office check_64ed5c446ae3_44.remit = .yes :=
  seen_iff check_64ed5c446ae3_44 e
example : tests check_64ed5c446ae3_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第六十条（节选）　州人民政府可以根据本条例制定具体的实施办法。
机构身份与可选事项记录
-/
def check_64ed5c446ae3_60 : Rule :=
  ⟨"州人民政府", "根据本条例制定具体的实施办法", .permission⟩
theorem rule_64ed5c446ae3_60 (e : Evidence) :
    review check_64ed5c446ae3_60 e = finding check_64ed5c446ae3_60.role true ↔ e.sameCase = true ∧
    e.identity check_64ed5c446ae3_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ed5c446ae3_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ed5c446ae3_60.office check_64ed5c446ae3_60.remit = .yes :=
  seen_iff check_64ed5c446ae3_60 e
example : tests check_64ed5c446ae3_60 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第五条（节选）　州、县（市）精神文明建设主管部门负责统筹推进本行政区域内的文明行为促进工作。
机构身份与职责记录
-/
def check_5982e5ac7c04_5 : Rule :=
  ⟨"州、县（市）精神文明建设主管部门", "统筹推进本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_5982e5ac7c04_5 (e : Evidence) :
    review check_5982e5ac7c04_5 e = finding check_5982e5ac7c04_5.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_5.office check_5982e5ac7c04_5.remit = .yes :=
  seen_iff check_5982e5ac7c04_5 e
example : tests check_5982e5ac7c04_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第六条（节选）　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_5982e5ac7c04_6 : Rule :=
  ⟨"州、县（市）人民政府", "将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，所需经费列入本级财政预算", .duty⟩
theorem rule_5982e5ac7c04_6 (e : Evidence) :
    review check_5982e5ac7c04_6 e = finding check_5982e5ac7c04_6.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_6.office check_5982e5ac7c04_6.remit = .yes :=
  seen_iff check_5982e5ac7c04_6 e
example : tests check_5982e5ac7c04_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第七条（节选）　州、县（市）人民政府有关部门、乡（镇）人民政府应当按照各自职责做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_5982e5ac7c04_7 : Rule :=
  ⟨"州、县（市）人民政府有关部门、乡（镇）人民政府", "按照各自职责做好文明行为促进工作", .duty⟩
theorem rule_5982e5ac7c04_7 (e : Evidence) :
    review check_5982e5ac7c04_7 e = finding check_5982e5ac7c04_7.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_7.office check_5982e5ac7c04_7.remit = .yes :=
  seen_iff check_5982e5ac7c04_7 e
example : tests check_5982e5ac7c04_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十四条（节选）　县（市）、乡（镇）人民政府和村（居）民委员会应当建立新时代文明实践中心（所、站），组织开展新时代文明实践服务，引导群众提高思想觉悟、道德水准和文明素养。
机构身份与应办事项记录
-/
def check_5982e5ac7c04_24 : Rule :=
  ⟨"县（市）、乡（镇）人民政府和村（居）民委员会", "建立新时代文明实践中心（所、站），组织开展新时代文明实践服务，引导群众提高思想觉悟、道德水准和文明素养", .duty⟩
theorem rule_5982e5ac7c04_24 (e : Evidence) :
    review check_5982e5ac7c04_24 e = finding check_5982e5ac7c04_24.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_24.office check_5982e5ac7c04_24.remit = .yes :=
  seen_iff check_5982e5ac7c04_24 e
example : tests check_5982e5ac7c04_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十五条（节选）　县（市）、乡（镇）人民政府有关部门应当指导、支持行业协会、村（居）民委员会、住宅小区等将文明行为规范纳入自律章程、居民公约、村规民约、业主公约。
机构身份与应办事项记录
-/
def check_5982e5ac7c04_25 : Rule :=
  ⟨"县（市）、乡（镇）人民政府有关部门", "指导、支持行业协会、村（居）民委员会、住宅小区等将文明行为规范纳入自律章程、居民公约、村规民约、业主公约", .duty⟩
theorem rule_5982e5ac7c04_25 (e : Evidence) :
    review check_5982e5ac7c04_25 e = finding check_5982e5ac7c04_25.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_25.office check_5982e5ac7c04_25.remit = .yes :=
  seen_iff check_5982e5ac7c04_25 e
example : tests check_5982e5ac7c04_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十七条（节选）　州、县（市）人民政府及其有关部门应当改善农村人居环境，保护农村自然、历史、人文风貌，健全农村公共服务体系，丰富精神文化生活，培育文明乡风，推进文明村镇建设。
机构身份与应办事项记录
-/
def check_5982e5ac7c04_27 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "改善农村人居环境，保护农村自然、历史、人文风貌，健全农村公共服务体系，丰富精神文化生活，培育文明乡风，推进文明村镇建设", .duty⟩
theorem rule_5982e5ac7c04_27 (e : Evidence) :
    review check_5982e5ac7c04_27 e = finding check_5982e5ac7c04_27.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_27.office check_5982e5ac7c04_27.remit = .yes :=
  seen_iff check_5982e5ac7c04_27 e
example : tests check_5982e5ac7c04_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十八条（节选）　州、县（市）人民政府及其有关部门可以向社会招募志愿者和文明劝导员协助做好文明行为宣传引导和不文明行为教育劝导等工作。
机构身份与可选事项记录
-/
def check_5982e5ac7c04_28 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "向社会招募志愿者和文明劝导员协助做好文明行为宣传引导和不文明行为教育劝导等工作", .permission⟩
theorem rule_5982e5ac7c04_28 (e : Evidence) :
    review check_5982e5ac7c04_28 e = finding check_5982e5ac7c04_28.role true ↔ e.sameCase = true ∧
    e.identity check_5982e5ac7c04_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5982e5ac7c04_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5982e5ac7c04_28.office check_5982e5ac7c04_28.remit = .yes :=
  seen_iff check_5982e5ac7c04_28 e
example : tests check_5982e5ac7c04_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第四条（节选）　州、县（市）人民政府应当将河湖岸线保护管理纳入国民经济和社会发展规划，所需经费列入同级财政预算。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_4 : Rule :=
  ⟨"州、县（市）人民政府", "将河湖岸线保护管理纳入国民经济和社会发展规划，所需经费列入同级财政预算", .duty⟩
theorem rule_bb2e60a752e5_4 (e : Evidence) :
    review check_bb2e60a752e5_4 e = finding check_bb2e60a752e5_4.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_4.office check_bb2e60a752e5_4.remit = .yes :=
  seen_iff check_bb2e60a752e5_4 e
example : tests check_bb2e60a752e5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第六条（节选）　州、县（市）人民政府应当建立河湖岸线保护管理协调机制，统筹协调河湖岸线保护管理中的重大事项、跨区域事项和重大违法案件查处，协同推进联合执法，具体工作由河湖长工作机构负责。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_6 : Rule :=
  ⟨"州、县（市）人民政府", "建立河湖岸线保护管理协调机制，统筹协调河湖岸线保护管理中的重大事项、跨区域事项和重大违法案件查处，协同推进联合执法，具体工作由河湖长工作机构负责", .duty⟩
theorem rule_bb2e60a752e5_6 (e : Evidence) :
    review check_bb2e60a752e5_6 e = finding check_bb2e60a752e5_6.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_6.office check_bb2e60a752e5_6.remit = .yes :=
  seen_iff check_bb2e60a752e5_6 e
example : tests check_bb2e60a752e5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第七条（节选）　州、县（市）、乡（镇）人民政府应当加强对河湖岸线保护管理法律、法规的宣传教育，引导公众自觉遵守河湖岸线保护管理的法律、法规。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_7 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "加强对河湖岸线保护管理法律、法规的宣传教育，引导公众自觉遵守河湖岸线保护管理的法律、法规", .duty⟩
theorem rule_bb2e60a752e5_7 (e : Evidence) :
    review check_bb2e60a752e5_7 e = finding check_bb2e60a752e5_7.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_7.office check_bb2e60a752e5_7.remit = .yes :=
  seen_iff check_bb2e60a752e5_7 e
example : tests check_bb2e60a752e5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十六条（节选）　州、县（市）人民政府负责建立河湖岸线管理信息系统，组织本级水行政主管部门和相关部门联动实施，对河湖岸线保护和利用状况进行信息化动态管理。
机构身份与职责记录
-/
def check_bb2e60a752e5_26 : Rule :=
  ⟨"州、县（市）人民政府", "建立河湖岸线管理信息系统，组织本级水行政主管部门和相关部门联动实施，对河湖岸线保护和利用状况进行信息化动态管理", .responsible⟩
theorem rule_bb2e60a752e5_26 (e : Evidence) :
    review check_bb2e60a752e5_26 e = finding check_bb2e60a752e5_26.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_26.office check_bb2e60a752e5_26.remit = .yes :=
  seen_iff check_bb2e60a752e5_26 e
example : tests check_bb2e60a752e5_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十七条（节选）　州、县（市）、乡（镇）人民政府及其有关部门应当依法公开河湖岸线保护、利用和管理相关信息，提高政务工作透明度，充分发挥政府信息对人民群众生产、生活和经济社会活动的服务作用。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_27 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府及其有关部门", "依法公开河湖岸线保护、利用和管理相关信息，提高政务工作透明度，充分发挥政府信息对人民群众生产、生活和经济社会活动的服务作用", .duty⟩
theorem rule_bb2e60a752e5_27 (e : Evidence) :
    review check_bb2e60a752e5_27 e = finding check_bb2e60a752e5_27.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_27.office check_bb2e60a752e5_27.remit = .yes :=
  seen_iff check_bb2e60a752e5_27 e
example : tests check_bb2e60a752e5_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十八条（节选）　州、县（市）、乡（镇）人民政府应当建立健全监督检查制度和日常巡查机制，加强对河湖岸线保护、利用和管理的检查、巡查。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_28 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "建立健全监督检查制度和日常巡查机制，加强对河湖岸线保护、利用和管理的检查、巡查", .duty⟩
theorem rule_bb2e60a752e5_28 (e : Evidence) :
    review check_bb2e60a752e5_28 e = finding check_bb2e60a752e5_28.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_28.office check_bb2e60a752e5_28.remit = .yes :=
  seen_iff check_bb2e60a752e5_28 e
example : tests check_bb2e60a752e5_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十九条（节选）　乡（镇）人民政府应当支持村（居）民委员会、村（居）民小组将河湖岸线保护管理纳入村规民约，引导村（居）民自觉保护河湖岸线生态环境，对破坏河湖岸线等违法行为进行监督和举报。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_29 : Rule :=
  ⟨"乡（镇）人民政府", "支持村（居）民委员会、村（居）民小组将河湖岸线保护管理纳入村规民约，引导村（居）民自觉保护河湖岸线生态环境，对破坏河湖岸线等违法行为进行监督和举报", .duty⟩
theorem rule_bb2e60a752e5_29 (e : Evidence) :
    review check_bb2e60a752e5_29 e = finding check_bb2e60a752e5_29.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_29.office check_bb2e60a752e5_29.remit = .yes :=
  seen_iff check_bb2e60a752e5_29 e
example : tests check_bb2e60a752e5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十条（节选）　州、县（市）人民政府应当定期向本级人民代表大会常务委员会报告本行政区域内河湖岸线保护管理工作情况。
机构身份与应办事项记录
-/
def check_bb2e60a752e5_30 : Rule :=
  ⟨"州、县（市）人民政府", "定期向本级人民代表大会常务委员会报告本行政区域内河湖岸线保护管理工作情况", .duty⟩
theorem rule_bb2e60a752e5_30 (e : Evidence) :
    review check_bb2e60a752e5_30 e = finding check_bb2e60a752e5_30.role true ↔ e.sameCase = true ∧
    e.identity check_bb2e60a752e5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb2e60a752e5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb2e60a752e5_30.office check_bb2e60a752e5_30.remit = .yes :=
  seen_iff check_bb2e60a752e5_30 e
example : tests check_bb2e60a752e5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
