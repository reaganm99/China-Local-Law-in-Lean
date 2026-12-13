import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十七条（节选）　制定机关应当在每年一月底前，将上一年度制定、修改和废止的规范性文件目录报送人大常委会。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_17 : Rule :=
  ⟨"制定机关", "在每年一月底前，将上一年度制定、修改和废止的规范性文件目录报送人大常委会", .duty⟩
theorem rule_3643bcdc3a72_17 (e : Evidence) :
    review check_3643bcdc3a72_17 e = finding check_3643bcdc3a72_17.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_17.office check_3643bcdc3a72_17.remit = .yes :=
  seen_iff check_3643bcdc3a72_17 e
example : tests check_3643bcdc3a72_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十四条（节选）　制定机关应当建立健全常态化清理工作机制，根据维护国家法制统一的原则和改革发展的需要对规范性文件进行清理。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_24 : Rule :=
  ⟨"制定机关", "建立健全常态化清理工作机制，根据维护国家法制统一的原则和改革发展的需要对规范性文件进行清理", .duty⟩
theorem rule_3643bcdc3a72_24 (e : Evidence) :
    review check_3643bcdc3a72_24 e = finding check_3643bcdc3a72_24.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_24.office check_3643bcdc3a72_24.remit = .yes :=
  seen_iff check_3643bcdc3a72_24 e
example : tests check_3643bcdc3a72_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十三条（节选）　备案审查工作机构应当自作出不予审查决定之日起十日内告知审查建议提起人，并说明理由。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_33 : Rule :=
  ⟨"备案审查工作机构", "自作出不予审查决定之日起十日内告知审查建议提起人，并说明理由", .duty⟩
theorem rule_3643bcdc3a72_33 (e : Evidence) :
    review check_3643bcdc3a72_33 e = finding check_3643bcdc3a72_33.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_33.office check_3643bcdc3a72_33.remit = .yes :=
  seen_iff check_3643bcdc3a72_33 e
example : tests check_3643bcdc3a72_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十三条（节选）　人大常委会应当定期研究和部署备案审查工作。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_43 : Rule :=
  ⟨"人大常委会", "定期研究和部署备案审查工作", .duty⟩
theorem rule_3643bcdc3a72_43 (e : Evidence) :
    review check_3643bcdc3a72_43 e = finding check_3643bcdc3a72_43.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_43.office check_3643bcdc3a72_43.remit = .yes :=
  seen_iff check_3643bcdc3a72_43 e
example : tests check_3643bcdc3a72_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十五条（节选）　人大常委会应当建立健全备案审查工作机构，配备专业人员，加强备案审查队伍建设。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_45 : Rule :=
  ⟨"人大常委会", "建立健全备案审查工作机构，配备专业人员，加强备案审查队伍建设", .duty⟩
theorem rule_3643bcdc3a72_45 (e : Evidence) :
    review check_3643bcdc3a72_45 e = finding check_3643bcdc3a72_45.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_45.office check_3643bcdc3a72_45.remit = .yes :=
  seen_iff check_3643bcdc3a72_45 e
example : tests check_3643bcdc3a72_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十六条（节选）　人大常委会应当加强备案审查工作信息化建设，推动提高备案审查工作效能。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_46 : Rule :=
  ⟨"人大常委会", "加强备案审查工作信息化建设，推动提高备案审查工作效能", .duty⟩
theorem rule_3643bcdc3a72_46 (e : Evidence) :
    review check_3643bcdc3a72_46 e = finding check_3643bcdc3a72_46.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_46.office check_3643bcdc3a72_46.remit = .yes :=
  seen_iff check_3643bcdc3a72_46 e
example : tests check_3643bcdc3a72_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十七条（节选）　制定机关应当及时做好规范性文件的入库、更新等工作。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_47 : Rule :=
  ⟨"制定机关", "及时做好规范性文件的入库、更新等工作", .duty⟩
theorem rule_3643bcdc3a72_47 (e : Evidence) :
    review check_3643bcdc3a72_47 e = finding check_3643bcdc3a72_47.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_47.office check_3643bcdc3a72_47.remit = .yes :=
  seen_iff check_3643bcdc3a72_47 e
example : tests check_3643bcdc3a72_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十八条（节选）　县级以上人民政府应当对备案审查人员培训、专家咨询论证、专项工作宣传、数字化建设等备案审查工作经费予以保障。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_48 : Rule :=
  ⟨"县级以上人民政府", "对备案审查人员培训、专家咨询论证、专项工作宣传、数字化建设等备案审查工作经费予以保障", .duty⟩
theorem rule_3643bcdc3a72_48 (e : Evidence) :
    review check_3643bcdc3a72_48 e = finding check_3643bcdc3a72_48.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_48.office check_3643bcdc3a72_48.remit = .yes :=
  seen_iff check_3643bcdc3a72_48 e
example : tests check_3643bcdc3a72_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第五十条（节选）　人大常委会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动备案审查工作高质量发展。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_50 : Rule :=
  ⟨"人大常委会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动备案审查工作高质量发展", .duty⟩
theorem rule_3643bcdc3a72_50 (e : Evidence) :
    review check_3643bcdc3a72_50 e = finding check_3643bcdc3a72_50.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_50.office check_3643bcdc3a72_50.remit = .yes :=
  seen_iff check_3643bcdc3a72_50 e
example : tests check_3643bcdc3a72_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第五十一条（节选）　人大常委会应当建立规范性文件备案审查工作督查通报制度，对制定机关报备工作定期开展监督检查，将报备率、报备及时率、报备规范率和审查意见处理等纳入监督范围。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_51 : Rule :=
  ⟨"人大常委会", "建立规范性文件备案审查工作督查通报制度，对制定机关报备工作定期开展监督检查，将报备率、报备及时率、报备规范率和审查意见处理等纳入监督范围", .duty⟩
theorem rule_3643bcdc3a72_51 (e : Evidence) :
    review check_3643bcdc3a72_51 e = finding check_3643bcdc3a72_51.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_51.office check_3643bcdc3a72_51.remit = .yes :=
  seen_iff check_3643bcdc3a72_51 e
example : tests check_3643bcdc3a72_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第五十三条（节选）　县级人大常委会应当加强对乡、镇人民代表大会备案审查工作的指导，推动乡、镇人民代表大会和人民政府完善备案审查制度。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_53 : Rule :=
  ⟨"县级人大常委会", "加强对乡、镇人民代表大会备案审查工作的指导，推动乡、镇人民代表大会和人民政府完善备案审查制度", .duty⟩
theorem rule_3643bcdc3a72_53 (e : Evidence) :
    review check_3643bcdc3a72_53 e = finding check_3643bcdc3a72_53.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_53.office check_3643bcdc3a72_53.remit = .yes :=
  seen_iff check_3643bcdc3a72_53 e
example : tests check_3643bcdc3a72_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五条（节选）　县级以上人民政府应当将固体废物污染防治工作纳入国民经济和社会发展规划，采取有效措施减少固体废物产生量、促进固体废物综合利用、降低固体废物危害性，最大限度降低固体废物填埋量。
机构身份与应办事项记录
-/
def check_81eb94a0b204_5 : Rule :=
  ⟨"县级以上人民政府", "将固体废物污染防治工作纳入国民经济和社会发展规划，采取有效措施减少固体废物产生量、促进固体废物综合利用、降低固体废物危害性，最大限度降低固体废物填埋量", .duty⟩
theorem rule_81eb94a0b204_5 (e : Evidence) :
    review check_81eb94a0b204_5 e = finding check_81eb94a0b204_5.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_5.office check_81eb94a0b204_5.remit = .yes :=
  seen_iff check_81eb94a0b204_5 e
example : tests check_81eb94a0b204_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织应当加强固体废物污染环境防治宣传教育和科学普及，增强公众固体废物污染环境防治意识。
机构身份与应办事项记录
-/
def check_81eb94a0b204_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织", "加强固体废物污染环境防治宣传教育和科学普及，增强公众固体废物污染环境防治意识", .duty⟩
theorem rule_81eb94a0b204_8 (e : Evidence) :
    review check_81eb94a0b204_8 e = finding check_81eb94a0b204_8.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_8.office check_81eb94a0b204_8.remit = .yes :=
  seen_iff check_81eb94a0b204_8 e
example : tests check_81eb94a0b204_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十条（节选）　县级以上人民政府应当将固体废物污染环境防治目标完成情况纳入对本级人民政府负有固体废物污染防治监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据。
机构身份与应办事项记录
-/
def check_81eb94a0b204_10 : Rule :=
  ⟨"县级以上人民政府", "将固体废物污染环境防治目标完成情况纳入对本级人民政府负有固体废物污染防治监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据", .duty⟩
theorem rule_81eb94a0b204_10 (e : Evidence) :
    review check_81eb94a0b204_10 e = finding check_81eb94a0b204_10.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_10.office check_81eb94a0b204_10.remit = .yes :=
  seen_iff check_81eb94a0b204_10 e
