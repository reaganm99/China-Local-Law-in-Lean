import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十条（节选）　县（市）、乡（镇）人民政府应当建立监督举报制度，及时查处破坏乡村清洁的行为。
机构身份与应办事项记录
-/
def check_d069bc92b48a_10 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "建立监督举报制度，及时查处破坏乡村清洁的行为", .duty⟩
theorem rule_d069bc92b48a_10 (e : Evidence) :
    review check_d069bc92b48a_10 e = finding check_d069bc92b48a_10.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_10.office check_d069bc92b48a_10.remit = .yes :=
  seen_iff check_d069bc92b48a_10 e
example : tests check_d069bc92b48a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十四条（节选）　教育行政部门、学校应当对学生进行生态环境保护知识的宣传教育，引导学生参与乡村清洁活动。
机构身份与应办事项记录
-/
def check_d069bc92b48a_14 : Rule :=
  ⟨"教育行政部门、学校", "对学生进行生态环境保护知识的宣传教育，引导学生参与乡村清洁活动", .duty⟩
theorem rule_d069bc92b48a_14 (e : Evidence) :
    review check_d069bc92b48a_14 e = finding check_d069bc92b48a_14.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_14.office check_d069bc92b48a_14.remit = .yes :=
  seen_iff check_d069bc92b48a_14 e
example : tests check_d069bc92b48a_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十八条（节选）　县级以上人民政府农业农村行政部门应当加强农作物秸秆的综合利用和管理，推广机械化农作物秸杆还田、秸杆饲料开发、秸杆工业原料开发等新技术，提高农作物秸杆资源化利用水平。
机构身份与应办事项记录
-/
def check_d069bc92b48a_18 : Rule :=
  ⟨"县级以上人民政府农业农村行政部门", "加强农作物秸秆的综合利用和管理，推广机械化农作物秸杆还田、秸杆饲料开发、秸杆工业原料开发等新技术，提高农作物秸杆资源化利用水平", .duty⟩
theorem rule_d069bc92b48a_18 (e : Evidence) :
    review check_d069bc92b48a_18 e = finding check_d069bc92b48a_18.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_18.office check_d069bc92b48a_18.remit = .yes :=
  seen_iff check_d069bc92b48a_18 e
example : tests check_d069bc92b48a_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十九条（节选）　县（市）人民政府应当根据乡村的实际，因地制宜，制定乡村供排水规划，建设污水处理设施。
机构身份与应办事项记录
-/
def check_d069bc92b48a_19 : Rule :=
  ⟨"县（市）人民政府", "根据乡村的实际，因地制宜，制定乡村供排水规划，建设污水处理设施", .duty⟩
theorem rule_d069bc92b48a_19 (e : Evidence) :
    review check_d069bc92b48a_19 e = finding check_d069bc92b48a_19.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_19.office check_d069bc92b48a_19.remit = .yes :=
  seen_iff check_d069bc92b48a_19 e
example : tests check_d069bc92b48a_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十四条（节选）　村民委员会应当建立村庄清洁责任制，与村庄网格化管理和联户长制度相衔接。
机构身份与应办事项记录
-/
def check_d069bc92b48a_24 : Rule :=
  ⟨"村民委员会", "建立村庄清洁责任制，与村庄网格化管理和联户长制度相衔接", .duty⟩
theorem rule_d069bc92b48a_24 (e : Evidence) :
    review check_d069bc92b48a_24 e = finding check_d069bc92b48a_24.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_24.office check_d069bc92b48a_24.remit = .yes :=
  seen_iff check_d069bc92b48a_24 e
example : tests check_d069bc92b48a_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十九条（节选）　企事业单位和其他生产经营者应当采取措施防止、减少对乡村环境造成的污染，造成损害的依法承担责任。
机构身份与应办事项记录
-/
def check_d069bc92b48a_29 : Rule :=
  ⟨"企事业单位和其他生产经营者", "采取措施防止、减少对乡村环境造成的污染，造成损害的依法承担责任", .duty⟩
theorem rule_d069bc92b48a_29 (e : Evidence) :
    review check_d069bc92b48a_29 e = finding check_d069bc92b48a_29.role true ↔ e.sameCase = true ∧
    e.identity check_d069bc92b48a_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d069bc92b48a_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d069bc92b48a_29.office check_d069bc92b48a_29.remit = .yes :=
  seen_iff check_d069bc92b48a_29 e
