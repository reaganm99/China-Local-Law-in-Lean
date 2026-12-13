import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十三条（节选）　文物收藏单位应当建立和落实文物安全责任制度。
机构身份与应办事项记录
-/
def check_c16c85cf3155_23 : Rule :=
  ⟨"文物收藏单位", "建立和落实文物安全责任制度", .duty⟩
theorem rule_c16c85cf3155_23 (e : Evidence) :
    review check_c16c85cf3155_23 e = finding check_c16c85cf3155_23.role true ↔ e.sameCase = true ∧
    e.identity check_c16c85cf3155_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c16c85cf3155_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c16c85cf3155_23.office check_c16c85cf3155_23.remit = .yes :=
  seen_iff check_c16c85cf3155_23 e
example : tests check_c16c85cf3155_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十五条（节选）　博物馆、图书馆和其他文物收藏单位应当建立总账、分类账、卡片和档案，并建立馆藏文物核查制度，对馆藏文物定期进行检查。
机构身份与应办事项记录
-/
def check_c16c85cf3155_25 : Rule :=
  ⟨"博物馆、图书馆和其他文物收藏单位", "建立总账、分类账、卡片和档案，并建立馆藏文物核查制度，对馆藏文物定期进行检查", .duty⟩
theorem rule_c16c85cf3155_25 (e : Evidence) :
    review check_c16c85cf3155_25 e = finding check_c16c85cf3155_25.role true ↔ e.sameCase = true ∧
    e.identity check_c16c85cf3155_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c16c85cf3155_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c16c85cf3155_25.office check_c16c85cf3155_25.remit = .yes :=
  seen_iff check_c16c85cf3155_25 e
example : tests check_c16c85cf3155_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十七条（节选）　国有文物收藏单位应当将其收藏的文物或者图片资料向社会开放。
机构身份与应办事项记录
-/
def check_c16c85cf3155_27 : Rule :=
  ⟨"国有文物收藏单位", "将其收藏的文物或者图片资料向社会开放", .duty⟩
theorem rule_c16c85cf3155_27 (e : Evidence) :
    review check_c16c85cf3155_27 e = finding check_c16c85cf3155_27.role true ↔ e.sameCase = true ∧
    e.identity check_c16c85cf3155_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c16c85cf3155_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c16c85cf3155_27.office check_c16c85cf3155_27.remit = .yes :=
  seen_iff check_c16c85cf3155_27 e
example : tests check_c16c85cf3155_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二条（节选）　县级以上人民政府应当将未成年人保护工作纳入国民经济和社会发展规划，建立健全政府负责、部门联动、家校尽责、社会协同、公众参与的未成年人保护机制，完善未成年人保护政策措施，并将未成年人保护工作所需经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_8c3e7e9b926d_2 : Rule :=
  ⟨"县级以上人民政府", "将未成年人保护工作纳入国民经济和社会发展规划，建立健全政府负责、部门联动、家校尽责、社会协同、公众参与的未成年人保护机制，完善未成年人保护政策措施，并将未成年人保护工作所需经费纳入本级财政预算", .duty⟩
theorem rule_8c3e7e9b926d_2 (e : Evidence) :
    review check_8c3e7e9b926d_2 e = finding check_8c3e7e9b926d_2.role true ↔ e.sameCase = true ∧
    e.identity check_8c3e7e9b926d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c3e7e9b926d_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c3e7e9b926d_2.office check_8c3e7e9b926d_2.remit = .yes :=
  seen_iff check_8c3e7e9b926d_2 e
example : tests check_8c3e7e9b926d_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当设立未成年人保护工作站或者指定专门人员，及时办理未成年人相关事务，开展法治宣传、政策咨询、家庭教育指导等工作，支持、指导村（居）民委员会设置专人专岗，做好未成年人保护工作。
机构身份与应办事项记录
-/
def check_8c3e7e9b926d_3 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "设立未成年人保护工作站或者指定专门人员，及时办理未成年人相关事务，开展法治宣传、政策咨询、家庭教育指导等工作，支持、指导村（居）民委员会设置专人专岗，做好未成年人保护工作", .duty⟩
theorem rule_8c3e7e9b926d_3 (e : Evidence) :
    review check_8c3e7e9b926d_3 e = finding check_8c3e7e9b926d_3.role true ↔ e.sameCase = true ∧
    e.identity check_8c3e7e9b926d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c3e7e9b926d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c3e7e9b926d_3.office check_8c3e7e9b926d_3.remit = .yes :=
  seen_iff check_8c3e7e9b926d_3 e
example : tests check_8c3e7e9b926d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第七条（节选）　未成年人的父母或者其他监护人、学校应当采取科学方式预防和干预未成年人沉迷网络。
机构身份与应办事项记录
-/
def check_8c3e7e9b926d_7 : Rule :=
  ⟨"未成年人的父母或者其他监护人、学校", "采取科学方式预防和干预未成年人沉迷网络", .duty⟩
theorem rule_8c3e7e9b926d_7 (e : Evidence) :
    review check_8c3e7e9b926d_7 e = finding check_8c3e7e9b926d_7.role true ↔ e.sameCase = true ∧
    e.identity check_8c3e7e9b926d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c3e7e9b926d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c3e7e9b926d_7.office check_8c3e7e9b926d_7.remit = .yes :=
  seen_iff check_8c3e7e9b926d_7 e
example : tests check_8c3e7e9b926d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十条（节选）　乡镇人民政府、街道办事处、县级人民政府教育行政部门、学校应当采取措施，共同做好辍学学生复学工作。
机构身份与应办事项记录
-/
def check_8c3e7e9b926d_10 : Rule :=
  ⟨"乡镇人民政府、街道办事处、县级人民政府教育行政部门、学校", "采取措施，共同做好辍学学生复学工作", .duty⟩
theorem rule_8c3e7e9b926d_10 (e : Evidence) :
    review check_8c3e7e9b926d_10 e = finding check_8c3e7e9b926d_10.role true ↔ e.sameCase = true ∧
    e.identity check_8c3e7e9b926d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c3e7e9b926d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c3e7e9b926d_10.office check_8c3e7e9b926d_10.remit = .yes :=
  seen_iff check_8c3e7e9b926d_10 e
example : tests check_8c3e7e9b926d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第四条（节选）　县级以上基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
机构身份与职责记录
-/
def check_9726ff218fbc_4 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "指导和监督农村基层群众自治工作", .responsible⟩
theorem rule_9726ff218fbc_4 (e : Evidence) :
    review check_9726ff218fbc_4 e = finding check_9726ff218fbc_4.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_4.office check_9726ff218fbc_4.remit = .yes :=
  seen_iff check_9726ff218fbc_4 e
example : tests check_9726ff218fbc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十二条（节选）　村民会议有权撤销或者变更村民代表会议和村民委员会不适当的决定。
机构身份与权利行使记录
-/
def check_9726ff218fbc_12 : Rule :=
  ⟨"村民会议", "撤销或者变更村民代表会议和村民委员会不适当的决定", .entitlement⟩
theorem rule_9726ff218fbc_12 (e : Evidence) :
    review check_9726ff218fbc_12 e = finding check_9726ff218fbc_12.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_12.office check_9726ff218fbc_12.remit = .yes :=
  seen_iff check_9726ff218fbc_12 e
example : tests check_9726ff218fbc_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十九条（节选）　村民委员会应当建立村级民主协商机制，根据协商议题内容和工作需要，合理确定协商形式和参与主体，规范协商程序，健全协商成果采纳、落实、反馈、公示、评价等制度。
机构身份与应办事项记录
-/
def check_9726ff218fbc_19 : Rule :=
  ⟨"村民委员会", "建立村级民主协商机制，根据协商议题内容和工作需要，合理确定协商形式和参与主体，规范协商程序，健全协商成果采纳、落实、反馈、公示、评价等制度", .duty⟩
theorem rule_9726ff218fbc_19 (e : Evidence) :
    review check_9726ff218fbc_19 e = finding check_9726ff218fbc_19.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_19.office check_9726ff218fbc_19.remit = .yes :=
  seen_iff check_9726ff218fbc_19 e
example : tests check_9726ff218fbc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十条（节选）　村民委员会应当实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度。
机构身份与应办事项记录
-/
def check_9726ff218fbc_20 : Rule :=
  ⟨"村民委员会", "实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度", .duty⟩
theorem rule_9726ff218fbc_20 (e : Evidence) :
    review check_9726ff218fbc_20 e = finding check_9726ff218fbc_20.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_20.office check_9726ff218fbc_20.remit = .yes :=
  seen_iff check_9726ff218fbc_20 e
example : tests check_9726ff218fbc_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十一条（节选）　村民委员会应当保证公布事项的真实性，听取村民的意见，并接受村民的查询。
机构身份与应办事项记录
-/
def check_9726ff218fbc_21 : Rule :=
  ⟨"村民委员会", "保证公布事项的真实性，听取村民的意见，并接受村民的查询", .duty⟩