example : tests check_81eb94a0b204_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十条（节选）　县级以上人民政府应当组织建设工业固体废物集中处置等设施，支持推广减少工业固体废物产生量和降低工业固体废物危害性的生产工艺和设备，推动工业固体废物污染环境防治工作。
机构身份与应办事项记录
-/
def check_81eb94a0b204_20 : Rule :=
  ⟨"县级以上人民政府", "组织建设工业固体废物集中处置等设施，支持推广减少工业固体废物产生量和降低工业固体废物危害性的生产工艺和设备，推动工业固体废物污染环境防治工作", .duty⟩
theorem rule_81eb94a0b204_20 (e : Evidence) :
    review check_81eb94a0b204_20 e = finding check_81eb94a0b204_20.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_20.office check_81eb94a0b204_20.remit = .yes :=
  seen_iff check_81eb94a0b204_20 e
example : tests check_81eb94a0b204_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十一条（节选）　县级以上人民政府工业和信息化主管部门应当会同发展改革、生态环境等主管部门开展工业固体废物资源综合利用评价，促进工业固体废物综合利用产业规范化、绿色化、规模化发展。
机构身份与应办事项记录
-/
def check_81eb94a0b204_21 : Rule :=
  ⟨"县级以上人民政府工业和信息化主管部门", "会同发展改革、生态环境等主管部门开展工业固体废物资源综合利用评价，促进工业固体废物综合利用产业规范化、绿色化、规模化发展", .duty⟩
theorem rule_81eb94a0b204_21 (e : Evidence) :
    review check_81eb94a0b204_21 e = finding check_81eb94a0b204_21.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_21.office check_81eb94a0b204_21.remit = .yes :=
  seen_iff check_81eb94a0b204_21 e
example : tests check_81eb94a0b204_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十二条（节选）　产生工业固体废物的单位应当依法实施清洁生产审核，合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少工业固体废物的产生量，降低或者消除工业固体废物危害性。
机构身份与应办事项记录
-/
def check_81eb94a0b204_22 : Rule :=
  ⟨"产生工业固体废物的单位", "依法实施清洁生产审核，合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少工业固体废物的产生量，降低或者消除工业固体废物危害性", .duty⟩
theorem rule_81eb94a0b204_22 (e : Evidence) :
    review check_81eb94a0b204_22 e = finding check_81eb94a0b204_22.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_22.office check_81eb94a0b204_22.remit = .yes :=
  seen_iff check_81eb94a0b204_22 e
example : tests check_81eb94a0b204_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十八条（节选）　县级以上人民政府应当建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全过程分类管理系统，实现生活垃圾分类制度有效覆盖。
机构身份与应办事项记录
-/
def check_81eb94a0b204_28 : Rule :=
  ⟨"县级以上人民政府", "建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全过程分类管理系统，实现生活垃圾分类制度有效覆盖", .duty⟩
theorem rule_81eb94a0b204_28 (e : Evidence) :
    review check_81eb94a0b204_28 e = finding check_81eb94a0b204_28.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_28.office check_81eb94a0b204_28.remit = .yes :=
  seen_iff check_81eb94a0b204_28 e
example : tests check_81eb94a0b204_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十九条（节选）　各级人民政府及有关部门应当建立生产、流通、消费等领域全过程生活垃圾源头减量机制，减少生活垃圾产生量，促进资源节约和循环利用。
机构身份与应办事项记录
-/
def check_81eb94a0b204_29 : Rule :=
  ⟨"各级人民政府及有关部门", "建立生产、流通、消费等领域全过程生活垃圾源头减量机制，减少生活垃圾产生量，促进资源节约和循环利用", .duty⟩
theorem rule_81eb94a0b204_29 (e : Evidence) :
    review check_81eb94a0b204_29 e = finding check_81eb94a0b204_29.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_29.office check_81eb94a0b204_29.remit = .yes :=
  seen_iff check_81eb94a0b204_29 e
example : tests check_81eb94a0b204_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十条（节选）　县级以上人民政府应当根据本行政区域经济社会发展和生活垃圾产生、处理等情况，统筹安排建设城乡生活垃圾焚烧厂、转运站、资源化利用场所等生活垃圾收集、运输、处理设施。
机构身份与应办事项记录
-/
def check_81eb94a0b204_30 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域经济社会发展和生活垃圾产生、处理等情况，统筹安排建设城乡生活垃圾焚烧厂、转运站、资源化利用场所等生活垃圾收集、运输、处理设施", .duty⟩
theorem rule_81eb94a0b204_30 (e : Evidence) :
    review check_81eb94a0b204_30 e = finding check_81eb94a0b204_30.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_30.office check_81eb94a0b204_30.remit = .yes :=
  seen_iff check_81eb94a0b204_30 e
example : tests check_81eb94a0b204_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十四条（节选）　生活垃圾收集、运输单位不得将已经分类投放的生活垃圾混合收集、运输。
机构身份与禁止事项记录
-/
def check_81eb94a0b204_34 : Rule :=
  ⟨"生活垃圾收集、运输单位", "将已经分类投放的生活垃圾混合收集、运输", .prohibition⟩
theorem rule_81eb94a0b204_34 (e : Evidence) :
    review check_81eb94a0b204_34 e = finding check_81eb94a0b204_34.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_34.office check_81eb94a0b204_34.remit = .yes :=
  seen_iff check_81eb94a0b204_34 e
example : tests check_81eb94a0b204_34 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十七条（节选）　县级以上人民政府环境卫生主管部门负责组织开展厨余垃圾资源化、无害化处理工作。
机构身份与职责记录
-/
def check_81eb94a0b204_37 : Rule :=
  ⟨"县级以上人民政府环境卫生主管部门", "组织开展厨余垃圾资源化、无害化处理工作", .responsible⟩
theorem rule_81eb94a0b204_37 (e : Evidence) :
    review check_81eb94a0b204_37 e = finding check_81eb94a0b204_37.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_37.office check_81eb94a0b204_37.remit = .yes :=
  seen_iff check_81eb94a0b204_37 e
example : tests check_81eb94a0b204_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十八条（节选）　县级以上人民政府应当加强建筑垃圾污染环境防治，规范建筑垃圾的产生、收集、贮存、运输、利用、处置以及相关设施、场所的建设和运营等，减少建筑垃圾产生量，促进建筑垃圾综合利用。
机构身份与应办事项记录
-/
def check_81eb94a0b204_48 : Rule :=
  ⟨"县级以上人民政府", "加强建筑垃圾污染环境防治，规范建筑垃圾的产生、收集、贮存、运输、利用、处置以及相关设施、场所的建设和运营等，减少建筑垃圾产生量，促进建筑垃圾综合利用", .duty⟩
theorem rule_81eb94a0b204_48 (e : Evidence) :
    review check_81eb94a0b204_48 e = finding check_81eb94a0b204_48.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_48.office check_81eb94a0b204_48.remit = .yes :=
  seen_iff check_81eb94a0b204_48 e
example : tests check_81eb94a0b204_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十九条（节选）　县级以上人民政府环境卫生主管部门应当建立建筑垃圾综合利用体系，制定建筑垃圾综合利用产品应用激励政策，推动建筑垃圾综合利用产品的应用。
机构身份与应办事项记录
-/
def check_81eb94a0b204_49 : Rule :=
  ⟨"县级以上人民政府环境卫生主管部门", "建立建筑垃圾综合利用体系，制定建筑垃圾综合利用产品应用激励政策，推动建筑垃圾综合利用产品的应用", .duty⟩
theorem rule_81eb94a0b204_49 (e : Evidence) :
    review check_81eb94a0b204_49 e = finding check_81eb94a0b204_49.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_49.office check_81eb94a0b204_49.remit = .yes :=
  seen_iff check_81eb94a0b204_49 e
example : tests check_81eb94a0b204_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十条（节选）　工程施工单位应当编制建筑垃圾处理方案，将建筑垃圾产生时间、地点、种类、数量、处置方式等事项报所在地县级人民政府环境卫生主管部门备案。
机构身份与应办事项记录
-/
def check_81eb94a0b204_50 : Rule :=
  ⟨"工程施工单位", "编制建筑垃圾处理方案，将建筑垃圾产生时间、地点、种类、数量、处置方式等事项报所在地县级人民政府环境卫生主管部门备案", .duty⟩
theorem rule_81eb94a0b204_50 (e : Evidence) :
    review check_81eb94a0b204_50 e = finding check_81eb94a0b204_50.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_50.office check_81eb94a0b204_50.remit = .yes :=
  seen_iff check_81eb94a0b204_50 e