example : tests check_d069bc92b48a_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第八条（节选）　乡镇人民政府和街道办事处应当配合有关部门，做好乡村振兴、生态保护、资源开发、环境整治、旅游秩序维护和公民文明行为教育，提升公民文明素养，营造文明和谐的旅游环境。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_8 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "配合有关部门，做好乡村振兴、生态保护、资源开发、环境整治、旅游秩序维护和公民文明行为教育，提升公民文明素养，营造文明和谐的旅游环境", .duty⟩
theorem rule_9fa4ed44f19b_8 (e : Evidence) :
    review check_9fa4ed44f19b_8 e = finding check_9fa4ed44f19b_8.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_8.office check_9fa4ed44f19b_8.remit = .yes :=
  seen_iff check_9fa4ed44f19b_8 e
example : tests check_9fa4ed44f19b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第九条（节选）　村（居）民委员会应当协助有关部门美化乡村、社区环境、旅游环境，引导教育村（居）民成为旅游宣传员和服务者。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_9 : Rule :=
  ⟨"村（居）民委员会", "协助有关部门美化乡村、社区环境、旅游环境，引导教育村（居）民成为旅游宣传员和服务者", .duty⟩
theorem rule_9fa4ed44f19b_9 (e : Evidence) :
    review check_9fa4ed44f19b_9 e = finding check_9fa4ed44f19b_9.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_9.office check_9fa4ed44f19b_9.remit = .yes :=
  seen_iff check_9fa4ed44f19b_9 e
example : tests check_9fa4ed44f19b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十条（节选）　州、地区、县(市)文化和旅游行政部门负责指导协调旅游市场开拓、旅游资源保护与开发，对旅游安全、旅游经营活动实施监督管理。
机构身份与职责记录
-/
def check_9fa4ed44f19b_10 : Rule :=
  ⟨"州、地区、县(市)文化和旅游行政部门", "指导协调旅游市场开拓、旅游资源保护与开发，对旅游安全、旅游经营活动实施监督管理", .responsible⟩
theorem rule_9fa4ed44f19b_10 (e : Evidence) :
    review check_9fa4ed44f19b_10 e = finding check_9fa4ed44f19b_10.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_10.office check_9fa4ed44f19b_10.remit = .yes :=
  seen_iff check_9fa4ed44f19b_10 e
example : tests check_9fa4ed44f19b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十一条（节选）　县(市)人民政府应当做好旅游干道建设，推进干线公路与景区公路连接以及相邻区域景区之间公路、景区道路贯通，形成旅游交通环线。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_21 : Rule :=
  ⟨"县(市)人民政府", "做好旅游干道建设，推进干线公路与景区公路连接以及相邻区域景区之间公路、景区道路贯通，形成旅游交通环线", .duty⟩
theorem rule_9fa4ed44f19b_21 (e : Evidence) :
    review check_9fa4ed44f19b_21 e = finding check_9fa4ed44f19b_21.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_21.office check_9fa4ed44f19b_21.remit = .yes :=
  seen_iff check_9fa4ed44f19b_21 e
example : tests check_9fa4ed44f19b_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十二条（节选）　县(市)人民政府应当完善景区（点）、城镇、旅游乡村饮（给）水、垃圾无害化处理、污水集中处理、充电设施、车辆停靠休息场所等服务设施，并按照有关标准建立旅游引导标识体系。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_22 : Rule :=
  ⟨"县(市)人民政府", "完善景区（点）、城镇、旅游乡村饮（给）水、垃圾无害化处理、污水集中处理、充电设施、车辆停靠休息场所等服务设施，并按照有关标准建立旅游引导标识体系", .duty⟩
theorem rule_9fa4ed44f19b_22 (e : Evidence) :
    review check_9fa4ed44f19b_22 e = finding check_9fa4ed44f19b_22.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_22.office check_9fa4ed44f19b_22.remit = .yes :=
  seen_iff check_9fa4ed44f19b_22 e
example : tests check_9fa4ed44f19b_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十五条（节选）　县(市)文化和旅游行政部门应当根据全域旅游发展规划和标准，配套建设功能齐全的旅游公共服务中心，为旅游者提供旅游信息服务。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_25 : Rule :=
  ⟨"县(市)文化和旅游行政部门", "根据全域旅游发展规划和标准，配套建设功能齐全的旅游公共服务中心，为旅游者提供旅游信息服务", .duty⟩
theorem rule_9fa4ed44f19b_25 (e : Evidence) :
    review check_9fa4ed44f19b_25 e = finding check_9fa4ed44f19b_25.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_25.office check_9fa4ed44f19b_25.remit = .yes :=
  seen_iff check_9fa4ed44f19b_25 e
example : tests check_9fa4ed44f19b_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十三条（节选）　州、地区、县(市)文化和旅游行政部门及有关部门应当加强对景区（点）、旅游通道的保护与管理。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_33 : Rule :=
  ⟨"州、地区、县(市)文化和旅游行政部门及有关部门", "加强对景区（点）、旅游通道的保护与管理", .duty⟩