theorem rule_9726ff218fbc_21 (e : Evidence) :
    review check_9726ff218fbc_21 e = finding check_9726ff218fbc_21.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_21.office check_9726ff218fbc_21.remit = .yes :=
  seen_iff check_9726ff218fbc_21 e
example : tests check_9726ff218fbc_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三十一条（节选）　县级以上人民政府应当对村级综合服务设施建设给予支持，整合完善服务功能，方便村民生产生活。
机构身份与应办事项记录
-/
def check_9726ff218fbc_31 : Rule :=
  ⟨"县级以上人民政府", "对村级综合服务设施建设给予支持，整合完善服务功能，方便村民生产生活", .duty⟩
theorem rule_9726ff218fbc_31 (e : Evidence) :
    review check_9726ff218fbc_31 e = finding check_9726ff218fbc_31.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_31.office check_9726ff218fbc_31.remit = .yes :=
  seen_iff check_9726ff218fbc_31 e
example : tests check_9726ff218fbc_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三十二条（节选）　乡镇人民政府或者县级人民政府应当建立健全村务工作者培训机制，制定和实施培训计划，为村民委员会成员以及其他村务工作者提供培训，帮助其提升政治素质、法治意识、政策水平和服务能力。
机构身份与应办事项记录
-/
def check_9726ff218fbc_32 : Rule :=
  ⟨"乡镇人民政府或者县级人民政府", "建立健全村务工作者培训机制，制定和实施培训计划，为村民委员会成员以及其他村务工作者提供培训，帮助其提升政治素质、法治意识、政策水平和服务能力", .duty⟩
theorem rule_9726ff218fbc_32 (e : Evidence) :
    review check_9726ff218fbc_32 e = finding check_9726ff218fbc_32.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_32.office check_9726ff218fbc_32.remit = .yes :=
  seen_iff check_9726ff218fbc_32 e
example : tests check_9726ff218fbc_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三条（节选）　县级以上人民政府应当加强对残疾人工作的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，促进残疾人事业与经济社会协调发展。
机构身份与应办事项记录
-/
def check_fba39083c630_3 : Rule :=
  ⟨"县级以上人民政府", "加强对残疾人工作的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，促进残疾人事业与经济社会协调发展", .duty⟩
theorem rule_fba39083c630_3 (e : Evidence) :
    review check_fba39083c630_3 e = finding check_fba39083c630_3.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_3.office check_fba39083c630_3.remit = .yes :=
  seen_iff check_fba39083c630_3 e
example : tests check_fba39083c630_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四条（节选）　财政、审计等部门应当加强对残疾人事业各项资金使用情况的监督。
机构身份与应办事项记录
-/
def check_fba39083c630_4 : Rule :=
  ⟨"财政、审计等部门", "加强对残疾人事业各项资金使用情况的监督", .duty⟩
theorem rule_fba39083c630_4 (e : Evidence) :
    review check_fba39083c630_4 e = finding check_fba39083c630_4.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_4.office check_fba39083c630_4.remit = .yes :=
  seen_iff check_fba39083c630_4 e
example : tests check_fba39083c630_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十一条（节选）　卫生、教育等行政部门和残疾人联合会应当采取多种形式做好康复工作人员的培训工作。
机构身份与应办事项记录
-/
def check_fba39083c630_11 : Rule :=
  ⟨"卫生、教育等行政部门和残疾人联合会", "采取多种形式做好康复工作人员的培训工作", .duty⟩
theorem rule_fba39083c630_11 (e : Evidence) :
    review check_fba39083c630_11 e = finding check_fba39083c630_11.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_11.office check_fba39083c630_11.remit = .yes :=
  seen_iff check_fba39083c630_11 e
example : tests check_fba39083c630_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十四条（节选）　各级人民政府应当将残疾人教育纳入全民教育发展总体规划和教育发展评价考核体系，保障残疾人平等享有接受教育的权利。
机构身份与应办事项记录
-/
def check_fba39083c630_14 : Rule :=
  ⟨"各级人民政府", "将残疾人教育纳入全民教育发展总体规划和教育发展评价考核体系，保障残疾人平等享有接受教育的权利", .duty⟩
theorem rule_fba39083c630_14 (e : Evidence) :
    review check_fba39083c630_14 e = finding check_fba39083c630_14.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_14.office check_fba39083c630_14.remit = .yes :=
  seen_iff check_fba39083c630_14 e
example : tests check_fba39083c630_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十五条（节选）　县级以上人民政府及其教育主管部门应当根据残疾人数量、分布状况和残疾类别等因素，合理设置残疾人教育机构，对不适应在普通教育机构学习的残疾人实施特殊教育。
机构身份与应办事项记录
-/
def check_fba39083c630_15 : Rule :=
  ⟨"县级以上人民政府及其教育主管部门", "根据残疾人数量、分布状况和残疾类别等因素，合理设置残疾人教育机构，对不适应在普通教育机构学习的残疾人实施特殊教育", .duty⟩
theorem rule_fba39083c630_15 (e : Evidence) :
    review check_fba39083c630_15 e = finding check_fba39083c630_15.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_15.office check_fba39083c630_15.remit = .yes :=
  seen_iff check_fba39083c630_15 e
example : tests check_fba39083c630_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十六条（节选）　教育、民政、卫生等行政部门应当依托残疾儿童康复机构、福利机构和学前教育机构开展学前残疾儿童早期干预、早期教育和康复，做好残疾儿童接受义务教育的转移衔接服务工作。
机构身份与应办事项记录
-/
def check_fba39083c630_16 : Rule :=
  ⟨"教育、民政、卫生等行政部门", "依托残疾儿童康复机构、福利机构和学前教育机构开展学前残疾儿童早期干预、早期教育和康复，做好残疾儿童接受义务教育的转移衔接服务工作", .duty⟩
theorem rule_fba39083c630_16 (e : Evidence) :
    review check_fba39083c630_16 e = finding check_fba39083c630_16.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_16.office check_fba39083c630_16.remit = .yes :=
  seen_iff check_fba39083c630_16 e
example : tests check_fba39083c630_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十三条（节选）　各级人民政府和有关部门应当开发适合残疾人就业的岗位。
机构身份与应办事项记录
-/
def check_fba39083c630_23 : Rule :=
  ⟨"各级人民政府和有关部门", "开发适合残疾人就业的岗位", .duty⟩
theorem rule_fba39083c630_23 (e : Evidence) :
    review check_fba39083c630_23 e = finding check_fba39083c630_23.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_23.office check_fba39083c630_23.remit = .yes :=
  seen_iff check_fba39083c630_23 e
example : tests check_fba39083c630_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十七条（节选）　各级人民政府和文化、体育等有关部门应当组织和帮助残疾人开展群众性文化、体育、娱乐活动，丰富残疾人精神文化生活。
机构身份与应办事项记录
-/
def check_fba39083c630_27 : Rule :=
  ⟨"各级人民政府和文化、体育等有关部门", "组织和帮助残疾人开展群众性文化、体育、娱乐活动，丰富残疾人精神文化生活", .duty⟩
theorem rule_fba39083c630_27 (e : Evidence) :
    review check_fba39083c630_27 e = finding check_fba39083c630_27.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_27.office check_fba39083c630_27.remit = .yes :=
  seen_iff check_fba39083c630_27 e
example : tests check_fba39083c630_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十一条（节选）　各级人民政府应当建立和完善覆盖城乡残疾人基本生活的各项保障制度，逐步提高残疾人的生活质量和水平。
机构身份与应办事项记录
-/
def check_fba39083c630_31 : Rule :=
  ⟨"各级人民政府", "建立和完善覆盖城乡残疾人基本生活的各项保障制度，逐步提高残疾人的生活质量和水平", .duty⟩
theorem rule_fba39083c630_31 (e : Evidence) :
    review check_fba39083c630_31 e = finding check_fba39083c630_31.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_31.office check_fba39083c630_31.remit = .yes :=
  seen_iff check_fba39083c630_31 e
example : tests check_fba39083c630_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十八条（节选）　各级人民政府应当鼓励和扶持社会力量兴办残疾人托养服务机构。
机构身份与应办事项记录
-/
def check_fba39083c630_38 : Rule :=
  ⟨"各级人民政府", "鼓励和扶持社会力量兴办残疾人托养服务机构", .duty⟩
theorem rule_fba39083c630_38 (e : Evidence) :
    review check_fba39083c630_38 e = finding check_fba39083c630_38.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_38.office check_fba39083c630_38.remit = .yes :=
  seen_iff check_fba39083c630_38 e
example : tests check_fba39083c630_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十九条（节选）　各级人民政府和有关部门应当加强无障碍设施的建设、维护和管理。
机构身份与应办事项记录
-/
def check_fba39083c630_39 : Rule :=
  ⟨"各级人民政府和有关部门", "加强无障碍设施的建设、维护和管理", .duty⟩