example : tests check_81eb94a0b204_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十一条（节选）　县级以上人民政府及其有关部门应当建立健全报废机动车、废钢铁、废铜、废铝、废塑料、废纸、废玻璃、废旧轮胎等再生资源回收和循环利用体系，落实电器电子、铅蓄电池、车用动力电池等产品的生产者责任延伸制度，引导生产企业建立逆向物流回收体系，促进资源回收利用。
机构身份与应办事项记录
-/
def check_81eb94a0b204_51 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全报废机动车、废钢铁、废铜、废铝、废塑料、废纸、废玻璃、废旧轮胎等再生资源回收和循环利用体系，落实电器电子、铅蓄电池、车用动力电池等产品的生产者责任延伸制度，引导生产企业建立逆向物流回收体系，促进资源回收利用", .duty⟩
theorem rule_81eb94a0b204_51 (e : Evidence) :
    review check_81eb94a0b204_51 e = finding check_81eb94a0b204_51.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_51.office check_81eb94a0b204_51.remit = .yes :=
  seen_iff check_81eb94a0b204_51 e
example : tests check_81eb94a0b204_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十三条（节选）　生产经营者应当严格执行国家和自治区对限制产品过度包装的标准和要求，减少包装材料的过度使用和包装性固体废物的产生。
机构身份与应办事项记录
-/
def check_81eb94a0b204_53 : Rule :=
  ⟨"生产经营者", "严格执行国家和自治区对限制产品过度包装的标准和要求，减少包装材料的过度使用和包装性固体废物的产生", .duty⟩
theorem rule_81eb94a0b204_53 (e : Evidence) :
    review check_81eb94a0b204_53 e = finding check_81eb94a0b204_53.role true ↔ e.sameCase = true ∧
    e.identity check_81eb94a0b204_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81eb94a0b204_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81eb94a0b204_53.office check_81eb94a0b204_53.remit = .yes :=
  seen_iff check_81eb94a0b204_53 e
example : tests check_81eb94a0b204_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六条（节选）　县级以上人民政府应当加强对国土空间规划工作的领导，建立健全国土空间规划工作决策机制和协同机制，研究国土空间规划工作中的重大事项，将国土空间规划所需工作经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_2621b1950e60_6 : Rule :=
  ⟨"县级以上人民政府", "加强对国土空间规划工作的领导，建立健全国土空间规划工作决策机制和协同机制，研究国土空间规划工作中的重大事项，将国土空间规划所需工作经费纳入本级财政预算", .duty⟩
theorem rule_2621b1950e60_6 (e : Evidence) :
    review check_2621b1950e60_6 e = finding check_2621b1950e60_6.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_6.office check_2621b1950e60_6.remit = .yes :=
  seen_iff check_2621b1950e60_6 e
example : tests check_2621b1950e60_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内的国土空间规划管理工作。
机构身份与职责记录
-/
def check_2621b1950e60_7 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "本行政区域内的国土空间规划管理工作", .responsible⟩
theorem rule_2621b1950e60_7 (e : Evidence) :
    review check_2621b1950e60_7 e = finding check_2621b1950e60_7.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_7.office check_2621b1950e60_7.remit = .yes :=
  seen_iff check_2621b1950e60_7 e
example : tests check_2621b1950e60_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第八条（节选）　县级以上人民政府自然资源主管部门应当将国土空间规划数据纳入国土空间基础信息平台，整合各类空间关联数据，加强国土空间规划制定、修改、实施以及监督等全过程在线管理。
机构身份与应办事项记录
-/
def check_2621b1950e60_8 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "将国土空间规划数据纳入国土空间基础信息平台，整合各类空间关联数据，加强国土空间规划制定、修改、实施以及监督等全过程在线管理", .duty⟩
theorem rule_2621b1950e60_8 (e : Evidence) :
    review check_2621b1950e60_8 e = finding check_2621b1950e60_8.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_8.office check_2621b1950e60_8.remit = .yes :=
  seen_iff check_2621b1950e60_8 e
example : tests check_2621b1950e60_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十条（节选）　各级人民政府及有关部门应当建立健全国土空间规划公众参与机制，国土空间规划的制定、修改、实施以及监督管理情况依法向社会公开，广泛听取公众意见，接受社会监督。
机构身份与应办事项记录
-/
def check_2621b1950e60_10 : Rule :=
  ⟨"各级人民政府及有关部门", "建立健全国土空间规划公众参与机制，国土空间规划的制定、修改、实施以及监督管理情况依法向社会公开，广泛听取公众意见，接受社会监督", .duty⟩
theorem rule_2621b1950e60_10 (e : Evidence) :
    review check_2621b1950e60_10 e = finding check_2621b1950e60_10.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_10.office check_2621b1950e60_10.remit = .yes :=
  seen_iff check_2621b1950e60_10 e
example : tests check_2621b1950e60_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十二条（节选）　县级以上人民政府有关部门应当根据编制国土空间规划的需要，及时提供有关基础数据和资料。
机构身份与应办事项记录
-/
def check_2621b1950e60_12 : Rule :=
  ⟨"县级以上人民政府有关部门", "根据编制国土空间规划的需要，及时提供有关基础数据和资料", .duty⟩
theorem rule_2621b1950e60_12 (e : Evidence) :
    review check_2621b1950e60_12 e = finding check_2621b1950e60_12.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_12.office check_2621b1950e60_12.remit = .yes :=
  seen_iff check_2621b1950e60_12 e
example : tests check_2621b1950e60_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十五条（节选）　国土空间规划组织编制机关应当委托具有相应资质等级的单位承担国土空间规划编制工作。
机构身份与应办事项记录
-/
def check_2621b1950e60_15 : Rule :=
  ⟨"国土空间规划组织编制机关", "委托具有相应资质等级的单位承担国土空间规划编制工作", .duty⟩
theorem rule_2621b1950e60_15 (e : Evidence) :
    review check_2621b1950e60_15 e = finding check_2621b1950e60_15.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_15.office check_2621b1950e60_15.remit = .yes :=
  seen_iff check_2621b1950e60_15 e
example : tests check_2621b1950e60_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十八条（节选）　各级人民政府应当根据经济社会发展水平，量力而行，尊重群众意愿，有计划、分步骤地组织实施国土空间规划。
机构身份与应办事项记录
-/
def check_2621b1950e60_28 : Rule :=
  ⟨"各级人民政府", "根据经济社会发展水平，量力而行，尊重群众意愿，有计划、分步骤地组织实施国土空间规划", .duty⟩
theorem rule_2621b1950e60_28 (e : Evidence) :
    review check_2621b1950e60_28 e = finding check_2621b1950e60_28.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_28.office check_2621b1950e60_28.remit = .yes :=
  seen_iff check_2621b1950e60_28 e
example : tests check_2621b1950e60_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十二条（节选）　各级人民政府应当严守耕地和永久基本农田保护红线，严格控制耕地转为非耕地，确保本行政区域内耕地数量不减少、质量不降低、生态有改善。
机构身份与应办事项记录
-/
def check_2621b1950e60_32 : Rule :=
  ⟨"各级人民政府", "严守耕地和永久基本农田保护红线，严格控制耕地转为非耕地，确保本行政区域内耕地数量不减少、质量不降低、生态有改善", .duty⟩
theorem rule_2621b1950e60_32 (e : Evidence) :
    review check_2621b1950e60_32 e = finding check_2621b1950e60_32.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_32.office check_2621b1950e60_32.remit = .yes :=
  seen_iff check_2621b1950e60_32 e
example : tests check_2621b1950e60_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十三条（节选）　各级人民政府应当坚守生态保护红线，确保生态功能不降低、性质不改变。
机构身份与应办事项记录
-/
def check_2621b1950e60_33 : Rule :=
  ⟨"各级人民政府", "坚守生态保护红线，确保生态功能不降低、性质不改变", .duty⟩
theorem rule_2621b1950e60_33 (e : Evidence) :
    review check_2621b1950e60_33 e = finding check_2621b1950e60_33.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_33.office check_2621b1950e60_33.remit = .yes :=
  seen_iff check_2621b1950e60_33 e
example : tests check_2621b1950e60_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十六条（节选）　各级人民政府应当根据国土空间规划，加强林地、草地、湿地等重要生态资源保护和管理，管控落实森林覆盖率、草原综合植被盖度、湿地保护率等指标，提升各类生态系统的质量和稳定性。
机构身份与应办事项记录
-/
def check_2621b1950e60_36 : Rule :=
  ⟨"各级人民政府", "根据国土空间规划，加强林地、草地、湿地等重要生态资源保护和管理，管控落实森林覆盖率、草原综合植被盖度、湿地保护率等指标，提升各类生态系统的质量和稳定性", .duty⟩
theorem rule_2621b1950e60_36 (e : Evidence) :
    review check_2621b1950e60_36 e = finding check_2621b1950e60_36.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_36.office check_2621b1950e60_36.remit = .yes :=
  seen_iff check_2621b1950e60_36 e
example : tests check_2621b1950e60_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十条（节选）　各级人民政府及有关部门可以按照国家和自治区规定，在国土空间规划中科学预留一定比例的留白区，严格规范留白区的管理和使用，为未来发展预留空间。
机构身份与可选事项记录
-/
def check_2621b1950e60_40 : Rule :=
  ⟨"各级人民政府及有关部门", "按照国家和自治区规定，在国土空间规划中科学预留一定比例的留白区，严格规范留白区的管理和使用，为未来发展预留空间", .permission⟩