theorem rule_9fa4ed44f19b_33 (e : Evidence) :
    review check_9fa4ed44f19b_33 e = finding check_9fa4ed44f19b_33.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_33.office check_9fa4ed44f19b_33.remit = .yes :=
  seen_iff check_9fa4ed44f19b_33 e
example : tests check_9fa4ed44f19b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十五条（节选）　州、地区、县(市)文化和旅游行政部门应当挖掘历史古迹、文化名城、民俗民风、民间传说中的文化元素，开发具有民族区域特色的优秀民间故事和文化旅游演艺产品。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_45 : Rule :=
  ⟨"州、地区、县(市)文化和旅游行政部门", "挖掘历史古迹、文化名城、民俗民风、民间传说中的文化元素，开发具有民族区域特色的优秀民间故事和文化旅游演艺产品", .duty⟩
theorem rule_9fa4ed44f19b_45 (e : Evidence) :
    review check_9fa4ed44f19b_45 e = finding check_9fa4ed44f19b_45.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_45.office check_9fa4ed44f19b_45.remit = .yes :=
  seen_iff check_9fa4ed44f19b_45 e
example : tests check_9fa4ed44f19b_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十条（节选）　州、地区、县(市)文化和旅游行政部门应当公布旅游投诉电话，受理旅游服务投诉，及时处理旅游纠纷。
机构身份与应办事项记录
-/
def check_9fa4ed44f19b_50 : Rule :=
  ⟨"州、地区、县(市)文化和旅游行政部门", "公布旅游投诉电话，受理旅游服务投诉，及时处理旅游纠纷", .duty⟩
theorem rule_9fa4ed44f19b_50 (e : Evidence) :
    review check_9fa4ed44f19b_50 e = finding check_9fa4ed44f19b_50.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_50.office check_9fa4ed44f19b_50.remit = .yes :=
  seen_iff check_9fa4ed44f19b_50 e
example : tests check_9fa4ed44f19b_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第四条（节选）　县级以上人民政府民族宗教事务部门负责各民族交往交流交融促进工作的综合协调、业务指导、督促检查等工作。
机构身份与职责记录
-/
def check_276688aa370e_4 : Rule :=
  ⟨"县级以上人民政府民族宗教事务部门", "各民族交往交流交融促进工作的综合协调、业务指导、督促检查等工作", .responsible⟩
theorem rule_276688aa370e_4 (e : Evidence) :
    review check_276688aa370e_4 e = finding check_276688aa370e_4.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_4.office check_276688aa370e_4.remit = .yes :=
  seen_iff check_276688aa370e_4 e
example : tests check_276688aa370e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十条（节选）　各级人民政府应当引导各族群众践行文明新风，开展移风易俗，培育构建家庭和美、邻里和睦、社会和谐的中华民族一家亲氛围。
机构身份与应办事项记录
-/
def check_276688aa370e_10 : Rule :=
  ⟨"各级人民政府", "引导各族群众践行文明新风，开展移风易俗，培育构建家庭和美、邻里和睦、社会和谐的中华民族一家亲氛围", .duty⟩
theorem rule_276688aa370e_10 (e : Evidence) :
    review check_276688aa370e_10 e = finding check_276688aa370e_10.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_10.office check_276688aa370e_10.remit = .yes :=
  seen_iff check_276688aa370e_10 e
example : tests check_276688aa370e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十二条（节选）　各级人民政府应当支持大中专院校、科研院所、学术团体等加强对促进各民族交往交流交融的学术研讨和研究，编写、出版弘扬中华民族共同体意识的作品，促进优秀文化成果转化应用。
机构身份与应办事项记录
-/
def check_276688aa370e_12 : Rule :=
  ⟨"各级人民政府", "支持大中专院校、科研院所、学术团体等加强对促进各民族交往交流交融的学术研讨和研究，编写、出版弘扬中华民族共同体意识的作品，促进优秀文化成果转化应用", .duty⟩
theorem rule_276688aa370e_12 (e : Evidence) :
    review check_276688aa370e_12 e = finding check_276688aa370e_12.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_12.office check_276688aa370e_12.remit = .yes :=
  seen_iff check_276688aa370e_12 e
example : tests check_276688aa370e_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十三条（节选）　各级人民政府应当支持爱国主义教育基地、图书馆、博物馆、文化馆（站）、档案馆、纪念馆、科技馆、青少年宫等开展彰显铸牢中华民族共同体意识的文字、图片、音视频和实物等资料的收集、整理、展示工作。
机构身份与应办事项记录
-/
def check_276688aa370e_13 : Rule :=
  ⟨"各级人民政府", "支持爱国主义教育基地、图书馆、博物馆、文化馆（站）、档案馆、纪念馆、科技馆、青少年宫等开展彰显铸牢中华民族共同体意识的文字、图片、音视频和实物等资料的收集、整理、展示工作", .duty⟩