theorem rule_fba39083c630_39 (e : Evidence) :
    review check_fba39083c630_39 e = finding check_fba39083c630_39.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_39.office check_fba39083c630_39.remit = .yes :=
  seen_iff check_fba39083c630_39 e
example : tests check_fba39083c630_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十条（节选）　县级以上人民政府和有关部门应当将政务信息交流纳入信息化建设规划，为残疾人信息交流创造条件。
机构身份与应办事项记录
-/
def check_fba39083c630_40 : Rule :=
  ⟨"县级以上人民政府和有关部门", "将政务信息交流纳入信息化建设规划，为残疾人信息交流创造条件", .duty⟩
theorem rule_fba39083c630_40 (e : Evidence) :
    review check_fba39083c630_40 e = finding check_fba39083c630_40.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_40.office check_fba39083c630_40.remit = .yes :=
  seen_iff check_fba39083c630_40 e
example : tests check_fba39083c630_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十一条（节选）　县级以上人民政府应当建立和完善残疾人信访工作制度，畅通信访渠道，健全信访事项督办制度。
机构身份与应办事项记录
-/
def check_fba39083c630_41 : Rule :=
  ⟨"县级以上人民政府", "建立和完善残疾人信访工作制度，畅通信访渠道，健全信访事项督办制度", .duty⟩
theorem rule_fba39083c630_41 (e : Evidence) :
    review check_fba39083c630_41 e = finding check_fba39083c630_41.role true ↔ e.sameCase = true ∧
    e.identity check_fba39083c630_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fba39083c630_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fba39083c630_41.office check_fba39083c630_41.remit = .yes :=
  seen_iff check_fba39083c630_41 e
example : tests check_fba39083c630_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第三条（节选）　县级以上人民政府水行政主管部门主管本行政区域的水土保持工作。
机构身份与职责记录
-/
def check_3d1da0e2e8d2_3 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域的水土保持工作", .responsible⟩
theorem rule_3d1da0e2e8d2_3 (e : Evidence) :
    review check_3d1da0e2e8d2_3 e = finding check_3d1da0e2e8d2_3.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_3.office check_3d1da0e2e8d2_3.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_3 e
example : tests check_3d1da0e2e8d2_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第四条（节选）　县级以上人民政府应当将水土保持工作纳入本级国民经济和社会发展规划，并将水土保持任务纳入年度计划，安排专项资金，组织实施。
机构身份与应办事项记录
-/
def check_3d1da0e2e8d2_4 : Rule :=
  ⟨"县级以上人民政府", "将水土保持工作纳入本级国民经济和社会发展规划，并将水土保持任务纳入年度计划，安排专项资金，组织实施", .duty⟩
theorem rule_3d1da0e2e8d2_4 (e : Evidence) :
    review check_3d1da0e2e8d2_4 e = finding check_3d1da0e2e8d2_4.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_4.office check_3d1da0e2e8d2_4.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_4 e
example : tests check_3d1da0e2e8d2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第五条（节选）　各级人民政府及其有关部门应当加强水土保持宣传和教育工作，将水土保持宣传教育纳入各类行政培训、基础教育，普及水土保持科学知识，增强公众的水土保持意识。
机构身份与应办事项记录
-/
def check_3d1da0e2e8d2_5 : Rule :=
  ⟨"各级人民政府及其有关部门", "加强水土保持宣传和教育工作，将水土保持宣传教育纳入各类行政培训、基础教育，普及水土保持科学知识，增强公众的水土保持意识", .duty⟩
theorem rule_3d1da0e2e8d2_5 (e : Evidence) :
    review check_3d1da0e2e8d2_5 e = finding check_3d1da0e2e8d2_5.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_5.office check_3d1da0e2e8d2_5.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_5 e
example : tests check_3d1da0e2e8d2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第六条（节选）　县级以上人民政府应当依据水土流失调查结果划定水土流失重点预防区和重点治理区，并向社会公告。
机构身份与应办事项记录
-/
def check_3d1da0e2e8d2_6 : Rule :=
  ⟨"县级以上人民政府", "依据水土流失调查结果划定水土流失重点预防区和重点治理区，并向社会公告", .duty⟩
theorem rule_3d1da0e2e8d2_6 (e : Evidence) :
    review check_3d1da0e2e8d2_6 e = finding check_3d1da0e2e8d2_6.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_6.office check_3d1da0e2e8d2_6.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_6 e
example : tests check_3d1da0e2e8d2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十三条（节选）　生产建设单位应当在生产建设项目开工建设前依法完成水土保持方案编报并取得批准手续，严格执行经批准的水土保持方案。
机构身份与应办事项记录
-/
def check_3d1da0e2e8d2_13 : Rule :=
  ⟨"生产建设单位", "在生产建设项目开工建设前依法完成水土保持方案编报并取得批准手续，严格执行经批准的水土保持方案", .duty⟩
theorem rule_3d1da0e2e8d2_13 (e : Evidence) :
    review check_3d1da0e2e8d2_13 e = finding check_3d1da0e2e8d2_13.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_13.office check_3d1da0e2e8d2_13.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_13 e
example : tests check_3d1da0e2e8d2_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十六条（节选）　县级以上人民政府应当培育、引进和扶持与水土保持密切相关的产业，采取资金补助、项目扶持、技术培训与推广等政策措施，鼓励、支持单位和个人以承包、租赁等方式参与水土流失治理，并依法保护其合法权益。
机构身份与应办事项记录
-/
def check_3d1da0e2e8d2_16 : Rule :=
  ⟨"县级以上人民政府", "培育、引进和扶持与水土保持密切相关的产业，采取资金补助、项目扶持、技术培训与推广等政策措施，鼓励、支持单位和个人以承包、租赁等方式参与水土流失治理，并依法保护其合法权益", .duty⟩
theorem rule_3d1da0e2e8d2_16 (e : Evidence) :
    review check_3d1da0e2e8d2_16 e = finding check_3d1da0e2e8d2_16.role true ↔ e.sameCase = true ∧
    e.identity check_3d1da0e2e8d2_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d1da0e2e8d2_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d1da0e2e8d2_16.office check_3d1da0e2e8d2_16.remit = .yes :=
  seen_iff check_3d1da0e2e8d2_16 e
example : tests check_3d1da0e2e8d2_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五条（节选）　县级以上人民政府应当加强水资源开发、利用、节约、保护和水污染防治工作，将其纳入本级国民经济和社会发展计划，增加水利基础设施建设资金投入，加强防治水土流失和水资源保护工作，发展节水型工业、农业和服务业，建立节水型社会。
机构身份与应办事项记录
-/
def check_0422c44dafe8_5 : Rule :=
  ⟨"县级以上人民政府", "加强水资源开发、利用、节约、保护和水污染防治工作，将其纳入本级国民经济和社会发展计划，增加水利基础设施建设资金投入，加强防治水土流失和水资源保护工作，发展节水型工业、农业和服务业，建立节水型社会", .duty⟩
theorem rule_0422c44dafe8_5 (e : Evidence) :
    review check_0422c44dafe8_5 e = finding check_0422c44dafe8_5.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_5.office check_0422c44dafe8_5.remit = .yes :=
  seen_iff check_0422c44dafe8_5 e
example : tests check_0422c44dafe8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第六条（节选）　各级人民政府应当加强宣传教育，在全社会树立并增强保护水资源和节约用水的意识。
机构身份与应办事项记录
-/
def check_0422c44dafe8_6 : Rule :=
  ⟨"各级人民政府", "加强宣传教育，在全社会树立并增强保护水资源和节约用水的意识", .duty⟩
theorem rule_0422c44dafe8_6 (e : Evidence) :
    review check_0422c44dafe8_6 e = finding check_0422c44dafe8_6.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_6.office check_0422c44dafe8_6.remit = .yes :=
  seen_iff check_0422c44dafe8_6 e
example : tests check_0422c44dafe8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十二条（节选）　县级以上人民政府水行政主管部门应当根据水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，向同级生态环境主管部门提出该水域的限制排污总量意见。
机构身份与应办事项记录
-/
def check_0422c44dafe8_32 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "根据水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，向同级生态环境主管部门提出该水域的限制排污总量意见", .duty⟩
theorem rule_0422c44dafe8_32 (e : Evidence) :
    review check_0422c44dafe8_32 e = finding check_0422c44dafe8_32.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_32.office check_0422c44dafe8_32.remit = .yes :=
  seen_iff check_0422c44dafe8_32 e
example : tests check_0422c44dafe8_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十三条（节选）　县级以上人民政府应当建立用水权分配和市场化交易制度，优化水资源的合理配置，提高水资源的利用效率。
机构身份与应办事项记录
-/
def check_0422c44dafe8_43 : Rule :=
  ⟨"县级以上人民政府", "建立用水权分配和市场化交易制度，优化水资源的合理配置，提高水资源的利用效率", .duty⟩