theorem rule_2621b1950e60_40 (e : Evidence) :
    review check_2621b1950e60_40 e = finding check_2621b1950e60_40.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_40.office check_2621b1950e60_40.remit = .yes :=
  seen_iff check_2621b1950e60_40 e
example : tests check_2621b1950e60_40 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十五条（节选）　县级以上人民政府应当定期向本级人民代表大会常务委员会报告国土空间规划的实施情况，并接受监督。
机构身份与应办事项记录
-/
def check_2621b1950e60_55 : Rule :=
  ⟨"县级以上人民政府", "定期向本级人民代表大会常务委员会报告国土空间规划的实施情况，并接受监督", .duty⟩
theorem rule_2621b1950e60_55 (e : Evidence) :
    review check_2621b1950e60_55 e = finding check_2621b1950e60_55.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_55.office check_2621b1950e60_55.remit = .yes :=
  seen_iff check_2621b1950e60_55 e
example : tests check_2621b1950e60_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十七条（节选）　县级以上人民政府及其自然资源主管部门应当加强对国土空间规划制定、修改、实施情况的监督检查。
机构身份与应办事项记录
-/
def check_2621b1950e60_57 : Rule :=
  ⟨"县级以上人民政府及其自然资源主管部门", "加强对国土空间规划制定、修改、实施情况的监督检查", .duty⟩
theorem rule_2621b1950e60_57 (e : Evidence) :
    review check_2621b1950e60_57 e = finding check_2621b1950e60_57.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_57.office check_2621b1950e60_57.remit = .yes :=
  seen_iff check_2621b1950e60_57 e
example : tests check_2621b1950e60_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十八条（节选）　县级以上人民政府自然资源、农业农村、生态环境、林业和草原等部门应当强化工作协同，应用信息技术手段，推进执法监管信息共享，协同提升国土空间治理效能。
机构身份与应办事项记录
-/
def check_2621b1950e60_58 : Rule :=
  ⟨"县级以上人民政府自然资源、农业农村、生态环境、林业和草原等部门", "强化工作协同，应用信息技术手段，推进执法监管信息共享，协同提升国土空间治理效能", .duty⟩
theorem rule_2621b1950e60_58 (e : Evidence) :
    review check_2621b1950e60_58 e = finding check_2621b1950e60_58.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_58.office check_2621b1950e60_58.remit = .yes :=
  seen_iff check_2621b1950e60_58 e
example : tests check_2621b1950e60_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十九条（节选）　设区的市、县（市、区）人民政府应当统筹协调国土空间规划行政执法工作，建立和完善国土空间规划常态化监管机制、行政执法联动机制，按照分类管理、协同管控的原则，落实国土空间规划行政执法工作责任。
机构身份与应办事项记录
-/
def check_2621b1950e60_59 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "统筹协调国土空间规划行政执法工作，建立和完善国土空间规划常态化监管机制、行政执法联动机制，按照分类管理、协同管控的原则，落实国土空间规划行政执法工作责任", .duty⟩
theorem rule_2621b1950e60_59 (e : Evidence) :
    review check_2621b1950e60_59 e = finding check_2621b1950e60_59.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_59.office check_2621b1950e60_59.remit = .yes :=
  seen_iff check_2621b1950e60_59 e
example : tests check_2621b1950e60_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十二条（节选）　各级人民政府应当按照国家有关规定定期组织国土空间规划实施情况评估，将评估结果作为国土空间规划修改、实施、监督检查的重要依据。
机构身份与应办事项记录
-/
def check_2621b1950e60_62 : Rule :=
  ⟨"各级人民政府", "按照国家有关规定定期组织国土空间规划实施情况评估，将评估结果作为国土空间规划修改、实施、监督检查的重要依据", .duty⟩
theorem rule_2621b1950e60_62 (e : Evidence) :
    review check_2621b1950e60_62 e = finding check_2621b1950e60_62.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_62.office check_2621b1950e60_62.remit = .yes :=
  seen_iff check_2621b1950e60_62 e
example : tests check_2621b1950e60_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十三条（节选）　县级以上人民政府自然资源主管部门以及其他有关部门应当加强国土空间规划档案管理，对国土空间规划制定、修改以及实施情况相关资料及时归档。
机构身份与应办事项记录
-/
def check_2621b1950e60_63 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门以及其他有关部门", "加强国土空间规划档案管理，对国土空间规划制定、修改以及实施情况相关资料及时归档", .duty⟩
theorem rule_2621b1950e60_63 (e : Evidence) :
    review check_2621b1950e60_63 e = finding check_2621b1950e60_63.role true ↔ e.sameCase = true ∧
    e.identity check_2621b1950e60_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2621b1950e60_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2621b1950e60_63.office check_2621b1950e60_63.remit = .yes :=
  seen_iff check_2621b1950e60_63 e
example : tests check_2621b1950e60_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四条（节选）　各级人民政府应当加强对土地管理工作的领导，履行土地管理主体责任，科学规划、严格管理，保护和合理开发利用土地资源，制止非法占用土地和破坏土地资源的行为。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_4 : Rule :=
  ⟨"各级人民政府", "加强对土地管理工作的领导，履行土地管理主体责任，科学规划、严格管理，保护和合理开发利用土地资源，制止非法占用土地和破坏土地资源的行为", .duty⟩
theorem rule_ff1f1d0a0ad6_4 (e : Evidence) :
    review check_ff1f1d0a0ad6_4 e = finding check_ff1f1d0a0ad6_4.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_4.office check_ff1f1d0a0ad6_4.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_4 e
example : tests check_ff1f1d0a0ad6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农村宅基地改革和管理有关工作，依法做好耕地质量管理相关工作。
机构身份与职责记录
-/
def check_ff1f1d0a0ad6_5 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "本行政区域内农村宅基地改革和管理有关工作，依法做好耕地质量管理相关工作", .responsible⟩
theorem rule_ff1f1d0a0ad6_5 (e : Evidence) :
    review check_ff1f1d0a0ad6_5 e = finding check_ff1f1d0a0ad6_5.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_5.office check_ff1f1d0a0ad6_5.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_5 e
example : tests check_ff1f1d0a0ad6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第七条（节选）　各级人民政府应当按照国家和自治区有关规定组织编制国土空间规划。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_7 : Rule :=
  ⟨"各级人民政府", "按照国家和自治区有关规定组织编制国土空间规划", .duty⟩
theorem rule_ff1f1d0a0ad6_7 (e : Evidence) :
    review check_ff1f1d0a0ad6_7 e = finding check_ff1f1d0a0ad6_7.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_7.office check_ff1f1d0a0ad6_7.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_7 e
example : tests check_ff1f1d0a0ad6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第九条（节选）　各级人民政府应当加强土地利用年度计划管理，严格控制建设用地总量。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_9 : Rule :=
  ⟨"各级人民政府", "加强土地利用年度计划管理，严格控制建设用地总量", .duty⟩
theorem rule_ff1f1d0a0ad6_9 (e : Evidence) :
    review check_ff1f1d0a0ad6_9 e = finding check_ff1f1d0a0ad6_9.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_9.office check_ff1f1d0a0ad6_9.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_9 e
example : tests check_ff1f1d0a0ad6_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十一条（节选）　上级人民政府应当对下级人民政府耕地保护责任目标完成情况进行考核。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_11 : Rule :=
  ⟨"上级人民政府", "对下级人民政府耕地保护责任目标完成情况进行考核", .duty⟩
theorem rule_ff1f1d0a0ad6_11 (e : Evidence) :
    review check_ff1f1d0a0ad6_11 e = finding check_ff1f1d0a0ad6_11.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_11.office check_ff1f1d0a0ad6_11.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_11 e
example : tests check_ff1f1d0a0ad6_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十二条（节选）　县级以上人民政府应当严格执行国土空间规划和土地利用年度计划，确保本行政区域内耕地总量不减少、质量不降低。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_12 : Rule :=
  ⟨"县级以上人民政府", "严格执行国土空间规划和土地利用年度计划，确保本行政区域内耕地总量不减少、质量不降低", .duty⟩
theorem rule_ff1f1d0a0ad6_12 (e : Evidence) :
    review check_ff1f1d0a0ad6_12 e = finding check_ff1f1d0a0ad6_12.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_12.office check_ff1f1d0a0ad6_12.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_12 e
example : tests check_ff1f1d0a0ad6_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十五条（节选）　县（市、区）人民政府自然资源主管部门应当会同农业农村主管部门按照有关规定依法划定永久基本农田，将永久基本农田落实到地块，确定管护单位或者个人，并纳入国家永久基本农田数据库严格管理。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_15 : Rule :=
  ⟨"县（市、区）人民政府自然资源主管部门", "会同农业农村主管部门按照有关规定依法划定永久基本农田，将永久基本农田落实到地块，确定管护单位或者个人，并纳入国家永久基本农田数据库严格管理", .duty⟩