theorem rule_276688aa370e_13 (e : Evidence) :
    review check_276688aa370e_13 e = finding check_276688aa370e_13.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_13.office check_276688aa370e_13.remit = .yes :=
  seen_iff check_276688aa370e_13 e
example : tests check_276688aa370e_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十四条（节选）　各级人民政府应当推进实施青少年“筑基”工程，组织各族青少年交流活动，建立健全城乡、学校、家庭多层次、多形式交流合作机制，广泛开展结对合作、联谊联心、济困帮扶等活动。
机构身份与应办事项记录
-/
def check_276688aa370e_14 : Rule :=
  ⟨"各级人民政府", "推进实施青少年“筑基”工程，组织各族青少年交流活动，建立健全城乡、学校、家庭多层次、多形式交流合作机制，广泛开展结对合作、联谊联心、济困帮扶等活动", .duty⟩
theorem rule_276688aa370e_14 (e : Evidence) :
    review check_276688aa370e_14 e = finding check_276688aa370e_14.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_14.office check_276688aa370e_14.remit = .yes :=
  seen_iff check_276688aa370e_14 e
example : tests check_276688aa370e_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十五条（节选）　各级人民政府应当拓展铸牢中华民族共同体意识宣传教育的网络空间，推动主流媒体平台及政务网站开设铸牢中华民族共同体意识专题专栏，开展理论阐释和政策解读。
机构身份与应办事项记录
-/
def check_276688aa370e_15 : Rule :=
  ⟨"各级人民政府", "拓展铸牢中华民族共同体意识宣传教育的网络空间，推动主流媒体平台及政务网站开设铸牢中华民族共同体意识专题专栏，开展理论阐释和政策解读", .duty⟩
theorem rule_276688aa370e_15 (e : Evidence) :
    review check_276688aa370e_15 e = finding check_276688aa370e_15.role true ↔ e.sameCase = true ∧
    e.identity check_276688aa370e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276688aa370e_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276688aa370e_15.office check_276688aa370e_15.remit = .yes :=
  seen_iff check_276688aa370e_15 e
example : tests check_276688aa370e_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十四条（节选）　民宿经营者应当自觉遵守法律法规，铸牢中华民族共同体意识，自觉践行社会主义核心价值观，遵守乡规民约，尊重当地风俗，维护旅游市场秩序，爱护环境卫生，保护地方历史文化和生态环境。
机构身份与应办事项记录
-/
def check_524ed0691548_14 : Rule :=
  ⟨"民宿经营者", "自觉遵守法律法规，铸牢中华民族共同体意识，自觉践行社会主义核心价值观，遵守乡规民约，尊重当地风俗，维护旅游市场秩序，爱护环境卫生，保护地方历史文化和生态环境", .duty⟩
theorem rule_524ed0691548_14 (e : Evidence) :
    review check_524ed0691548_14 e = finding check_524ed0691548_14.role true ↔ e.sameCase = true ∧
    e.identity check_524ed0691548_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_524ed0691548_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_524ed0691548_14.office check_524ed0691548_14.remit = .yes :=
  seen_iff check_524ed0691548_14 e
example : tests check_524ed0691548_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十六条（节选）　县级以上人民政府应当将民宿产业发展纳入旅游发展规划，与国民经济和社会发展规划、国土空间规划相协调。
机构身份与应办事项记录
-/
def check_524ed0691548_16 : Rule :=
  ⟨"县级以上人民政府", "将民宿产业发展纳入旅游发展规划，与国民经济和社会发展规划、国土空间规划相协调", .duty⟩
theorem rule_524ed0691548_16 (e : Evidence) :
    review check_524ed0691548_16 e = finding check_524ed0691548_16.role true ↔ e.sameCase = true ∧
    e.identity check_524ed0691548_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_524ed0691548_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_524ed0691548_16.office check_524ed0691548_16.remit = .yes :=
  seen_iff check_524ed0691548_16 e
example : tests check_524ed0691548_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十条（节选）　县级以上人民政府应当根据实际情况安排资金，支持和鼓励在民宿聚集地开展品牌创建，推动打造特色鲜明的主题民宿，发展专业化、社会化的民宿外包服务企业，为民宿产业发展提供更多优质服务，引导民宿产业形成集群化、特色化、智慧化的高质量发展格局。
机构身份与应办事项记录
-/
def check_524ed0691548_20 : Rule :=
  ⟨"县级以上人民政府", "根据实际情况安排资金，支持和鼓励在民宿聚集地开展品牌创建，推动打造特色鲜明的主题民宿，发展专业化、社会化的民宿外包服务企业，为民宿产业发展提供更多优质服务，引导民宿产业形成集群化、特色化、智慧化的高质量发展格局", .duty⟩