theorem rule_0422c44dafe8_43 (e : Evidence) :
    review check_0422c44dafe8_43 e = finding check_0422c44dafe8_43.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_43.office check_0422c44dafe8_43.remit = .yes :=
  seen_iff check_0422c44dafe8_43 e
example : tests check_0422c44dafe8_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十四条（节选）　县级以上人民政府应当鼓励和支持水利工程的节水改造，健全节水配套设施，推广节水栽培技术和节水灌溉，发展节水型农业和生态农业。
机构身份与应办事项记录
-/
def check_0422c44dafe8_44 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持水利工程的节水改造，健全节水配套设施，推广节水栽培技术和节水灌溉，发展节水型农业和生态农业", .duty⟩
theorem rule_0422c44dafe8_44 (e : Evidence) :
    review check_0422c44dafe8_44 e = finding check_0422c44dafe8_44.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_44.office check_0422c44dafe8_44.remit = .yes :=
  seen_iff check_0422c44dafe8_44 e
example : tests check_0422c44dafe8_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十五条（节选）　工业企业应当优先使用国家鼓励的节水工艺、技术和装备，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率。
机构身份与应办事项记录
-/
def check_0422c44dafe8_45 : Rule :=
  ⟨"工业企业", "优先使用国家鼓励的节水工艺、技术和装备，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率", .duty⟩
theorem rule_0422c44dafe8_45 (e : Evidence) :
    review check_0422c44dafe8_45 e = finding check_0422c44dafe8_45.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_45.office check_0422c44dafe8_45.remit = .yes :=
  seen_iff check_0422c44dafe8_45 e
example : tests check_0422c44dafe8_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十六条（节选）　县级以上人民政府应当采取有效措施，降低城市供水管网漏失率，推广节水型生活用水器具，逐步增加对污水处理的资金投入，建设污水集中处理设施，提高再生水利用率。
机构身份与应办事项记录
-/
def check_0422c44dafe8_46 : Rule :=
  ⟨"县级以上人民政府", "采取有效措施，降低城市供水管网漏失率，推广节水型生活用水器具，逐步增加对污水处理的资金投入，建设污水集中处理设施，提高再生水利用率", .duty⟩
theorem rule_0422c44dafe8_46 (e : Evidence) :
    review check_0422c44dafe8_46 e = finding check_0422c44dafe8_46.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_46.office check_0422c44dafe8_46.remit = .yes :=
  seen_iff check_0422c44dafe8_46 e
example : tests check_0422c44dafe8_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十九条（节选）　各级人民政府及有关部门应当采取措施，预防和制止水事纠纷。
机构身份与应办事项记录
-/
def check_0422c44dafe8_49 : Rule :=
  ⟨"各级人民政府及有关部门", "采取措施，预防和制止水事纠纷", .duty⟩
theorem rule_0422c44dafe8_49 (e : Evidence) :
    review check_0422c44dafe8_49 e = finding check_0422c44dafe8_49.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_49.office check_0422c44dafe8_49.remit = .yes :=
  seen_iff check_0422c44dafe8_49 e
example : tests check_0422c44dafe8_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五十条（节选）　县级以上人民政府水行政主管部门应当建立健全水政监督检查制度，实行行政执法责任制，依法实施水政监督检查。
机构身份与应办事项记录
-/
def check_0422c44dafe8_50 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "建立健全水政监督检查制度，实行行政执法责任制，依法实施水政监督检查", .duty⟩
theorem rule_0422c44dafe8_50 (e : Evidence) :
    review check_0422c44dafe8_50 e = finding check_0422c44dafe8_50.role true ↔ e.sameCase = true ∧
    e.identity check_0422c44dafe8_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0422c44dafe8_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0422c44dafe8_50.office check_0422c44dafe8_50.remit = .yes :=
  seen_iff check_0422c44dafe8_50 e
example : tests check_0422c44dafe8_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十三条（节选）　矿山企业必须对地面、井下产生粉尘的作业地点，采取综合防尘措施，控制粉尘危害。
机构身份与应办事项记录
-/
def check_0e915245e41b_23 : Rule :=
  ⟨"矿山企业", "对地面、井下产生粉尘的作业地点，采取综合防尘措施，控制粉尘危害", .duty⟩
theorem rule_0e915245e41b_23 (e : Evidence) :
    review check_0e915245e41b_23 e = finding check_0e915245e41b_23.role true ↔ e.sameCase = true ∧
    e.identity check_0e915245e41b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e915245e41b_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e915245e41b_23.office check_0e915245e41b_23.remit = .yes :=
  seen_iff check_0e915245e41b_23 e
example : tests check_0e915245e41b_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十四条（节选）　矿山企业应当建立地面塌陷区、排土场、尾矿库、矸石山的检查、维护制度。
机构身份与应办事项记录
-/
def check_0e915245e41b_24 : Rule :=
  ⟨"矿山企业", "建立地面塌陷区、排土场、尾矿库、矸石山的检查、维护制度", .duty⟩
theorem rule_0e915245e41b_24 (e : Evidence) :
    review check_0e915245e41b_24 e = finding check_0e915245e41b_24.role true ↔ e.sameCase = true ∧
    e.identity check_0e915245e41b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e915245e41b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e915245e41b_24.office check_0e915245e41b_24.remit = .yes :=
  seen_iff check_0e915245e41b_24 e
example : tests check_0e915245e41b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十三条（节选）　县级以上矿山安全行政主管部门应当配备矿山安全监督员。
机构身份与应办事项记录
-/
def check_0e915245e41b_33 : Rule :=
  ⟨"县级以上矿山安全行政主管部门", "配备矿山安全监督员", .duty⟩
theorem rule_0e915245e41b_33 (e : Evidence) :
    review check_0e915245e41b_33 e = finding check_0e915245e41b_33.role true ↔ e.sameCase = true ∧
    e.identity check_0e915245e41b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e915245e41b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e915245e41b_33.office check_0e915245e41b_33.remit = .yes :=
  seen_iff check_0e915245e41b_33 e
example : tests check_0e915245e41b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当鼓励和支持红十字会依法兴办社会公益事业，并按照国家有关规定给予税收优惠。
机构身份与应办事项记录
-/
def check_e27477af83f1_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励和支持红十字会依法兴办社会公益事业，并按照国家有关规定给予税收优惠", .duty⟩
theorem rule_e27477af83f1_6 (e : Evidence) :
    review check_e27477af83f1_6 e = finding check_e27477af83f1_6.role true ↔ e.sameCase = true ∧
    e.identity check_e27477af83f1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e27477af83f1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e27477af83f1_6.office check_e27477af83f1_6.remit = .yes :=
  seen_iff check_e27477af83f1_6 e
example : tests check_e27477af83f1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十一条（节选）　红十字会和民政、人力资源和社会保障等部门应当为遗体捐献者家属办理抚恤、补助等事项提供便利。
机构身份与应办事项记录
-/
def check_e27477af83f1_11 : Rule :=
  ⟨"红十字会和民政、人力资源和社会保障等部门", "为遗体捐献者家属办理抚恤、补助等事项提供便利", .duty⟩
theorem rule_e27477af83f1_11 (e : Evidence) :
    review check_e27477af83f1_11 e = finding check_e27477af83f1_11.role true ↔ e.sameCase = true ∧
    e.identity check_e27477af83f1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e27477af83f1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e27477af83f1_11.office check_e27477af83f1_11.remit = .yes :=
  seen_iff check_e27477af83f1_11 e
example : tests check_e27477af83f1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十二条（节选）　教育行政部门、中小学校应当配合县级以上红十字会，开展对中小学生人道主义精神、促进和平进步事业等内容的教育，组织青少年开展帮抚孤寡老人、残疾人等需要救助的人员的社会救助活动。
机构身份与应办事项记录
-/
def check_e27477af83f1_12 : Rule :=
  ⟨"教育行政部门、中小学校", "配合县级以上红十字会，开展对中小学生人道主义精神、促进和平进步事业等内容的教育，组织青少年开展帮抚孤寡老人、残疾人等需要救助的人员的社会救助活动", .duty⟩
theorem rule_e27477af83f1_12 (e : Evidence) :
    review check_e27477af83f1_12 e = finding check_e27477af83f1_12.role true ↔ e.sameCase = true ∧
    e.identity check_e27477af83f1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e27477af83f1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e27477af83f1_12.office check_e27477af83f1_12.remit = .yes :=
  seen_iff check_e27477af83f1_12 e
example : tests check_e27477af83f1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十三条（节选）　机关、企业事业单位应当支持红十字会开展公益宣传活动。
机构身份与应办事项记录
-/
def check_e27477af83f1_13 : Rule :=
  ⟨"机关、企业事业单位", "支持红十字会开展公益宣传活动", .duty⟩
theorem rule_e27477af83f1_13 (e : Evidence) :
    review check_e27477af83f1_13 e = finding check_e27477af83f1_13.role true ↔ e.sameCase = true ∧
    e.identity check_e27477af83f1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e27477af83f1_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e27477af83f1_13.office check_e27477af83f1_13.remit = .yes :=
  seen_iff check_e27477af83f1_13 e