theorem rule_ff1f1d0a0ad6_15 (e : Evidence) :
    review check_ff1f1d0a0ad6_15 e = finding check_ff1f1d0a0ad6_15.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_15.office check_ff1f1d0a0ad6_15.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_15 e
example : tests check_ff1f1d0a0ad6_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府应当按照有关规定，将永久基本农田范围之外一定数量的优质耕地划为永久基本农田储备区，作为补划永久基本农田的后备资源。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_16 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "按照有关规定，将永久基本农田范围之外一定数量的优质耕地划为永久基本农田储备区，作为补划永久基本农田的后备资源", .duty⟩
theorem rule_ff1f1d0a0ad6_16 (e : Evidence) :
    review check_ff1f1d0a0ad6_16 e = finding check_ff1f1d0a0ad6_16.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_16.office check_ff1f1d0a0ad6_16.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_16 e
example : tests check_ff1f1d0a0ad6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十八条（节选）　县级以上人民政府应当实行耕地保护补偿制度，根据耕地保护面积、耕地质量状况、粮食播种面积、粮食产量和粮食商品率以及耕地保护任务量等因素，按照谁保护谁受益的原则，对农村集体经济组织和农户等承担耕地保护责任的主体给予补偿奖励。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_18 : Rule :=
  ⟨"县级以上人民政府", "实行耕地保护补偿制度，根据耕地保护面积、耕地质量状况、粮食播种面积、粮食产量和粮食商品率以及耕地保护任务量等因素，按照谁保护谁受益的原则，对农村集体经济组织和农户等承担耕地保护责任的主体给予补偿奖励", .duty⟩
theorem rule_ff1f1d0a0ad6_18 (e : Evidence) :
    review check_ff1f1d0a0ad6_18 e = finding check_ff1f1d0a0ad6_18.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_18.office check_ff1f1d0a0ad6_18.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_18 e
example : tests check_ff1f1d0a0ad6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十九条（节选）　各级人民政府应当采取措施，稳定粮食种植面积，预防和制止耕地非农化、非粮化，保证耕地优先用于粮食和棉、油、糖、蔬菜等农产品生产。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_19 : Rule :=
  ⟨"各级人民政府", "采取措施，稳定粮食种植面积，预防和制止耕地非农化、非粮化，保证耕地优先用于粮食和棉、油、糖、蔬菜等农产品生产", .duty⟩
theorem rule_ff1f1d0a0ad6_19 (e : Evidence) :
    review check_ff1f1d0a0ad6_19 e = finding check_ff1f1d0a0ad6_19.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_19.office check_ff1f1d0a0ad6_19.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_19 e
example : tests check_ff1f1d0a0ad6_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十条（节选）　县级以上人民政府自然资源主管部门应当会同农业农村主管部门按照国家和自治区有关规定，支持设施农业发展，加强设施农业用地管理。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_20 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "会同农业农村主管部门按照国家和自治区有关规定，支持设施农业发展，加强设施农业用地管理", .duty⟩
theorem rule_ff1f1d0a0ad6_20 (e : Evidence) :
    review check_ff1f1d0a0ad6_20 e = finding check_ff1f1d0a0ad6_20.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_20.office check_ff1f1d0a0ad6_20.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_20 e
example : tests check_ff1f1d0a0ad6_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十五条（节选）　县（市、区）人民政府应当根据国土空间规划要求，制定土地开垦和整理方案，与乡（镇）人民政府组织有关单位开展土地开垦、高标准农田建设和土地综合整治等工作，增加有效耕地面积,提高耕地质量和土地利用效率。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_25 : Rule :=
  ⟨"县（市、区）人民政府", "根据国土空间规划要求，制定土地开垦和整理方案，与乡（镇）人民政府组织有关单位开展土地开垦、高标准农田建设和土地综合整治等工作，增加有效耕地面积,提高耕地质量和土地利用效率", .duty⟩
theorem rule_ff1f1d0a0ad6_25 (e : Evidence) :
    review check_ff1f1d0a0ad6_25 e = finding check_ff1f1d0a0ad6_25.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_25.office check_ff1f1d0a0ad6_25.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_25 e
example : tests check_ff1f1d0a0ad6_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十九条（节选）　县级以上人民政府应当根据国民经济和社会发展规划、国土空间规划、城市建设发展和土地市场调控需要，合理确定未来一定时期内土地储备规模，统筹安排土地资源的收储，优先储备闲置、低效利用和未确定使用权人的存量建设用地。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_29 : Rule :=
  ⟨"县级以上人民政府", "根据国民经济和社会发展规划、国土空间规划、城市建设发展和土地市场调控需要，合理确定未来一定时期内土地储备规模，统筹安排土地资源的收储，优先储备闲置、低效利用和未确定使用权人的存量建设用地", .duty⟩
theorem rule_ff1f1d0a0ad6_29 (e : Evidence) :
    review check_ff1f1d0a0ad6_29 e = finding check_ff1f1d0a0ad6_29.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_29.office check_ff1f1d0a0ad6_29.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_29 e
example : tests check_ff1f1d0a0ad6_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十二条（节选）　县级以上人民政府应当采取措施，引导各项建设优先利用闲置和低效利用的存量建设用地。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_32 : Rule :=
  ⟨"县级以上人民政府", "采取措施，引导各项建设优先利用闲置和低效利用的存量建设用地", .duty⟩
theorem rule_ff1f1d0a0ad6_32 (e : Evidence) :
    review check_ff1f1d0a0ad6_32 e = finding check_ff1f1d0a0ad6_32.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_32.office check_ff1f1d0a0ad6_32.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_32 e
example : tests check_ff1f1d0a0ad6_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十一条（节选）　实施征收的人民政府应当根据征地补偿安置方案组织有关部门测算并落实有关费用，保证足额到位，并与拟征收土地的所有权人、使用权人签订征地补偿安置协议。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_41 : Rule :=
  ⟨"实施征收的人民政府", "根据征地补偿安置方案组织有关部门测算并落实有关费用，保证足额到位，并与拟征收土地的所有权人、使用权人签订征地补偿安置协议", .duty⟩
theorem rule_ff1f1d0a0ad6_41 (e : Evidence) :
    review check_ff1f1d0a0ad6_41 e = finding check_ff1f1d0a0ad6_41.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_41.office check_ff1f1d0a0ad6_41.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_41 e
example : tests check_ff1f1d0a0ad6_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十二条（节选）　实施征收的人民政府应当将符合条件的被征地农民纳入相应的养老等社会保障体系。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_42 : Rule :=
  ⟨"实施征收的人民政府", "将符合条件的被征地农民纳入相应的养老等社会保障体系", .duty⟩
theorem rule_ff1f1d0a0ad6_42 (e : Evidence) :
    review check_ff1f1d0a0ad6_42 e = finding check_ff1f1d0a0ad6_42.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_42.office check_ff1f1d0a0ad6_42.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_42 e
example : tests check_ff1f1d0a0ad6_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十条（节选）　设区的市、县（市）人民政府可以探索实行弹性年期、长期租赁、先租后让、租让结合的方式供应工业用地。
机构身份与可选事项记录
-/
def check_ff1f1d0a0ad6_50 : Rule :=
  ⟨"设区的市、县（市）人民政府", "探索实行弹性年期、长期租赁、先租后让、租让结合的方式供应工业用地", .permission⟩
theorem rule_ff1f1d0a0ad6_50 (e : Evidence) :
    review check_ff1f1d0a0ad6_50 e = finding check_ff1f1d0a0ad6_50.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_50.office check_ff1f1d0a0ad6_50.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_50 e
example : tests check_ff1f1d0a0ad6_50 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十五条（节选）　县级以上人民政府应当统筹并合理安排集体经营性建设用地布局和用途，依法控制集体经营性建设用地规模，促进集体经营性建设用地的节约集约利用。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_55 : Rule :=
  ⟨"县级以上人民政府", "统筹并合理安排集体经营性建设用地布局和用途，依法控制集体经营性建设用地规模，促进集体经营性建设用地的节约集约利用", .duty⟩
theorem rule_ff1f1d0a0ad6_55 (e : Evidence) :
    review check_ff1f1d0a0ad6_55 e = finding check_ff1f1d0a0ad6_55.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_55.office check_ff1f1d0a0ad6_55.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_55 e
example : tests check_ff1f1d0a0ad6_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十九条（节选）　县级以上人民政府自然资源、农业农村主管部门和乡（镇）人民政府应当按照各自职责，建立土地巡查、违法信息共享、违法案件查处和举报等制度，及时发现、依法制止和查处土地违法行为。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_59 : Rule :=
  ⟨"县级以上人民政府自然资源、农业农村主管部门和乡（镇）人民政府", "按照各自职责，建立土地巡查、违法信息共享、违法案件查处和举报等制度，及时发现、依法制止和查处土地违法行为", .duty⟩
theorem rule_ff1f1d0a0ad6_59 (e : Evidence) :
    review check_ff1f1d0a0ad6_59 e = finding check_ff1f1d0a0ad6_59.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_59.office check_ff1f1d0a0ad6_59.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_59 e