theorem rule_524ed0691548_20 (e : Evidence) :
    review check_524ed0691548_20 e = finding check_524ed0691548_20.role true ↔ e.sameCase = true ∧
    e.identity check_524ed0691548_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_524ed0691548_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_524ed0691548_20.office check_524ed0691548_20.remit = .yes :=
  seen_iff check_524ed0691548_20 e
example : tests check_524ed0691548_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十一条（节选）　县级以上人民政府应当建立并完善矛盾纠纷多元调处化解机制，协调和督促相关部门及行业协会依法及时化解民宿经营中发生的矛盾纠纷。
机构身份与应办事项记录
-/
def check_524ed0691548_21 : Rule :=
  ⟨"县级以上人民政府", "建立并完善矛盾纠纷多元调处化解机制，协调和督促相关部门及行业协会依法及时化解民宿经营中发生的矛盾纠纷", .duty⟩
theorem rule_524ed0691548_21 (e : Evidence) :
    review check_524ed0691548_21 e = finding check_524ed0691548_21.role true ↔ e.sameCase = true ∧
    e.identity check_524ed0691548_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_524ed0691548_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_524ed0691548_21.office check_524ed0691548_21.remit = .yes :=
  seen_iff check_524ed0691548_21 e
example : tests check_524ed0691548_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处负责组织实施辖区内的绿化工作。
机构身份与职责记录
-/
def check_8b92641bdabe_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "组织实施辖区内的绿化工作", .responsible⟩
theorem rule_8b92641bdabe_4 (e : Evidence) :
    review check_8b92641bdabe_4 e = finding check_8b92641bdabe_4.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_4.office check_8b92641bdabe_4.remit = .yes :=
  seen_iff check_8b92641bdabe_4 e
example : tests check_8b92641bdabe_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第六条（节选）　各级人民政府应当加大国土绿化和义务植树宣传，普及绿化知识，引导全社会参与绿化建设和保护。
机构身份与应办事项记录
-/
def check_8b92641bdabe_6 : Rule :=
  ⟨"各级人民政府", "加大国土绿化和义务植树宣传，普及绿化知识，引导全社会参与绿化建设和保护", .duty⟩
theorem rule_8b92641bdabe_6 (e : Evidence) :
    review check_8b92641bdabe_6 e = finding check_8b92641bdabe_6.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_6.office check_8b92641bdabe_6.remit = .yes :=
  seen_iff check_8b92641bdabe_6 e
example : tests check_8b92641bdabe_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第七条（节选）　各级人民政府应当鼓励和支持城乡绿化的科学研究，推广先进技术和方法的应用，提高绿化能力。
机构身份与应办事项记录
-/
def check_8b92641bdabe_7 : Rule :=
  ⟨"各级人民政府", "鼓励和支持城乡绿化的科学研究，推广先进技术和方法的应用，提高绿化能力", .duty⟩
theorem rule_8b92641bdabe_7 (e : Evidence) :
    review check_8b92641bdabe_7 e = finding check_8b92641bdabe_7.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_7.office check_8b92641bdabe_7.remit = .yes :=
  seen_iff check_8b92641bdabe_7 e
example : tests check_8b92641bdabe_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第八条（节选）　城市绿化、林业和草原、自然资源主管部门应当设置投诉举报电话，及时处理投诉与举报。
机构身份与应办事项记录
-/
def check_8b92641bdabe_8 : Rule :=
  ⟨"城市绿化、林业和草原、自然资源主管部门", "设置投诉举报电话，及时处理投诉与举报", .duty⟩
theorem rule_8b92641bdabe_8 (e : Evidence) :
    review check_8b92641bdabe_8 e = finding check_8b92641bdabe_8.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_8.office check_8b92641bdabe_8.remit = .yes :=
  seen_iff check_8b92641bdabe_8 e
example : tests check_8b92641bdabe_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十二条（节选）　县（市）住房与城乡建设、水利主管部门应当推行节水灌溉技术，根据城乡绿化用水需求，规划城市绿化用水管网和乡、村绿化用水设施建设。
机构身份与应办事项记录
-/
def check_8b92641bdabe_12 : Rule :=
  ⟨"县（市）住房与城乡建设、水利主管部门", "推行节水灌溉技术，根据城乡绿化用水需求，规划城市绿化用水管网和乡、村绿化用水设施建设", .duty⟩
theorem rule_8b92641bdabe_12 (e : Evidence) :
    review check_8b92641bdabe_12 e = finding check_8b92641bdabe_12.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_12.office check_8b92641bdabe_12.remit = .yes :=
  seen_iff check_8b92641bdabe_12 e