example : tests check_e27477af83f1_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十八条（节选）　县级以上人民政府财政、审计、民政等部门应当根据各自职责对红十字会接受捐赠款物和经费使用、发放情况进行监督检查。
机构身份与应办事项记录
-/
def check_e27477af83f1_18 : Rule :=
  ⟨"县级以上人民政府财政、审计、民政等部门", "根据各自职责对红十字会接受捐赠款物和经费使用、发放情况进行监督检查", .duty⟩
theorem rule_e27477af83f1_18 (e : Evidence) :
    review check_e27477af83f1_18 e = finding check_e27477af83f1_18.role true ↔ e.sameCase = true ∧
    e.identity check_e27477af83f1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e27477af83f1_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e27477af83f1_18.office check_e27477af83f1_18.remit = .yes :=
  seen_iff check_e27477af83f1_18 e
example : tests check_e27477af83f1_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四条（节选）　各级人民政府应当加强对节能工作的领导、协调、监督和检查，推动节能工作。
机构身份与应办事项记录
-/
def check_cc38368cd389_4 : Rule :=
  ⟨"各级人民政府", "加强对节能工作的领导、协调、监督和检查，推动节能工作", .duty⟩
theorem rule_cc38368cd389_4 (e : Evidence) :
    review check_cc38368cd389_4 e = finding check_cc38368cd389_4.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_4.office check_cc38368cd389_4.remit = .yes :=
  seen_iff check_cc38368cd389_4 e
example : tests check_cc38368cd389_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十条（节选）　能源生产经营单位应当在能源生产、经营、运输、储存等过程中节约能源、降低能耗，杜绝浪费。
机构身份与应办事项记录
-/
def check_cc38368cd389_10 : Rule :=
  ⟨"能源生产经营单位", "在能源生产、经营、运输、储存等过程中节约能源、降低能耗，杜绝浪费", .duty⟩
theorem rule_cc38368cd389_10 (e : Evidence) :
    review check_cc38368cd389_10 e = finding check_cc38368cd389_10.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_10.office check_cc38368cd389_10.remit = .yes :=
  seen_iff check_cc38368cd389_10 e
example : tests check_cc38368cd389_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十二条（节选）　县级以上人民政府应当推进能源资源优化开发利用和合理配置，推进有利于节能的行业结构调整，优化用能结构和企业布局。
机构身份与应办事项记录
-/
def check_cc38368cd389_12 : Rule :=
  ⟨"县级以上人民政府", "推进能源资源优化开发利用和合理配置，推进有利于节能的行业结构调整，优化用能结构和企业布局", .duty⟩
theorem rule_cc38368cd389_12 (e : Evidence) :
    review check_cc38368cd389_12 e = finding check_cc38368cd389_12.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_12.office check_cc38368cd389_12.remit = .yes :=
  seen_iff check_cc38368cd389_12 e
example : tests check_cc38368cd389_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十三条（节选）　工业企业应当开发、生产、使用清洁能源和低耗能、低污染的节能环保型设备，把降低能耗作为技术改造的重点，优先安排资金，推动企业节能技术改造。
机构身份与应办事项记录
-/
def check_cc38368cd389_13 : Rule :=
  ⟨"工业企业", "开发、生产、使用清洁能源和低耗能、低污染的节能环保型设备，把降低能耗作为技术改造的重点，优先安排资金，推动企业节能技术改造", .duty⟩
theorem rule_cc38368cd389_13 (e : Evidence) :
    review check_cc38368cd389_13 e = finding check_cc38368cd389_13.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_13.office check_cc38368cd389_13.remit = .yes :=
  seen_iff check_cc38368cd389_13 e
example : tests check_cc38368cd389_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十九条（节选）　县级以上人民政府住房和城乡建设行政主管部门应当会同节能等行政主管部门，对既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析评价，制定既有建筑节能改造计划，报本级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_cc38368cd389_19 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设行政主管部门", "会同节能等行政主管部门，对既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析评价，制定既有建筑节能改造计划，报本级人民政府批准后实施", .duty⟩
theorem rule_cc38368cd389_19 (e : Evidence) :
    review check_cc38368cd389_19 e = finding check_cc38368cd389_19.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_19.office check_cc38368cd389_19.remit = .yes :=
  seen_iff check_cc38368cd389_19 e
example : tests check_cc38368cd389_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十条（节选）　县级以上人民政府应当推行热能供应的商品化。
机构身份与应办事项记录
-/
def check_cc38368cd389_20 : Rule :=
  ⟨"县级以上人民政府", "推行热能供应的商品化", .duty⟩
theorem rule_cc38368cd389_20 (e : Evidence) :
    review check_cc38368cd389_20 e = finding check_cc38368cd389_20.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_20.office check_cc38368cd389_20.remit = .yes :=
  seen_iff check_cc38368cd389_20 e
example : tests check_cc38368cd389_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十二条（节选）　县级以上人民政府应当加大对公共交通的投入，优先发展公共交通，鼓励、引导公民选乘公共交通工具出行。
机构身份与应办事项记录
-/
def check_cc38368cd389_22 : Rule :=
  ⟨"县级以上人民政府", "加大对公共交通的投入，优先发展公共交通，鼓励、引导公民选乘公共交通工具出行", .duty⟩
theorem rule_cc38368cd389_22 (e : Evidence) :
    review check_cc38368cd389_22 e = finding check_cc38368cd389_22.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_22.office check_cc38368cd389_22.remit = .yes :=
  seen_iff check_cc38368cd389_22 e
example : tests check_cc38368cd389_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十五条（节选）　重点用能单位应当每年向县级以上人民政府节能行政主管部门报送上年度的能源利用状况报告，并接受其审查。
机构身份与应办事项记录
-/
def check_cc38368cd389_25 : Rule :=
  ⟨"重点用能单位", "每年向县级以上人民政府节能行政主管部门报送上年度的能源利用状况报告，并接受其审查", .duty⟩
theorem rule_cc38368cd389_25 (e : Evidence) :
    review check_cc38368cd389_25 e = finding check_cc38368cd389_25.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_25.office check_cc38368cd389_25.remit = .yes :=
  seen_iff check_cc38368cd389_25 e
example : tests check_cc38368cd389_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十八条（节选）　重点用能单位应当建立健全能源管理岗位人员培训制度，对能源计量、统计、审计和主要用能设备操作人员进行节能培训。
机构身份与应办事项记录
-/
def check_cc38368cd389_28 : Rule :=
  ⟨"重点用能单位", "建立健全能源管理岗位人员培训制度，对能源计量、统计、审计和主要用能设备操作人员进行节能培训", .duty⟩
theorem rule_cc38368cd389_28 (e : Evidence) :
    review check_cc38368cd389_28 e = finding check_cc38368cd389_28.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_28.office check_cc38368cd389_28.remit = .yes :=
  seen_iff check_cc38368cd389_28 e
example : tests check_cc38368cd389_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十九条（节选）　重点用能单位应当在企业设备折旧资金中提取一定比例的费用，用于节能技术改造。
机构身份与应办事项记录
-/
def check_cc38368cd389_29 : Rule :=
  ⟨"重点用能单位", "在企业设备折旧资金中提取一定比例的费用，用于节能技术改造", .duty⟩
theorem rule_cc38368cd389_29 (e : Evidence) :
    review check_cc38368cd389_29 e = finding check_cc38368cd389_29.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_29.office check_cc38368cd389_29.remit = .yes :=
  seen_iff check_cc38368cd389_29 e
example : tests check_cc38368cd389_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十二条（节选）　县级以上人民政府应当支持和鼓励新能源科研和实验活动。
机构身份与应办事项记录
-/
def check_cc38368cd389_32 : Rule :=
  ⟨"县级以上人民政府", "支持和鼓励新能源科研和实验活动", .duty⟩
theorem rule_cc38368cd389_32 (e : Evidence) :
    review check_cc38368cd389_32 e = finding check_cc38368cd389_32.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_32.office check_cc38368cd389_32.remit = .yes :=
  seen_iff check_cc38368cd389_32 e
example : tests check_cc38368cd389_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十条（节选）　公共机构应当优先采购列入政府采购目录的节能产品和设备。
机构身份与应办事项记录
-/
def check_cc38368cd389_40 : Rule :=
  ⟨"公共机构", "优先采购列入政府采购目录的节能产品和设备", .duty⟩
theorem rule_cc38368cd389_40 (e : Evidence) :
    review check_cc38368cd389_40 e = finding check_cc38368cd389_40.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_40.office check_cc38368cd389_40.remit = .yes :=
  seen_iff check_cc38368cd389_40 e
example : tests check_cc38368cd389_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十四条（节选）　县级以上人民政府应当对超额完成节能目标的用能单位，给予表彰和奖励。
机构身份与应办事项记录
-/
def check_cc38368cd389_44 : Rule :=
  ⟨"县级以上人民政府", "对超额完成节能目标的用能单位，给予表彰和奖励", .duty⟩