example : tests check_ff1f1d0a0ad6_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十二条（节选）　县级以上人民政府自然资源主管部门应当按照国家和自治区有关信用监管要求，加强对建设用地供应交易、土地出让合同履行、土地开发利用的监督管理，对建设用地市场重大失信行为依法实施惩戒，并依法公开相关信息。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_62 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "按照国家和自治区有关信用监管要求，加强对建设用地供应交易、土地出让合同履行、土地开发利用的监督管理，对建设用地市场重大失信行为依法实施惩戒，并依法公开相关信息", .duty⟩
theorem rule_ff1f1d0a0ad6_62 (e : Evidence) :
    review check_ff1f1d0a0ad6_62 e = finding check_ff1f1d0a0ad6_62.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_62.office check_ff1f1d0a0ad6_62.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_62 e
example : tests check_ff1f1d0a0ad6_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四条（节选）　各级人民政府应当对本行政区域土壤污染防治和安全利用负责。
机构身份与应办事项记录
-/
def check_92d345c53998_4 : Rule :=
  ⟨"各级人民政府", "对本行政区域土壤污染防治和安全利用负责", .duty⟩
theorem rule_92d345c53998_4 (e : Evidence) :
    review check_92d345c53998_4 e = finding check_92d345c53998_4.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_4.office check_92d345c53998_4.remit = .yes :=
  seen_iff check_92d345c53998_4 e
example : tests check_92d345c53998_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十条（节选）　各级人民政府及其有关部门应当加强土壤污染防治的宣传教育，鼓励开展土壤污染防治志愿服务，引导公众依法参与土壤污染防治工作。
机构身份与应办事项记录
-/
def check_92d345c53998_10 : Rule :=
  ⟨"各级人民政府及其有关部门", "加强土壤污染防治的宣传教育，鼓励开展土壤污染防治志愿服务，引导公众依法参与土壤污染防治工作", .duty⟩
theorem rule_92d345c53998_10 (e : Evidence) :
    review check_92d345c53998_10 e = finding check_92d345c53998_10.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_10.office check_92d345c53998_10.remit = .yes :=
  seen_iff check_92d345c53998_10 e
example : tests check_92d345c53998_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十五条（节选）　生态环境、自然资源主管部门应当依法加强对矿产资源开发区域土壤污染防治的监督管理，按照相关标准和总量控制的要求，严格控制可能造成土壤污染的重点污染物排放。
机构身份与应办事项记录
-/
def check_92d345c53998_25 : Rule :=
  ⟨"生态环境、自然资源主管部门", "依法加强对矿产资源开发区域土壤污染防治的监督管理，按照相关标准和总量控制的要求，严格控制可能造成土壤污染的重点污染物排放", .duty⟩
theorem rule_92d345c53998_25 (e : Evidence) :
    review check_92d345c53998_25 e = finding check_92d345c53998_25.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_25.office check_92d345c53998_25.remit = .yes :=
  seen_iff check_92d345c53998_25 e
example : tests check_92d345c53998_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十六条（节选）　各级人民政府应当加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，加大资金投入，保障设施、设备正常运行。
机构身份与应办事项记录
-/
def check_92d345c53998_26 : Rule :=
  ⟨"各级人民政府", "加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，加大资金投入，保障设施、设备正常运行", .duty⟩
theorem rule_92d345c53998_26 (e : Evidence) :
    review check_92d345c53998_26 e = finding check_92d345c53998_26.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_26.office check_92d345c53998_26.remit = .yes :=
  seen_iff check_92d345c53998_26 e
example : tests check_92d345c53998_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十二条（节选）　各级人民政府应当重点保护未污染的耕地、林地、草地、饮用水水源地和自然保护地。
机构身份与应办事项记录
-/
def check_92d345c53998_32 : Rule :=
  ⟨"各级人民政府", "重点保护未污染的耕地、林地、草地、饮用水水源地和自然保护地", .duty⟩
theorem rule_92d345c53998_32 (e : Evidence) :
    review check_92d345c53998_32 e = finding check_92d345c53998_32.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_32.office check_92d345c53998_32.remit = .yes :=
  seen_iff check_92d345c53998_32 e
example : tests check_92d345c53998_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十三条（节选）　生态环境主管部门应当会同有关部门协同推进土壤、大气、水和固体废物污染防治工作。
机构身份与应办事项记录
-/
def check_92d345c53998_33 : Rule :=
  ⟨"生态环境主管部门", "会同有关部门协同推进土壤、大气、水和固体废物污染防治工作", .duty⟩
theorem rule_92d345c53998_33 (e : Evidence) :
    review check_92d345c53998_33 e = finding check_92d345c53998_33.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_33.office check_92d345c53998_33.remit = .yes :=
  seen_iff check_92d345c53998_33 e
example : tests check_92d345c53998_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十六条（节选）　县级以上人民政府自然资源主管部门应当根据列入建设用地土壤污染风险管控和修复名录地块的环境风险，合理确定土地用途并进行规划管控。
机构身份与应办事项记录
-/
def check_92d345c53998_36 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "根据列入建设用地土壤污染风险管控和修复名录地块的环境风险，合理确定土地用途并进行规划管控", .duty⟩
theorem rule_92d345c53998_36 (e : Evidence) :
    review check_92d345c53998_36 e = finding check_92d345c53998_36.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_36.office check_92d345c53998_36.remit = .yes :=
  seen_iff check_92d345c53998_36 e
example : tests check_92d345c53998_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十四条（节选）　县级以上人民政府应当依法将符合条件的优先保护类耕地划为永久基本农田，实行严格保护，确保面积不减少，土壤环境质量不下降。
机构身份与应办事项记录
-/
def check_92d345c53998_44 : Rule :=
  ⟨"县级以上人民政府", "依法将符合条件的优先保护类耕地划为永久基本农田，实行严格保护，确保面积不减少，土壤环境质量不下降", .duty⟩
theorem rule_92d345c53998_44 (e : Evidence) :
    review check_92d345c53998_44 e = finding check_92d345c53998_44.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_44.office check_92d345c53998_44.remit = .yes :=
  seen_iff check_92d345c53998_44 e
example : tests check_92d345c53998_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十五条（节选）　县级以上人民政府农业农村、自然资源、林业草原等主管部门应当按照规定对安全利用类、严格管控类农用地采取相应的安全利用和风险管控措施。
机构身份与应办事项记录
-/
def check_92d345c53998_45 : Rule :=
  ⟨"县级以上人民政府农业农村、自然资源、林业草原等主管部门", "按照规定对安全利用类、严格管控类农用地采取相应的安全利用和风险管控措施", .duty⟩
theorem rule_92d345c53998_45 (e : Evidence) :
    review check_92d345c53998_45 e = finding check_92d345c53998_45.role true ↔ e.sameCase = true ∧
    e.identity check_92d345c53998_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92d345c53998_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92d345c53998_45.office check_92d345c53998_45.remit = .yes :=
  seen_iff check_92d345c53998_45 e
example : tests check_92d345c53998_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第五条（节选）　县级以上人民政府应当加强对储备粮管理工作的组织领导，统筹推进储备粮管理工作，协调解决重大问题，切实保障储备粮安全。
机构身份与应办事项记录
-/
def check_1fdda9137c3d_5 : Rule :=
  ⟨"县级以上人民政府", "加强对储备粮管理工作的组织领导，统筹推进储备粮管理工作，协调解决重大问题，切实保障储备粮安全", .duty⟩
theorem rule_1fdda9137c3d_5 (e : Evidence) :
    review check_1fdda9137c3d_5 e = finding check_1fdda9137c3d_5.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_5.office check_1fdda9137c3d_5.remit = .yes :=
  seen_iff check_1fdda9137c3d_5 e
example : tests check_1fdda9137c3d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第六条（节选）　县级以上人民政府粮食和储备行政管理部门负责储备粮的行政管理和行业指导，对储备粮的数量、质量和储存安全等实施监督检查。
机构身份与职责记录
-/
def check_1fdda9137c3d_6 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理部门", "储备粮的行政管理和行业指导，对储备粮的数量、质量和储存安全等实施监督检查", .responsible⟩
theorem rule_1fdda9137c3d_6 (e : Evidence) :
    review check_1fdda9137c3d_6 e = finding check_1fdda9137c3d_6.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_6.office check_1fdda9137c3d_6.remit = .yes :=
  seen_iff check_1fdda9137c3d_6 e
example : tests check_1fdda9137c3d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十一条（节选）　建立原粮储备的县级以上人民政府应当建立原粮轮换风险防范机制，防范机制具体办法由本级粮食和储备行政管理部门会同财政等有关部门制定。
机构身份与应办事项记录
-/
def check_1fdda9137c3d_31 : Rule :=
  ⟨"建立原粮储备的县级以上人民政府", "建立原粮轮换风险防范机制，防范机制具体办法由本级粮食和储备行政管理部门会同财政等有关部门制定", .duty⟩