example : tests check_8b92641bdabe_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十二条（节选）　绿化养护管理责任单位应当建立绿地保护与管理制度，明确养护管理责任。
机构身份与应办事项记录
-/
def check_8b92641bdabe_22 : Rule :=
  ⟨"绿化养护管理责任单位", "建立绿地保护与管理制度，明确养护管理责任", .duty⟩
theorem rule_8b92641bdabe_22 (e : Evidence) :
    review check_8b92641bdabe_22 e = finding check_8b92641bdabe_22.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_22.office check_8b92641bdabe_22.remit = .yes :=
  seen_iff check_8b92641bdabe_22 e
example : tests check_8b92641bdabe_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十条（节选）　城市绿化、林业和草原或者自然资源主管部门应当对古树名木进行调查、鉴定、定级、编号，并建立档案、设立标志，落实管护责任。
机构身份与应办事项记录
-/
def check_8b92641bdabe_30 : Rule :=
  ⟨"城市绿化、林业和草原或者自然资源主管部门", "对古树名木进行调查、鉴定、定级、编号，并建立档案、设立标志，落实管护责任", .duty⟩
theorem rule_8b92641bdabe_30 (e : Evidence) :
    review check_8b92641bdabe_30 e = finding check_8b92641bdabe_30.role true ↔ e.sameCase = true ∧
    e.identity check_8b92641bdabe_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b92641bdabe_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b92641bdabe_30.office check_8b92641bdabe_30.remit = .yes :=
  seen_iff check_8b92641bdabe_30 e
example : tests check_8b92641bdabe_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第五条（节选）　野生果林所在地乡（镇）人民政府应当配合有关部门做好相关工作，引导或者指导村民委员会将野生果林保护纳入村规民约，保护和合理利用野生果林资源。
机构身份与应办事项记录
-/
def check_11aac358acc0_5 : Rule :=
  ⟨"野生果林所在地乡（镇）人民政府", "配合有关部门做好相关工作，引导或者指导村民委员会将野生果林保护纳入村规民约，保护和合理利用野生果林资源", .duty⟩
theorem rule_11aac358acc0_5 (e : Evidence) :
    review check_11aac358acc0_5 e = finding check_11aac358acc0_5.role true ↔ e.sameCase = true ∧
    e.identity check_11aac358acc0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11aac358acc0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11aac358acc0_5.office check_11aac358acc0_5.remit = .yes :=
  seen_iff check_11aac358acc0_5 e
example : tests check_11aac358acc0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第七条（节选）　县（市）人民政府应当根据调查结果，及时对本辖区野生果林资源保护工作成效进行分析研究，制定保护措施调整方案并组织实施。
机构身份与应办事项记录
-/
def check_11aac358acc0_7 : Rule :=
  ⟨"县（市）人民政府", "根据调查结果，及时对本辖区野生果林资源保护工作成效进行分析研究，制定保护措施调整方案并组织实施", .duty⟩
theorem rule_11aac358acc0_7 (e : Evidence) :
    review check_11aac358acc0_7 e = finding check_11aac358acc0_7.role true ↔ e.sameCase = true ∧
    e.identity check_11aac358acc0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11aac358acc0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11aac358acc0_7.office check_11aac358acc0_7.remit = .yes :=
  seen_iff check_11aac358acc0_7 e
example : tests check_11aac358acc0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第五条（节选）　生态环境主管部门负责饮用水水源污染防治监督管理工作，对影响饮用水水源水质的风险源、污染源依法进行处理。
机构身份与职责记录
-/
def check_89277aa35227_5 : Rule :=
  ⟨"生态环境主管部门", "饮用水水源污染防治监督管理工作，对影响饮用水水源水质的风险源、污染源依法进行处理", .responsible⟩
theorem rule_89277aa35227_5 (e : Evidence) :
    review check_89277aa35227_5 e = finding check_89277aa35227_5.role true ↔ e.sameCase = true ∧
    e.identity check_89277aa35227_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89277aa35227_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89277aa35227_5.office check_89277aa35227_5.remit = .yes :=
  seen_iff check_89277aa35227_5 e
example : tests check_89277aa35227_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十九条（节选）　各级人民政府、有关部门应当组织开展饮用水水源保护宣传教育，提高全民参与饮用水水源保护的意识，弘扬爱水护水节水的中华民族传统美德。
机构身份与应办事项记录
-/
def check_89277aa35227_19 : Rule :=
  ⟨"各级人民政府、有关部门", "组织开展饮用水水源保护宣传教育，提高全民参与饮用水水源保护的意识，弘扬爱水护水节水的中华民族传统美德", .duty⟩
theorem rule_89277aa35227_19 (e : Evidence) :
    review check_89277aa35227_19 e = finding check_89277aa35227_19.role true ↔ e.sameCase = true ∧
    e.identity check_89277aa35227_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89277aa35227_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89277aa35227_19.office check_89277aa35227_19.remit = .yes :=
  seen_iff check_89277aa35227_19 e