theorem rule_cc38368cd389_44 (e : Evidence) :
    review check_cc38368cd389_44 e = finding check_cc38368cd389_44.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_44.office check_cc38368cd389_44.remit = .yes :=
  seen_iff check_cc38368cd389_44 e
example : tests check_cc38368cd389_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第五条（节选）　县级以上地方人民政府应当每年向本级人民代表大会常务委员会提出审计工作报告。
机构身份与应办事项记录
-/
def check_4fb2fbdb2a09_5 : Rule :=
  ⟨"县级以上地方人民政府", "每年向本级人民代表大会常务委员会提出审计工作报告", .duty⟩
theorem rule_4fb2fbdb2a09_5 (e : Evidence) :
    review check_4fb2fbdb2a09_5 e = finding check_4fb2fbdb2a09_5.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_5.office check_4fb2fbdb2a09_5.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_5 e
example : tests check_4fb2fbdb2a09_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十七条（节选）　审计机关有权要求被审计单位按照审计机关规定的期限和要求，提供财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，包括电子数据和有关文档。
机构身份与权利行使记录
-/
def check_4fb2fbdb2a09_27 : Rule :=
  ⟨"审计机关", "要求被审计单位按照审计机关规定的期限和要求，提供财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，包括电子数据和有关文档", .entitlement⟩
theorem rule_4fb2fbdb2a09_27 (e : Evidence) :
    review check_4fb2fbdb2a09_27 e = finding check_4fb2fbdb2a09_27.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_27.office check_4fb2fbdb2a09_27.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_27 e
example : tests check_4fb2fbdb2a09_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十六条（节选）　审计机关应当建立审计业务分级质量控制制度，按照分级质量控制的要求，对审计组的报告进行复核、审理、审议，并对被审计单位对审计组的审计报告提出的书面意见一并研究后，出具审计机关的审计报告。
机构身份与应办事项记录
-/
def check_4fb2fbdb2a09_36 : Rule :=
  ⟨"审计机关", "建立审计业务分级质量控制制度，按照分级质量控制的要求，对审计组的报告进行复核、审理、审议，并对被审计单位对审计组的审计报告提出的书面意见一并研究后，出具审计机关的审计报告", .duty⟩
theorem rule_4fb2fbdb2a09_36 (e : Evidence) :
    review check_4fb2fbdb2a09_36 e = finding check_4fb2fbdb2a09_36.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_36.office check_4fb2fbdb2a09_36.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_36 e
example : tests check_4fb2fbdb2a09_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十七条（节选）　被审计单位应当按照审计决定，将应缴纳的款项依法缴入国库。
机构身份与应办事项记录
-/
def check_4fb2fbdb2a09_37 : Rule :=
  ⟨"被审计单位", "按照审计决定，将应缴纳的款项依法缴入国库", .duty⟩
theorem rule_4fb2fbdb2a09_37 (e : Evidence) :
    review check_4fb2fbdb2a09_37 e = finding check_4fb2fbdb2a09_37.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_37.office check_4fb2fbdb2a09_37.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_37 e
example : tests check_4fb2fbdb2a09_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十五条（节选）　被审计单位应当按照规定时间整改审计查出的问题，将整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布。
机构身份与应办事项记录
-/
def check_4fb2fbdb2a09_45 : Rule :=
  ⟨"被审计单位", "按照规定时间整改审计查出的问题，将整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布", .duty⟩
theorem rule_4fb2fbdb2a09_45 (e : Evidence) :
    review check_4fb2fbdb2a09_45 e = finding check_4fb2fbdb2a09_45.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_45.office check_4fb2fbdb2a09_45.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_45 e
example : tests check_4fb2fbdb2a09_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第七条（节选）　县级以上人民政府人力资源和社会保障部门负责协调组织对家庭服务人员的职业培训和职业技能鉴定，做好社会保险、劳动关系等相关工作，制定家庭服务业从业人员的权益保护措施。
机构身份与职责记录
-/
def check_0a83b2fe9373_7 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "协调组织对家庭服务人员的职业培训和职业技能鉴定，做好社会保险、劳动关系等相关工作，制定家庭服务业从业人员的权益保护措施", .responsible⟩
theorem rule_0a83b2fe9373_7 (e : Evidence) :
    review check_0a83b2fe9373_7 e = finding check_0a83b2fe9373_7.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_7.office check_0a83b2fe9373_7.remit = .yes :=
  seen_iff check_0a83b2fe9373_7 e
example : tests check_0a83b2fe9373_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十一条（节选）　家庭服务经营者应当对家庭服务人员进行服务技能、职业道德、礼仪礼节、法律知识、安全知识、卫生知识等方面的培训，鼓励、支持家庭服务人员参加各类专项职业技能培训。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_11 : Rule :=
  ⟨"家庭服务经营者", "对家庭服务人员进行服务技能、职业道德、礼仪礼节、法律知识、安全知识、卫生知识等方面的培训，鼓励、支持家庭服务人员参加各类专项职业技能培训", .duty⟩
theorem rule_0a83b2fe9373_11 (e : Evidence) :
    review check_0a83b2fe9373_11 e = finding check_0a83b2fe9373_11.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_11.office check_0a83b2fe9373_11.remit = .yes :=
  seen_iff check_0a83b2fe9373_11 e
example : tests check_0a83b2fe9373_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十二条（节选）　家庭服务经营者应当安排持有健康证明的家庭服务人员从事家庭服务工作。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_12 : Rule :=
  ⟨"家庭服务经营者", "安排持有健康证明的家庭服务人员从事家庭服务工作", .duty⟩
theorem rule_0a83b2fe9373_12 (e : Evidence) :
    review check_0a83b2fe9373_12 e = finding check_0a83b2fe9373_12.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_12.office check_0a83b2fe9373_12.remit = .yes :=
  seen_iff check_0a83b2fe9373_12 e
example : tests check_0a83b2fe9373_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十三条（节选）　家庭服务经营者应当建立家庭服务人员工作档案，健全工作质量评价和监督激励机制。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_13 : Rule :=
  ⟨"家庭服务经营者", "建立家庭服务人员工作档案，健全工作质量评价和监督激励机制", .duty⟩
theorem rule_0a83b2fe9373_13 (e : Evidence) :
    review check_0a83b2fe9373_13 e = finding check_0a83b2fe9373_13.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_13.office check_0a83b2fe9373_13.remit = .yes :=
  seen_iff check_0a83b2fe9373_13 e
example : tests check_0a83b2fe9373_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十七条（节选）　家庭服务经营者应当执行家庭服务各业态相关国家标准、行业标准、地方标准，向家庭服务消费者提供标准化服务。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_17 : Rule :=
  ⟨"家庭服务经营者", "执行家庭服务各业态相关国家标准、行业标准、地方标准，向家庭服务消费者提供标准化服务", .duty⟩
theorem rule_0a83b2fe9373_17 (e : Evidence) :
    review check_0a83b2fe9373_17 e = finding check_0a83b2fe9373_17.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_17.office check_0a83b2fe9373_17.remit = .yes :=
  seen_iff check_0a83b2fe9373_17 e
example : tests check_0a83b2fe9373_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十八条（节选）　家庭服务经营者应当接受和处理家庭服务消费者的投诉，协调家庭服务人员与家庭服务消费者的关系。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_18 : Rule :=
  ⟨"家庭服务经营者", "接受和处理家庭服务消费者的投诉，协调家庭服务人员与家庭服务消费者的关系", .duty⟩
theorem rule_0a83b2fe9373_18 (e : Evidence) :
    review check_0a83b2fe9373_18 e = finding check_0a83b2fe9373_18.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_18.office check_0a83b2fe9373_18.remit = .yes :=
  seen_iff check_0a83b2fe9373_18 e
example : tests check_0a83b2fe9373_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十五条（节选）　县级以上人民政府应当设立家庭服务业发展专项资金，促进家庭服务业的发展。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_35 : Rule :=
  ⟨"县级以上人民政府", "设立家庭服务业发展专项资金，促进家庭服务业的发展", .duty⟩
theorem rule_0a83b2fe9373_35 (e : Evidence) :
    review check_0a83b2fe9373_35 e = finding check_0a83b2fe9373_35.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_35.office check_0a83b2fe9373_35.remit = .yes :=
  seen_iff check_0a83b2fe9373_35 e
example : tests check_0a83b2fe9373_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十六条（节选）　县级以上人民政府应当对符合条件的家庭服务经营者给予社会保险、职业培训和税费优惠，并提供小额担保贷款。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_36 : Rule :=
  ⟨"县级以上人民政府", "对符合条件的家庭服务经营者给予社会保险、职业培训和税费优惠，并提供小额担保贷款", .duty⟩