theorem rule_1fdda9137c3d_31 (e : Evidence) :
    review check_1fdda9137c3d_31 e = finding check_1fdda9137c3d_31.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_31.office check_1fdda9137c3d_31.remit = .yes :=
  seen_iff check_1fdda9137c3d_31 e
example : tests check_1fdda9137c3d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十七条（节选）　县级以上人民政府粮食和储备行政管理、财政等部门应当按照各自职责，依法对地方储备粮管理法律、法规和政策落实情况进行监督检查。
机构身份与应办事项记录
-/
def check_1fdda9137c3d_37 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理、财政等部门", "按照各自职责，依法对地方储备粮管理法律、法规和政策落实情况进行监督检查", .duty⟩
theorem rule_1fdda9137c3d_37 (e : Evidence) :
    review check_1fdda9137c3d_37 e = finding check_1fdda9137c3d_37.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_37.office check_1fdda9137c3d_37.remit = .yes :=
  seen_iff check_1fdda9137c3d_37 e
example : tests check_1fdda9137c3d_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十九条（节选）　县级以上人民政府审计部门应当依法对储备粮政策措施落实情况及相关资金的筹集、分配、管理、使用等情况实施审计监督。
机构身份与应办事项记录
-/
def check_1fdda9137c3d_39 : Rule :=
  ⟨"县级以上人民政府审计部门", "依法对储备粮政策措施落实情况及相关资金的筹集、分配、管理、使用等情况实施审计监督", .duty⟩
theorem rule_1fdda9137c3d_39 (e : Evidence) :
    review check_1fdda9137c3d_39 e = finding check_1fdda9137c3d_39.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_39.office check_1fdda9137c3d_39.remit = .yes :=
  seen_iff check_1fdda9137c3d_39 e
example : tests check_1fdda9137c3d_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十一条（节选）　县级以上人民政府粮食和储备行政管理部门应当按照国家规定完善粮食监管信息化平台，对储备粮的数量、品种、质量、储存状况等实行动态监管。
机构身份与应办事项记录
-/
def check_1fdda9137c3d_41 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理部门", "按照国家规定完善粮食监管信息化平台，对储备粮的数量、品种、质量、储存状况等实行动态监管", .duty⟩
theorem rule_1fdda9137c3d_41 (e : Evidence) :
    review check_1fdda9137c3d_41 e = finding check_1fdda9137c3d_41.role true ↔ e.sameCase = true ∧
    e.identity check_1fdda9137c3d_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fdda9137c3d_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fdda9137c3d_41.office check_1fdda9137c3d_41.remit = .yes :=
  seen_iff check_1fdda9137c3d_41 e
example : tests check_1fdda9137c3d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四条（节选）　市、县人民政府房地产开发主管部门负责本行政区域内房地产开发经营活动的监督管理工作。
机构身份与职责记录
-/
def check_e556c6cd0450_4 : Rule :=
  ⟨"市、县人民政府房地产开发主管部门", "本行政区域内房地产开发经营活动的监督管理工作", .responsible⟩
theorem rule_e556c6cd0450_4 (e : Evidence) :
    review check_e556c6cd0450_4 e = finding check_e556c6cd0450_4.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_4.office check_e556c6cd0450_4.remit = .yes :=
  seen_iff check_e556c6cd0450_4 e
example : tests check_e556c6cd0450_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十八条（节选）　房地产开发主管部门应当按照国家有关规定，对项目资本金投入使用情况实施监督管理。
机构身份与应办事项记录
-/
def check_e556c6cd0450_18 : Rule :=
  ⟨"房地产开发主管部门", "按照国家有关规定，对项目资本金投入使用情况实施监督管理", .duty⟩
theorem rule_e556c6cd0450_18 (e : Evidence) :
    review check_e556c6cd0450_18 e = finding check_e556c6cd0450_18.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_18.office check_e556c6cd0450_18.remit = .yes :=
  seen_iff check_e556c6cd0450_18 e
example : tests check_e556c6cd0450_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十九条（节选）　房地产开发企业应当在土地使用权出让合同签订之日起十五日内，或者收到划拨土地使用权批准文件之日起十五日内，到开发项目所在地房地产开发主管部门领取房地产开发项目手册，并依法办理其他手续。
机构身份与应办事项记录
-/
def check_e556c6cd0450_19 : Rule :=
  ⟨"房地产开发企业", "在土地使用权出让合同签订之日起十五日内，或者收到划拨土地使用权批准文件之日起十五日内，到开发项目所在地房地产开发主管部门领取房地产开发项目手册，并依法办理其他手续", .duty⟩
theorem rule_e556c6cd0450_19 (e : Evidence) :
    review check_e556c6cd0450_19 e = finding check_e556c6cd0450_19.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_19.office check_e556c6cd0450_19.remit = .yes :=
  seen_iff check_e556c6cd0450_19 e
example : tests check_e556c6cd0450_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十一条（节选）　房地产开发企业应当将房地产开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并每半年向房地产开发项目所在地房地产开发主管部门报送备案。
机构身份与应办事项记录
-/
def check_e556c6cd0450_21 : Rule :=
  ⟨"房地产开发企业", "将房地产开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并每半年向房地产开发项目所在地房地产开发主管部门报送备案", .duty⟩
theorem rule_e556c6cd0450_21 (e : Evidence) :
    review check_e556c6cd0450_21 e = finding check_e556c6cd0450_21.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_21.office check_e556c6cd0450_21.remit = .yes :=
  seen_iff check_e556c6cd0450_21 e
example : tests check_e556c6cd0450_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十二条（节选）　房地产开发主管部门应当组织、指导房地产开发企业和施工单位在房地产开发项目建设中，推广使用新技术、新材料、新设备和新工艺。
机构身份与应办事项记录
-/
def check_e556c6cd0450_22 : Rule :=
  ⟨"房地产开发主管部门", "组织、指导房地产开发企业和施工单位在房地产开发项目建设中，推广使用新技术、新材料、新设备和新工艺", .duty⟩
theorem rule_e556c6cd0450_22 (e : Evidence) :
    review check_e556c6cd0450_22 e = finding check_e556c6cd0450_22.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_22.office check_e556c6cd0450_22.remit = .yes :=
  seen_iff check_e556c6cd0450_22 e
example : tests check_e556c6cd0450_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十三条（节选）　房地产开发企业应当对其开发建设的房地产开发项目的质量承担责任。
机构身份与应办事项记录
-/
def check_e556c6cd0450_23 : Rule :=
  ⟨"房地产开发企业", "对其开发建设的房地产开发项目的质量承担责任", .duty⟩
theorem rule_e556c6cd0450_23 (e : Evidence) :
    review check_e556c6cd0450_23 e = finding check_e556c6cd0450_23.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_23.office check_e556c6cd0450_23.remit = .yes :=
  seen_iff check_e556c6cd0450_23 e
example : tests check_e556c6cd0450_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十五条（节选）　房地产开发企业应当收集、整理房地产开发项目各环节的文件资料，建立、健全房地产开发项目档案，并在房地产开发项目验收合格后十五日内，向项目所在地房地产开发主管部门或者有关部门移交房地产开发项目档案。
机构身份与应办事项记录
-/
def check_e556c6cd0450_25 : Rule :=
  ⟨"房地产开发企业", "收集、整理房地产开发项目各环节的文件资料，建立、健全房地产开发项目档案，并在房地产开发项目验收合格后十五日内，向项目所在地房地产开发主管部门或者有关部门移交房地产开发项目档案", .duty⟩
theorem rule_e556c6cd0450_25 (e : Evidence) :
    review check_e556c6cd0450_25 e = finding check_e556c6cd0450_25.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_25.office check_e556c6cd0450_25.remit = .yes :=
  seen_iff check_e556c6cd0450_25 e
example : tests check_e556c6cd0450_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十七条（节选）　房地产开发企业应当按照商品房买卖合同的约定，将符合交付使用的商品房按期交付购买人。
机构身份与应办事项记录
-/
def check_e556c6cd0450_37 : Rule :=
  ⟨"房地产开发企业", "按照商品房买卖合同的约定，将符合交付使用的商品房按期交付购买人", .duty⟩
theorem rule_e556c6cd0450_37 (e : Evidence) :
    review check_e556c6cd0450_37 e = finding check_e556c6cd0450_37.role true ↔ e.sameCase = true ∧
    e.identity check_e556c6cd0450_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e556c6cd0450_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e556c6cd0450_37.office check_e556c6cd0450_37.remit = .yes :=
  seen_iff check_e556c6cd0450_37 e
example : tests check_e556c6cd0450_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三条（节选）　城市人民政府应当实行绿化领导责任制，加强城市绿化教育，提高全民绿化意识，鼓励单位和个人种植花草树木，推广先进技术，提高城市绿化的科学和艺术水平。
机构身份与应办事项记录
-/
def check_b31bf001f97b_3 : Rule :=
  ⟨"城市人民政府", "实行绿化领导责任制，加强城市绿化教育，提高全民绿化意识，鼓励单位和个人种植花草树木，推广先进技术，提高城市绿化的科学和艺术水平", .duty⟩