example : tests check_89277aa35227_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四条（节选）　村（居）民委员会应当配合做好本区域内生态环境保护工作。
机构身份与应办事项记录
-/
def check_b9019dab9155_4 : Rule :=
  ⟨"村（居）民委员会", "配合做好本区域内生态环境保护工作", .duty⟩
theorem rule_b9019dab9155_4 (e : Evidence) :
    review check_b9019dab9155_4 e = finding check_b9019dab9155_4.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_4.office check_b9019dab9155_4.remit = .yes :=
  seen_iff check_b9019dab9155_4 e
example : tests check_b9019dab9155_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十四条（节选）　河谷内的各级人民政府应当按河湖级别和所在地建立区域与流域相结合的层级“河湖长制”管理体系。
机构身份与应办事项记录
-/
def check_b9019dab9155_14 : Rule :=
  ⟨"河谷内的各级人民政府", "按河湖级别和所在地建立区域与流域相结合的层级“河湖长制”管理体系", .duty⟩
theorem rule_b9019dab9155_14 (e : Evidence) :
    review check_b9019dab9155_14 e = finding check_b9019dab9155_14.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_14.office check_b9019dab9155_14.remit = .yes :=
  seen_iff check_b9019dab9155_14 e
example : tests check_b9019dab9155_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十八条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）及其有关主管部门应当加强森林、草原、湿地的保护和管理，发挥森林、草原、湿地在维护生态平衡、涵养水源、净化环境、调节空气、水土保持、防沙固土等方面的功能。
机构身份与应办事项记录
-/
def check_b9019dab9155_18 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）及其有关主管部门", "加强森林、草原、湿地的保护和管理，发挥森林、草原、湿地在维护生态平衡、涵养水源、净化环境、调节空气、水土保持、防沙固土等方面的功能", .duty⟩
theorem rule_b9019dab9155_18 (e : Evidence) :
    review check_b9019dab9155_18 e = finding check_b9019dab9155_18.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_18.office check_b9019dab9155_18.remit = .yes :=
  seen_iff check_b9019dab9155_18 e
example : tests check_b9019dab9155_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）及其有关主管部门应当加强农牧业生态公共设施建设和秸秆利用技术研究，对农牧业生产废弃物和生活废弃垃圾进行无害化、减量化和资源化处理，推广秸秆的综合利用。
机构身份与应办事项记录
-/
def check_b9019dab9155_30 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）及其有关主管部门", "加强农牧业生态公共设施建设和秸秆利用技术研究，对农牧业生产废弃物和生活废弃垃圾进行无害化、减量化和资源化处理，推广秸秆的综合利用", .duty⟩
theorem rule_b9019dab9155_30 (e : Evidence) :
    review check_b9019dab9155_30 e = finding check_b9019dab9155_30.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_30.office check_b9019dab9155_30.remit = .yes :=
  seen_iff check_b9019dab9155_30 e
example : tests check_b9019dab9155_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十六条（节选）　河谷内各类工业企业应当通过技术改造和技术创新，降低资源消耗，减少废物产生和排放，提高工业废物利用率和资源化水平。
机构身份与应办事项记录
-/
def check_b9019dab9155_36 : Rule :=
  ⟨"河谷内各类工业企业", "通过技术改造和技术创新，降低资源消耗，减少废物产生和排放，提高工业废物利用率和资源化水平", .duty⟩
theorem rule_b9019dab9155_36 (e : Evidence) :
    review check_b9019dab9155_36 e = finding check_b9019dab9155_36.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_36.office check_b9019dab9155_36.remit = .yes :=
  seen_iff check_b9019dab9155_36 e
example : tests check_b9019dab9155_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十七条（节选）　新引进的工业企业应当按照规定进入工业园区集中建设。
机构身份与应办事项记录
-/
def check_b9019dab9155_37 : Rule :=
  ⟨"新引进的工业企业", "按照规定进入工业园区集中建设", .duty⟩
theorem rule_b9019dab9155_37 (e : Evidence) :
    review check_b9019dab9155_37 e = finding check_b9019dab9155_37.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_37.office check_b9019dab9155_37.remit = .yes :=
  seen_iff check_b9019dab9155_37 e
example : tests check_b9019dab9155_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十二条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）文化旅游主管部门负责统筹协调辖区旅游资源的保护、开发、利用和整合。
机构身份与职责记录
-/
def check_b9019dab9155_52 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）文化旅游主管部门", "统筹协调辖区旅游资源的保护、开发、利用和整合", .responsible⟩
theorem rule_b9019dab9155_52 (e : Evidence) :
    review check_b9019dab9155_52 e = finding check_b9019dab9155_52.role true ↔ e.sameCase = true ∧
    e.identity check_b9019dab9155_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9019dab9155_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9019dab9155_52.office check_b9019dab9155_52.remit = .yes :=
  seen_iff check_b9019dab9155_52 e