theorem rule_0a83b2fe9373_36 (e : Evidence) :
    review check_0a83b2fe9373_36 e = finding check_0a83b2fe9373_36.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_36.office check_0a83b2fe9373_36.remit = .yes :=
  seen_iff check_0a83b2fe9373_36 e
example : tests check_0a83b2fe9373_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十七条（节选）　商务部门应当会同有关部门加强对家庭服务经营者经营行为的监督检查，规范家庭服务经营者从业行为。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_37 : Rule :=
  ⟨"商务部门", "会同有关部门加强对家庭服务经营者经营行为的监督检查，规范家庭服务经营者从业行为", .duty⟩
theorem rule_0a83b2fe9373_37 (e : Evidence) :
    review check_0a83b2fe9373_37 e = finding check_0a83b2fe9373_37.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_37.office check_0a83b2fe9373_37.remit = .yes :=
  seen_iff check_0a83b2fe9373_37 e
example : tests check_0a83b2fe9373_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十八条（节选）　商务部门应当向社会公布投诉渠道和方式，接受投诉，并在受理投诉后十五日内做出处理。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_38 : Rule :=
  ⟨"商务部门", "向社会公布投诉渠道和方式，接受投诉，并在受理投诉后十五日内做出处理", .duty⟩
theorem rule_0a83b2fe9373_38 (e : Evidence) :
    review check_0a83b2fe9373_38 e = finding check_0a83b2fe9373_38.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_38.office check_0a83b2fe9373_38.remit = .yes :=
  seen_iff check_0a83b2fe9373_38 e
example : tests check_0a83b2fe9373_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十条（节选）　家庭服务行业协会应当建立行业服务规范，开展职业培训、信息交流和咨询服务，提高行业服务质量。
机构身份与应办事项记录
-/
def check_0a83b2fe9373_40 : Rule :=
  ⟨"家庭服务行业协会", "建立行业服务规范，开展职业培训、信息交流和咨询服务，提高行业服务质量", .duty⟩
theorem rule_0a83b2fe9373_40 (e : Evidence) :
    review check_0a83b2fe9373_40 e = finding check_0a83b2fe9373_40.role true ↔ e.sameCase = true ∧
    e.identity check_0a83b2fe9373_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a83b2fe9373_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a83b2fe9373_40.office check_0a83b2fe9373_40.remit = .yes :=
  seen_iff check_0a83b2fe9373_40 e
example : tests check_0a83b2fe9373_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第七条（节选）　县级以上人民政府应当将岩画保护所需经费列入本级财政预算，专款专用。
机构身份与应办事项记录
-/
def check_67b64eb1b442_7 : Rule :=
  ⟨"县级以上人民政府", "将岩画保护所需经费列入本级财政预算，专款专用", .duty⟩
theorem rule_67b64eb1b442_7 (e : Evidence) :
    review check_67b64eb1b442_7 e = finding check_67b64eb1b442_7.role true ↔ e.sameCase = true ∧
    e.identity check_67b64eb1b442_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b64eb1b442_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b64eb1b442_7.office check_67b64eb1b442_7.remit = .yes :=
  seen_iff check_67b64eb1b442_7 e
example : tests check_67b64eb1b442_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第九条（节选）　设区的市、县（市、区）人民政府应当根据自治区岩画保护总体规划和年度实施计划，制定本辖区岩画保护实施方案。
机构身份与应办事项记录
-/
def check_67b64eb1b442_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "根据自治区岩画保护总体规划和年度实施计划，制定本辖区岩画保护实施方案", .duty⟩
theorem rule_67b64eb1b442_9 (e : Evidence) :
    review check_67b64eb1b442_9 e = finding check_67b64eb1b442_9.role true ↔ e.sameCase = true ∧
    e.identity check_67b64eb1b442_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b64eb1b442_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b64eb1b442_9.office check_67b64eb1b442_9.remit = .yes :=
  seen_iff check_67b64eb1b442_9 e
example : tests check_67b64eb1b442_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十条（节选）　设区的市、县（市、区）文物主管部门可以选择具有历史、艺术、科学价值的岩画点作为市级或者县级文物保护单位，报本级人民政府核定公布，并报自治区人民政府备案。
机构身份与可选事项记录
-/
def check_67b64eb1b442_10 : Rule :=
  ⟨"设区的市、县（市、区）文物主管部门", "选择具有历史、艺术、科学价值的岩画点作为市级或者县级文物保护单位，报本级人民政府核定公布，并报自治区人民政府备案", .permission⟩
theorem rule_67b64eb1b442_10 (e : Evidence) :
    review check_67b64eb1b442_10 e = finding check_67b64eb1b442_10.role true ↔ e.sameCase = true ∧
    e.identity check_67b64eb1b442_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b64eb1b442_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b64eb1b442_10.office check_67b64eb1b442_10.remit = .yes :=
  seen_iff check_67b64eb1b442_10 e
example : tests check_67b64eb1b442_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十五条（节选）　设区的市、县（市、区）文物主管部门可以根据本行政区域岩画分布情况，聘请看护人员看护岩画，并给予适当报酬。
机构身份与可选事项记录
-/
def check_67b64eb1b442_15 : Rule :=
  ⟨"设区的市、县（市、区）文物主管部门", "根据本行政区域岩画分布情况，聘请看护人员看护岩画，并给予适当报酬", .permission⟩
theorem rule_67b64eb1b442_15 (e : Evidence) :
    review check_67b64eb1b442_15 e = finding check_67b64eb1b442_15.role true ↔ e.sameCase = true ∧
    e.identity check_67b64eb1b442_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b64eb1b442_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b64eb1b442_15.office check_67b64eb1b442_15.remit = .yes :=
  seen_iff check_67b64eb1b442_15 e
example : tests check_67b64eb1b442_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十六条（节选）　设区的市、县（市、区）文物主管部门应当对本行政区域内的岩画逐幅建立档案,并报送自治区文物主管部门备案。
机构身份与应办事项记录
-/
def check_67b64eb1b442_16 : Rule :=
  ⟨"设区的市、县（市、区）文物主管部门", "对本行政区域内的岩画逐幅建立档案,并报送自治区文物主管部门备案", .duty⟩
theorem rule_67b64eb1b442_16 (e : Evidence) :
    review check_67b64eb1b442_16 e = finding check_67b64eb1b442_16.role true ↔ e.sameCase = true ∧
    e.identity check_67b64eb1b442_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b64eb1b442_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b64eb1b442_16.office check_67b64eb1b442_16.remit = .yes :=
  seen_iff check_67b64eb1b442_16 e
example : tests check_67b64eb1b442_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十八条（节选）　市容环境卫生行政主管部门应当加强对其执法人员的管理和培训，提高执法人员的业务素质和管理市容环境卫生工作的水平。
机构身份与应办事项记录
-/
def check_788d88d6087e_38 : Rule :=
  ⟨"市容环境卫生行政主管部门", "加强对其执法人员的管理和培训，提高执法人员的业务素质和管理市容环境卫生工作的水平", .duty⟩
theorem rule_788d88d6087e_38 (e : Evidence) :
    review check_788d88d6087e_38 e = finding check_788d88d6087e_38.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_38.office check_788d88d6087e_38.remit = .yes :=
  seen_iff check_788d88d6087e_38 e
example : tests check_788d88d6087e_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四条（节选）　县级以上人民政府应当按国家和自治区规定建立工程建设项目承发包交易的有形市场，维护公开、公平、公正交易秩序。
机构身份与应办事项记录
-/
def check_270a545e5fe5_4 : Rule :=
  ⟨"县级以上人民政府", "按国家和自治区规定建立工程建设项目承发包交易的有形市场，维护公开、公平、公正交易秩序", .duty⟩
theorem rule_270a545e5fe5_4 (e : Evidence) :
    review check_270a545e5fe5_4 e = finding check_270a545e5fe5_4.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_4.office check_270a545e5fe5_4.remit = .yes :=
  seen_iff check_270a545e5fe5_4 e
example : tests check_270a545e5fe5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五条（节选）　县级以上人民政府应当采取措施，积极扶持建筑业的发展。
机构身份与应办事项记录
-/
def check_270a545e5fe5_5 : Rule :=
  ⟨"县级以上人民政府", "采取措施，积极扶持建筑业的发展", .duty⟩
theorem rule_270a545e5fe5_5 (e : Evidence) :
    review check_270a545e5fe5_5 e = finding check_270a545e5fe5_5.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_5.office check_270a545e5fe5_5.remit = .yes :=
  seen_iff check_270a545e5fe5_5 e
example : tests check_270a545e5fe5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十二条（节选）　住房城乡建设主管部门应当自收到申请之日起七日内，对符合条件的申请颁发施工许可证。
机构身份与应办事项记录
-/
def check_270a545e5fe5_12 : Rule :=
  ⟨"住房城乡建设主管部门", "自收到申请之日起七日内，对符合条件的申请颁发施工许可证", .duty⟩