theorem rule_b31bf001f97b_3 (e : Evidence) :
    review check_b31bf001f97b_3 e = finding check_b31bf001f97b_3.role true ↔ e.sameCase = true ∧
    e.identity check_b31bf001f97b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b31bf001f97b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b31bf001f97b_3.office check_b31bf001f97b_3.remit = .yes :=
  seen_iff check_b31bf001f97b_3 e
example : tests check_b31bf001f97b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十七条（节选）　城市绿化行政主管部门应当对城市古树名木进行统一登记、编号、造册，设立价值说明和保护标志，并建立档案，加强养护管理。
机构身份与应办事项记录
-/
def check_b31bf001f97b_27 : Rule :=
  ⟨"城市绿化行政主管部门", "对城市古树名木进行统一登记、编号、造册，设立价值说明和保护标志，并建立档案，加强养护管理", .duty⟩
theorem rule_b31bf001f97b_27 (e : Evidence) :
    review check_b31bf001f97b_27 e = finding check_b31bf001f97b_27.role true ↔ e.sameCase = true ∧
    e.identity check_b31bf001f97b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b31bf001f97b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b31bf001f97b_27.office check_b31bf001f97b_27.remit = .yes :=
  seen_iff check_b31bf001f97b_27 e
example : tests check_b31bf001f97b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第五条（节选）　设区的市和县（市）人民政府应当将地下管线纳入国民经济和社会发展规划、城市和镇规划,统筹规划、建设和管理。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_5 : Rule :=
  ⟨"设区的市和县（市）人民政府", "将地下管线纳入国民经济和社会发展规划、城市和镇规划,统筹规划、建设和管理", .duty⟩
theorem rule_fbf0b50c0bdb_5 (e : Evidence) :
    review check_fbf0b50c0bdb_5 e = finding check_fbf0b50c0bdb_5.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_5.office check_fbf0b50c0bdb_5.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_5 e
example : tests check_fbf0b50c0bdb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十三条（节选）　地下管线综合管理部门应当组织地下管线行业主管部门编制地下管线年度建设计划。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_13 : Rule :=
  ⟨"地下管线综合管理部门", "组织地下管线行业主管部门编制地下管线年度建设计划", .duty⟩
theorem rule_fbf0b50c0bdb_13 (e : Evidence) :
    review check_fbf0b50c0bdb_13 e = finding check_fbf0b50c0bdb_13.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_13.office check_fbf0b50c0bdb_13.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_13 e
example : tests check_fbf0b50c0bdb_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十七条（节选）　地下管线工程建设、勘察、设计、施工、监理单位应当执行国家和自治区有关标准规范，并在相关报告中记录执行强制性标准的情况。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_17 : Rule :=
  ⟨"地下管线工程建设、勘察、设计、施工、监理单位", "执行国家和自治区有关标准规范，并在相关报告中记录执行强制性标准的情况", .duty⟩
theorem rule_fbf0b50c0bdb_17 (e : Evidence) :
    review check_fbf0b50c0bdb_17 e = finding check_fbf0b50c0bdb_17.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_17.office check_fbf0b50c0bdb_17.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_17 e
example : tests check_fbf0b50c0bdb_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十条（节选）　县级以上人民政府应当加大综合管廊建设投入力度。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_20 : Rule :=
  ⟨"县级以上人民政府", "加大综合管廊建设投入力度", .duty⟩
theorem rule_fbf0b50c0bdb_20 (e : Evidence) :
    review check_fbf0b50c0bdb_20 e = finding check_fbf0b50c0bdb_20.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_20.office check_fbf0b50c0bdb_20.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_20 e
example : tests check_fbf0b50c0bdb_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十一条（节选）　地下管线综合管理部门应当会同有关部门组织编制综合管廊建设专项规划，合理确定综合管廊的建设区域、建设规模、公用设施容量等事项，并为综合管廊内管线的新建、改建、扩建预留足够的空间容量。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_21 : Rule :=
  ⟨"地下管线综合管理部门", "会同有关部门组织编制综合管廊建设专项规划，合理确定综合管廊的建设区域、建设规模、公用设施容量等事项，并为综合管廊内管线的新建、改建、扩建预留足够的空间容量", .duty⟩
theorem rule_fbf0b50c0bdb_21 (e : Evidence) :
    review check_fbf0b50c0bdb_21 e = finding check_fbf0b50c0bdb_21.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_21.office check_fbf0b50c0bdb_21.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_21 e
example : tests check_fbf0b50c0bdb_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十六条（节选）　地下管线权属单位负责地下管线的安全运行和维护管理。
机构身份与职责记录
-/
def check_fbf0b50c0bdb_26 : Rule :=
  ⟨"地下管线权属单位", "地下管线的安全运行和维护管理", .responsible⟩
theorem rule_fbf0b50c0bdb_26 (e : Evidence) :
    review check_fbf0b50c0bdb_26 e = finding check_fbf0b50c0bdb_26.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_26.office check_fbf0b50c0bdb_26.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_26 e
example : tests check_fbf0b50c0bdb_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十三条（节选）　地下管线有关主管部门应当加强对地下管线工程建设质量和安全运行的监督检查，及时纠正违反规划、国家标准和规范、质量安全等方面的违法行为。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_33 : Rule :=
  ⟨"地下管线有关主管部门", "加强对地下管线工程建设质量和安全运行的监督检查，及时纠正违反规划、国家标准和规范、质量安全等方面的违法行为", .duty⟩
theorem rule_fbf0b50c0bdb_33 (e : Evidence) :
    review check_fbf0b50c0bdb_33 e = finding check_fbf0b50c0bdb_33.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_33.office check_fbf0b50c0bdb_33.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_33 e
example : tests check_fbf0b50c0bdb_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十六条（节选）　设区的市和县（市）人民政府应当组织相关部门、地下管线权属单位开展地下管线普查工作，并及时将普查成果提交城乡规划主管部门、地下管线综合管理部门和城建档案管理机构。
机构身份与应办事项记录
-/
def check_fbf0b50c0bdb_36 : Rule :=
  ⟨"设区的市和县（市）人民政府", "组织相关部门、地下管线权属单位开展地下管线普查工作，并及时将普查成果提交城乡规划主管部门、地下管线综合管理部门和城建档案管理机构", .duty⟩
theorem rule_fbf0b50c0bdb_36 (e : Evidence) :
    review check_fbf0b50c0bdb_36 e = finding check_fbf0b50c0bdb_36.role true ↔ e.sameCase = true ∧
    e.identity check_fbf0b50c0bdb_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbf0b50c0bdb_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbf0b50c0bdb_36.office check_fbf0b50c0bdb_36.remit = .yes :=
  seen_iff check_fbf0b50c0bdb_36 e
example : tests check_fbf0b50c0bdb_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三条（节选）　各级人民政府应当对本行政区域的大气环境质量负责，采取措施，控制或者逐步削减大气污染物的排放量，改善大气环境质量。
机构身份与应办事项记录
-/
def check_693667c12bda_3 : Rule :=
  ⟨"各级人民政府", "对本行政区域的大气环境质量负责，采取措施，控制或者逐步削减大气污染物的排放量，改善大气环境质量", .duty⟩
theorem rule_693667c12bda_3 (e : Evidence) :
    review check_693667c12bda_3 e = finding check_693667c12bda_3.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_3.office check_693667c12bda_3.remit = .yes :=
  seen_iff check_693667c12bda_3 e
example : tests check_693667c12bda_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第八条（节选）　设区的市人民政府应当根据自治区人民政府制定的煤炭消费总量控制方案和实施步骤，制定本级煤炭消费总量控制计划并组织实施。
机构身份与应办事项记录
-/
def check_693667c12bda_8 : Rule :=
  ⟨"设区的市人民政府", "根据自治区人民政府制定的煤炭消费总量控制方案和实施步骤，制定本级煤炭消费总量控制计划并组织实施", .duty⟩
theorem rule_693667c12bda_8 (e : Evidence) :
    review check_693667c12bda_8 e = finding check_693667c12bda_8.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_8.office check_693667c12bda_8.remit = .yes :=
  seen_iff check_693667c12bda_8 e
example : tests check_693667c12bda_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十条（节选）　各级人民政府应当加强散煤管理，加大城中村、城乡结合部等重点区域内民用散煤使用管理力度。
机构身份与应办事项记录
-/
def check_693667c12bda_10 : Rule :=
  ⟨"各级人民政府", "加强散煤管理，加大城中村、城乡结合部等重点区域内民用散煤使用管理力度", .duty⟩
theorem rule_693667c12bda_10 (e : Evidence) :
    review check_693667c12bda_10 e = finding check_693667c12bda_10.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_10.office check_693667c12bda_10.remit = .yes :=
  seen_iff check_693667c12bda_10 e
example : tests check_693667c12bda_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