example : tests check_b9019dab9155_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第四条（节选）　塔城地区行署、库鲁斯台草原所在地的县（市）人民政府应当将草原保护和利用纳入本级国民经济和社会发展规划，加强保护、建设和合理利用草原的宣传教育。
机构身份与应办事项记录
-/
def check_29e59cab8284_4 : Rule :=
  ⟨"塔城地区行署、库鲁斯台草原所在地的县（市）人民政府", "将草原保护和利用纳入本级国民经济和社会发展规划，加强保护、建设和合理利用草原的宣传教育", .duty⟩
theorem rule_29e59cab8284_4 (e : Evidence) :
    review check_29e59cab8284_4 e = finding check_29e59cab8284_4.role true ↔ e.sameCase = true ∧
    e.identity check_29e59cab8284_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29e59cab8284_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29e59cab8284_4.office check_29e59cab8284_4.remit = .yes :=
  seen_iff check_29e59cab8284_4 e
example : tests check_29e59cab8284_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十条（节选）　塔城地区、库鲁斯台草原所在地县（市）林业和草原主管部门应当按照国家和自治区草原载畜量标准，定期核定载畜量。
机构身份与应办事项记录
-/
def check_29e59cab8284_10 : Rule :=
  ⟨"塔城地区、库鲁斯台草原所在地县（市）林业和草原主管部门", "按照国家和自治区草原载畜量标准，定期核定载畜量", .duty⟩
theorem rule_29e59cab8284_10 (e : Evidence) :
    review check_29e59cab8284_10 e = finding check_29e59cab8284_10.role true ↔ e.sameCase = true ∧
    e.identity check_29e59cab8284_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29e59cab8284_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29e59cab8284_10.office check_29e59cab8284_10.remit = .yes :=
  seen_iff check_29e59cab8284_10 e
example : tests check_29e59cab8284_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十二条（节选）　塔城地区水行政主管部门应当编制库鲁斯台草原水土保持规划，涵养水源，防治土壤沙化、碱化、盐渍化，并督促落实。
机构身份与应办事项记录
-/
def check_29e59cab8284_12 : Rule :=
  ⟨"塔城地区水行政主管部门", "编制库鲁斯台草原水土保持规划，涵养水源，防治土壤沙化、碱化、盐渍化，并督促落实", .duty⟩
theorem rule_29e59cab8284_12 (e : Evidence) :
    review check_29e59cab8284_12 e = finding check_29e59cab8284_12.role true ↔ e.sameCase = true ∧
    e.identity check_29e59cab8284_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29e59cab8284_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29e59cab8284_12.office check_29e59cab8284_12.remit = .yes :=
  seen_iff check_29e59cab8284_12 e
example : tests check_29e59cab8284_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十七条（节选）　塔城地区、库鲁斯台草原所在地县（市）林业和草原主管部门应当研究、推广林木生态恢复先进技术，对天然林、人工林采取封育、定期抚育等措施，实施生态恢复。
机构身份与应办事项记录
-/
def check_29e59cab8284_17 : Rule :=
  ⟨"塔城地区、库鲁斯台草原所在地县（市）林业和草原主管部门", "研究、推广林木生态恢复先进技术，对天然林、人工林采取封育、定期抚育等措施，实施生态恢复", .duty⟩
theorem rule_29e59cab8284_17 (e : Evidence) :
    review check_29e59cab8284_17 e = finding check_29e59cab8284_17.role true ↔ e.sameCase = true ∧
    e.identity check_29e59cab8284_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29e59cab8284_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29e59cab8284_17.office check_29e59cab8284_17.remit = .yes :=
  seen_iff check_29e59cab8284_17 e
example : tests check_29e59cab8284_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十八条（节选）　塔城地区、库鲁斯台草原所在地县（市）文化和旅游主管部门应当向社会公开库鲁斯台草原的旅游景区（点）和旅游路线。
机构身份与应办事项记录
-/
def check_29e59cab8284_18 : Rule :=
  ⟨"塔城地区、库鲁斯台草原所在地县（市）文化和旅游主管部门", "向社会公开库鲁斯台草原的旅游景区（点）和旅游路线", .duty⟩
theorem rule_29e59cab8284_18 (e : Evidence) :
    review check_29e59cab8284_18 e = finding check_29e59cab8284_18.role true ↔ e.sameCase = true ∧
    e.identity check_29e59cab8284_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29e59cab8284_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29e59cab8284_18.office check_29e59cab8284_18.remit = .yes :=
  seen_iff check_29e59cab8284_18 e
example : tests check_29e59cab8284_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