theorem rule_270a545e5fe5_12 (e : Evidence) :
    review check_270a545e5fe5_12 e = finding check_270a545e5fe5_12.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_12.office check_270a545e5fe5_12.remit = .yes :=
  seen_iff check_270a545e5fe5_12 e
example : tests check_270a545e5fe5_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十九条（节选）　招标投标管理机构不得代理招标。
机构身份与禁止事项记录
-/
def check_270a545e5fe5_19 : Rule :=
  ⟨"招标投标管理机构", "代理招标", .prohibition⟩
theorem rule_270a545e5fe5_19 (e : Evidence) :
    review check_270a545e5fe5_19 e = finding check_270a545e5fe5_19.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_19.office check_270a545e5fe5_19.remit = .yes :=
  seen_iff check_270a545e5fe5_19 e
example : tests check_270a545e5fe5_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十九条（节选）　招标代理单位不得与承包单位隶属于同一管理单位或具有股份利益或其他利害关系。
机构身份与禁止事项记录
-/
def check_270a545e5fe5_29 : Rule :=
  ⟨"招标代理单位", "与承包单位隶属于同一管理单位或具有股份利益或其他利害关系", .prohibition⟩
theorem rule_270a545e5fe5_29 (e : Evidence) :
    review check_270a545e5fe5_29 e = finding check_270a545e5fe5_29.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_29.office check_270a545e5fe5_29.remit = .yes :=
  seen_iff check_270a545e5fe5_29 e
example : tests check_270a545e5fe5_29 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十条（节选）　建筑工程咨询单位不得同时接受招标方和投标方对同一建筑工程项目的咨询。
机构身份与禁止事项记录
-/
def check_270a545e5fe5_30 : Rule :=
  ⟨"建筑工程咨询单位", "同时接受招标方和投标方对同一建筑工程项目的咨询", .prohibition⟩
theorem rule_270a545e5fe5_30 (e : Evidence) :
    review check_270a545e5fe5_30 e = finding check_270a545e5fe5_30.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_30.office check_270a545e5fe5_30.remit = .yes :=
  seen_iff check_270a545e5fe5_30 e
example : tests check_270a545e5fe5_30 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十四条（节选）　建设单位与施工单位必须在建筑工程竣工验收后三个月内办理完工程结算手续。
机构身份与应办事项记录
-/
def check_270a545e5fe5_34 : Rule :=
  ⟨"建设单位与施工单位", "在建筑工程竣工验收后三个月内办理完工程结算手续", .duty⟩
theorem rule_270a545e5fe5_34 (e : Evidence) :
    review check_270a545e5fe5_34 e = finding check_270a545e5fe5_34.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_34.office check_270a545e5fe5_34.remit = .yes :=
  seen_iff check_270a545e5fe5_34 e
example : tests check_270a545e5fe5_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十五条（节选）　县级以上人民政府住房城乡建设主管部门应当加强对国有和集体投资工程合同价的监督，合理确定工程价格的计价方法和依据，及时制止、查处工程价格违法行为。
机构身份与应办事项记录
-/
def check_270a545e5fe5_35 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "加强对国有和集体投资工程合同价的监督，合理确定工程价格的计价方法和依据，及时制止、查处工程价格违法行为", .duty⟩
theorem rule_270a545e5fe5_35 (e : Evidence) :
    review check_270a545e5fe5_35 e = finding check_270a545e5fe5_35.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_35.office check_270a545e5fe5_35.remit = .yes :=
  seen_iff check_270a545e5fe5_35 e
example : tests check_270a545e5fe5_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十四条（节选）　建筑施工企业应当依法为职工参加工伤保险缴纳工伤保险费。
机构身份与应办事项记录
-/
def check_270a545e5fe5_44 : Rule :=
  ⟨"建筑施工企业", "依法为职工参加工伤保险缴纳工伤保险费", .duty⟩
theorem rule_270a545e5fe5_44 (e : Evidence) :
    review check_270a545e5fe5_44 e = finding check_270a545e5fe5_44.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_44.office check_270a545e5fe5_44.remit = .yes :=
  seen_iff check_270a545e5fe5_44 e
example : tests check_270a545e5fe5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十八条（节选）　建筑工程勘察、设计单位必须对其勘察、设计的技术成果和勘察、设计文件资料的质量负责，并符合有关法律、法规的规定和工程勘察、设计技术标准规范以及合同约定。
机构身份与应办事项记录
-/
def check_270a545e5fe5_48 : Rule :=
  ⟨"建筑工程勘察、设计单位", "对其勘察、设计的技术成果和勘察、设计文件资料的质量负责，并符合有关法律、法规的规定和工程勘察、设计技术标准规范以及合同约定", .duty⟩
theorem rule_270a545e5fe5_48 (e : Evidence) :
    review check_270a545e5fe5_48 e = finding check_270a545e5fe5_48.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_48.office check_270a545e5fe5_48.remit = .yes :=
  seen_iff check_270a545e5fe5_48 e
example : tests check_270a545e5fe5_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十一条（节选）　工程监理单位应当配备足够的合格的监理人员，按作业程序即时跟班到位，对建筑工程进行监督检查。
机构身份与应办事项记录
-/
def check_270a545e5fe5_51 : Rule :=
  ⟨"工程监理单位", "配备足够的合格的监理人员，按作业程序即时跟班到位，对建筑工程进行监督检查", .duty⟩
theorem rule_270a545e5fe5_51 (e : Evidence) :
    review check_270a545e5fe5_51 e = finding check_270a545e5fe5_51.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_51.office check_270a545e5fe5_51.remit = .yes :=
  seen_iff check_270a545e5fe5_51 e
example : tests check_270a545e5fe5_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十二条（节选）　建设单位应当在工程开工前办理工程质量监督手续。
机构身份与应办事项记录
-/
def check_270a545e5fe5_52 : Rule :=
  ⟨"建设单位", "在工程开工前办理工程质量监督手续", .duty⟩
theorem rule_270a545e5fe5_52 (e : Evidence) :
    review check_270a545e5fe5_52 e = finding check_270a545e5fe5_52.role true ↔ e.sameCase = true ∧
    e.identity check_270a545e5fe5_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_270a545e5fe5_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_270a545e5fe5_52.office check_270a545e5fe5_52.remit = .yes :=
  seen_iff check_270a545e5fe5_52 e
example : tests check_270a545e5fe5_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十四条（节选）　县级以上人民政府交通运输等有关部门应当按照职责对施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容进行审查。
机构身份与应办事项记录
-/
def check_6ee58cbdb214_24 : Rule :=
  ⟨"县级以上人民政府交通运输等有关部门", "按照职责对施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容进行审查", .duty⟩
theorem rule_6ee58cbdb214_24 (e : Evidence) :
    review check_6ee58cbdb214_24 e = finding check_6ee58cbdb214_24.role true ↔ e.sameCase = true ∧
    e.identity check_6ee58cbdb214_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ee58cbdb214_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ee58cbdb214_24.office check_6ee58cbdb214_24.remit = .yes :=
  seen_iff check_6ee58cbdb214_24 e
example : tests check_6ee58cbdb214_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第七条（节选）　建设行政主管部门应当加强对机关办公用房、事业单位用房、市政工程、大型公共建筑等国有资金投资以及国有投资为主的其他建设工程造价计价标准的编制工作，为合理确定和控制政府投资提供依据。
机构身份与应办事项记录
-/
def check_dc8ed44634e3_7 : Rule :=
  ⟨"建设行政主管部门", "加强对机关办公用房、事业单位用房、市政工程、大型公共建筑等国有资金投资以及国有投资为主的其他建设工程造价计价标准的编制工作，为合理确定和控制政府投资提供依据", .duty⟩
theorem rule_dc8ed44634e3_7 (e : Evidence) :
    review check_dc8ed44634e3_7 e = finding check_dc8ed44634e3_7.role true ↔ e.sameCase = true ∧
    e.identity check_dc8ed44634e3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc8ed44634e3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc8ed44634e3_7.office check_dc8ed44634e3_7.remit = .yes :=
  seen_iff check_dc8ed44634e3_7 e
example : tests check_dc8ed44634e3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十九条（节选）　施工企业应当在批准的设计概算内，根据施工图、施工方案、定额标准和预算价格、市场价格等计价依据，依法编制建设工程造价。
机构身份与应办事项记录
-/
def check_dc8ed44634e3_19 : Rule :=
  ⟨"施工企业", "在批准的设计概算内，根据施工图、施工方案、定额标准和预算价格、市场价格等计价依据，依法编制建设工程造价", .duty⟩
theorem rule_dc8ed44634e3_19 (e : Evidence) :
    review check_dc8ed44634e3_19 e = finding check_dc8ed44634e3_19.role true ↔ e.sameCase = true ∧
    e.identity check_dc8ed44634e3_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc8ed44634e3_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc8ed44634e3_19.office check_dc8ed44634e3_19.remit = .yes :=
  seen_iff check_dc8ed44634e3_19 e
example : tests check_dc8ed44634e3_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
