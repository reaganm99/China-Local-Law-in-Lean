import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十七条（节选）　市、偃师区人民政府和有关单位应当做好二里头遗址环境保护和生态建设工作，加强洛河生态环境保护和污染防治监督管理工作，保护二里头遗址安全和历史风貌。
并列三项任务
-/
def check_025ef944d995_17 : Rule := ⟨"市、偃师区人民政府和有关单位", "做好二里头遗址环境保护和生态建设工作", "加强洛河生态环境保护和污染防治监督管理工作", ["保护二里头遗址安全和历史风貌"]⟩
theorem rule_025ef944d995_17 (x : Record) :
    review check_025ef944d995_17 x = .missing ↔ gap check_025ef944d995_17 x :=
  missing_iff check_025ef944d995_17 x
example : tests check_025ef944d995_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第九条（节选）　市、县、区人民政府应当加强伊洛河水域岸线保护，组织划定河道管理和保护范围，实施水域岸线分区管理和用途管制。
并列三项任务
-/
def check_935c4c01bb83_9 : Rule := ⟨"市、县、区人民政府", "加强伊洛河水域岸线保护", "组织划定河道管理和保护范围", ["实施水域岸线分区管理和用途管制"]⟩
theorem rule_935c4c01bb83_9 (x : Record) :
    review check_935c4c01bb83_9 x = .missing ↔ gap check_935c4c01bb83_9 x :=
  missing_iff check_935c4c01bb83_9 x
example : tests check_935c4c01bb83_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十五条（节选）　市、县、区人民政府应当组织生态环境、水行政、城市管理等部门对伊洛河流域入河排污口开展排查整治，明确责任主体，落实入河排污口设置、监测、关闭等要求。
并列三项任务
-/
def check_935c4c01bb83_15 : Rule := ⟨"市、县、区人民政府", "组织生态环境、水行政、城市管理等部门对伊洛河流域入河排污口开展排查整治", "明确责任主体", ["落实入河排污口设置、监测、关闭等要求"]⟩
theorem rule_935c4c01bb83_15 (x : Record) :
    review check_935c4c01bb83_15 x = .missing ↔ gap check_935c4c01bb83_15 x :=
  missing_iff check_935c4c01bb83_15 x
example : tests check_935c4c01bb83_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十八条（节选）　市、县、区人民政府应当制定伊洛河及其主要支流源头生态保护修复方案，建立源头保护区，加强植被和水源涵养林建设。
并列三项任务
-/
def check_935c4c01bb83_28 : Rule := ⟨"市、县、区人民政府", "制定伊洛河及其主要支流源头生态保护修复方案", "建立源头保护区", ["加强植被和水源涵养林建设"]⟩
theorem rule_935c4c01bb83_28 (x : Record) :
    review check_935c4c01bb83_28 x = .missing ↔ gap check_935c4c01bb83_28 x :=
  missing_iff check_935c4c01bb83_28 x
example : tests check_935c4c01bb83_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十九条（节选）　公园和广场管理机构应当制定突发事件应急预案，定期组织演练；
并列两项任务
-/
def check_9884e0b93c7b_19 : Rule := ⟨"公园和广场管理机构", "制定突发事件应急预案", "定期组织演练", []⟩
theorem rule_9884e0b93c7b_19 (x : Record) :
    review check_9884e0b93c7b_19 x = .missing ↔ gap check_9884e0b93c7b_19 x :=
  missing_iff check_9884e0b93c7b_19 x
example : tests check_9884e0b93c7b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十四条（节选）　市文物、文化广电和旅游主管部门应当支持关林保护管理机构和关公信俗代表性传承人开展关圣文化传承活动，提供必要的传承场所和经费资助。
并列两项任务
-/
def check_d1fe0527a545_14 : Rule := ⟨"市文物、文化广电和旅游主管部门", "支持关林保护管理机构和关公信俗代表性传承人开展关圣文化传承活动", "提供必要的传承场所和经费资助", []⟩
theorem rule_d1fe0527a545_14 (x : Record) :
    review check_d1fe0527a545_14 x = .missing ↔ gap check_d1fe0527a545_14 x :=
  missing_iff check_d1fe0527a545_14 x
example : tests check_d1fe0527a545_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十六条（节选）　市、县、区人民政府以及相关部门应当加强对关林文物、关圣文化资源的搜集整理和科学研究，推动关林传统文化传承创新发展。
并列两项任务
-/
def check_d1fe0527a545_16 : Rule := ⟨"市、县、区人民政府以及相关部门", "加强对关林文物、关圣文化资源的搜集整理和科学研究", "推动关林传统文化传承创新发展", []⟩
theorem rule_d1fe0527a545_16 (x : Record) :
    review check_d1fe0527a545_16 x = .missing ↔ gap check_d1fe0527a545_16 x :=
  missing_iff check_d1fe0527a545_16 x
example : tests check_d1fe0527a545_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十八条（节选）　市、洛龙区人民政府应当统筹相关资源，培育发展关林旅游产业，建设关林文化旅游片区和各类关圣文化展示载体、平台。
并列三项任务
-/
def check_d1fe0527a545_18 : Rule := ⟨"市、洛龙区人民政府", "统筹相关资源", "培育发展关林旅游产业", ["建设关林文化旅游片区和各类关圣文化展示载体、平台"]⟩
theorem rule_d1fe0527a545_18 (x : Record) :
    review check_d1fe0527a545_18 x = .missing ↔ gap check_d1fe0527a545_18 x :=
  missing_iff check_d1fe0527a545_18 x
example : tests check_d1fe0527a545_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第五条（节选）　市城市绿化行政主管部门应当加强城市绿化的科学研究，推广绿化建设和养护的先进技术，推广立体绿化，推广使用城市再生水和其他节水型灌溉方式，建设节约型园林绿化城市。
并列五项任务
-/
def check_c00ed16539d1_5 : Rule := ⟨"市城市绿化行政主管部门", "加强城市绿化的科学研究", "推广绿化建设和养护的先进技术", ["推广立体绿化", "推广使用城市再生水和其他节水型灌溉方式", "建设节约型园林绿化城市"]⟩
theorem rule_c00ed16539d1_5 (x : Record) :
    review check_c00ed16539d1_5 x = .missing ↔ gap check_c00ed16539d1_5 x :=
  missing_iff check_c00ed16539d1_5 x
example : tests check_c00ed16539d1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十条（节选）　民宿行业协会应当发挥行业自律和专业服务功能，参与制定民宿规范和等级评定，提供信息咨询、培训交流、争议调解等服务，维护经营者合法权益，促进民宿行业诚信经营、规范发展。
并列五项任务
-/
def check_b15aa76890a7_10 : Rule := ⟨"民宿行业协会", "发挥行业自律和专业服务功能", "参与制定民宿规范和等级评定", ["提供信息咨询、培训交流、争议调解等服务", "维护经营者合法权益", "促进民宿行业诚信经营、规范发展"]⟩
theorem rule_b15aa76890a7_10 (x : Record) :
    review check_b15aa76890a7_10 x = .missing ↔ gap check_b15aa76890a7_10 x :=
  missing_iff check_b15aa76890a7_10 x
example : tests check_b15aa76890a7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十九条（节选）　市、县、区人民政府应当制定民宿专业人才引进和培养政策，支持高等院校、职业院校与民宿经营者合作设立民宿人才培训基地、创业实践平台，加强民宿从业人员劳动技能培训，提高综合素质。
并列四项任务
-/
def check_b15aa76890a7_19 : Rule := ⟨"市、县、区人民政府", "制定民宿专业人才引进和培养政策", "支持高等院校、职业院校与民宿经营者合作设立民宿人才培训基地、创业实践平台", ["加强民宿从业人员劳动技能培训", "提高综合素质"]⟩
theorem rule_b15aa76890a7_19 (x : Record) :
    review check_b15aa76890a7_19 x = .missing ↔ gap check_b15aa76890a7_19 x :=
  missing_iff check_b15aa76890a7_19 x
example : tests check_b15aa76890a7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第十七条（节选）　文化广电和旅游、工业和信息化、文物等部门应当组织开展洛阳三彩讲座、学术交流、国内外巡展、技艺大赛等活动，宣传洛阳三彩文化、非遗技艺、传承人故事等，促进文化交流和产品推广。
并列三项任务
-/
def check_5bb76533898f_17 : Rule := ⟨"文化广电和旅游、工业和信息化、文物等部门", "组织开展洛阳三彩讲座、学术交流、国内外巡展、技艺大赛等活动", "宣传洛阳三彩文化、非遗技艺、传承人故事等", ["促进文化交流和产品推广"]⟩
theorem rule_5bb76533898f_17 (x : Record) :
    review check_5bb76533898f_17 x = .missing ↔ gap check_5bb76533898f_17 x :=
  missing_iff check_5bb76533898f_17 x
example : tests check_5bb76533898f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十条（节选）　市、县、区人民政府应当加强对牡丹产业的市场分析，建立产业平台、引入市场主体、培育龙头企业，支持洛阳牡丹本土品牌建设。
并列三项任务
-/
def check_7028c42ba2d4_20 : Rule := ⟨"市、县、区人民政府", "加强对牡丹产业的市场分析", "建立产业平台、引入市场主体、培育龙头企业", ["支持洛阳牡丹本土品牌建设"]⟩
theorem rule_7028c42ba2d4_20 (x : Record) :
    review check_7028c42ba2d4_20 x = .missing ↔ gap check_7028c42ba2d4_20 x :=
  missing_iff check_7028c42ba2d4_20 x
example : tests check_7028c42ba2d4_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十三条（节选）　市、县、区人民政府应当加强牡丹产业现代物流平台建设，完善仓储、快递物流等配套设施，建设牡丹产业物流集散中心。
并列三项任务
-/
def check_7028c42ba2d4_23 : Rule := ⟨"市、县、区人民政府", "加强牡丹产业现代物流平台建设", "完善仓储、快递物流等配套设施", ["建设牡丹产业物流集散中心"]⟩
theorem rule_7028c42ba2d4_23 (x : Record) :
    review check_7028c42ba2d4_23 x = .missing ↔ gap check_7028c42ba2d4_23 x :=
  missing_iff check_7028c42ba2d4_23 x
example : tests check_7028c42ba2d4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十条（节选）　市、县（区）人民政府应当加强湿地保护专业技术人才培养与引进，支持开展湿地科学研究以及技术开发与应用推广，促进湿地保护合作与交流。
并列三项任务
-/
def check_feaebb307d06_10 : Rule := ⟨"市、县（区）人民政府", "加强湿地保护专业技术人才培养与引进", "支持开展湿地科学研究以及技术开发与应用推广", ["促进湿地保护合作与交流"]⟩
theorem rule_feaebb307d06_10 (x : Record) :
    review check_feaebb307d06_10 x = .missing ↔ gap check_feaebb307d06_10 x :=
  missing_iff check_feaebb307d06_10 x
example : tests check_feaebb307d06_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十一条（节选）　市、县（区）人民政府应当统筹协调湿地内的基础设施和公共服务设施建设，引导、扶持湿地周边区域的居民依法、科学利用湿地资源，发展生态产业。
并列三项任务
-/
def check_feaebb307d06_21 : Rule := ⟨"市、县（区）人民政府", "统筹协调湿地内的基础设施和公共服务设施建设", "引导、扶持湿地周边区域的居民依法、科学利用湿地资源", ["发展生态产业"]⟩
theorem rule_feaebb307d06_21 (x : Record) :
    review check_feaebb307d06_21 x = .missing ↔ gap check_feaebb307d06_21 x :=
  missing_iff check_feaebb307d06_21 x
example : tests check_feaebb307d06_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第九条（节选）　市、县（市、区）人民政府应当完善国有企业研究开发投入的考核措施，加强对国有企业研究开发投入的引导和督促。
并列两项任务
-/
def check_9bd25fc7e989_9 : Rule := ⟨"市、县（市、区）人民政府", "完善国有企业研究开发投入的考核措施", "加强对国有企业研究开发投入的引导和督促", []⟩
theorem rule_9bd25fc7e989_9 (x : Record) :
    review check_9bd25fc7e989_9 x = .missing ↔ gap check_9bd25fc7e989_9 x :=
  missing_iff check_9bd25fc7e989_9 x
example : tests check_9bd25fc7e989_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十五条（节选）　市、县（市、区）人民政府应当支持科学技术中介服务机构的建设和科学技术中介服务活动的开展，支持科学技术中介服务机构向服务专业化、功能社会化、组织网络化、运行规范化方向发展。
并列两项任务
-/
def check_9bd25fc7e989_15 : Rule := ⟨"市、县（市、区）人民政府", "支持科学技术中介服务机构的建设和科学技术中介服务活动的开展", "支持科学技术中介服务机构向服务专业化、功能社会化、组织网络化、运行规范化方向发展", []⟩
theorem rule_9bd25fc7e989_15 (x : Record) :
    review check_9bd25fc7e989_15 x = .missing ↔ gap check_9bd25fc7e989_15 x :=
  missing_iff check_9bd25fc7e989_15 x
example : tests check_9bd25fc7e989_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推进创新要素向重点区域、特色产业集聚，支持产业集群建设公共研发平台、检测平台、融资平台和创新服务平台，提高专业化配套协作水平，完善产业链，提升特色产业、优势产业和战略新兴产业集群创新水平。
并列五项任务
-/
def check_9bd25fc7e989_17 : Rule := ⟨"市、县（市、区）人民政府", "推进创新要素向重点区域、特色产业集聚", "支持产业集群建设公共研发平台、检测平台、融资平台和创新服务平台", ["提高专业化配套协作水平", "完善产业链", "提升特色产业、优势产业和战略新兴产业集群创新水平"]⟩
theorem rule_9bd25fc7e989_17 (x : Record) :
    review check_9bd25fc7e989_17 x = .missing ↔ gap check_9bd25fc7e989_17 x :=
  missing_iff check_9bd25fc7e989_17 x
example : tests check_9bd25fc7e989_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十六条（节选）　科研机构、高等院校和企业应当建立鼓励创新创造的激励机制，健全有利于科技人才发挥作用的多种分配方式，规范和完善专业技术职务聘任和岗位聘用制度。
并列三项任务
-/
def check_9bd25fc7e989_26 : Rule := ⟨"科研机构、高等院校和企业", "建立鼓励创新创造的激励机制", "健全有利于科技人才发挥作用的多种分配方式", ["规范和完善专业技术职务聘任和岗位聘用制度"]⟩
theorem rule_9bd25fc7e989_26 (x : Record) :
    review check_9bd25fc7e989_26 x = .missing ↔ gap check_9bd25fc7e989_26 x :=
  missing_iff check_9bd25fc7e989_26 x
example : tests check_9bd25fc7e989_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十四条（节选）　市、县（市、区）人民政府有关部门应当完善财政性科学技术资金使用和管理制度，加强对科学技术项目和资金的管理，提高资金的使用效益。
并列三项任务
-/
def check_9bd25fc7e989_34 : Rule := ⟨"市、县（市、区）人民政府有关部门", "完善财政性科学技术资金使用和管理制度", "加强对科学技术项目和资金的管理", ["提高资金的使用效益"]⟩
theorem rule_9bd25fc7e989_34 (x : Record) :
    review check_9bd25fc7e989_34 x = .missing ↔ gap check_9bd25fc7e989_34 x :=
  missing_iff check_9bd25fc7e989_34 x
example : tests check_9bd25fc7e989_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十条（节选）　市、县（市、区）人民政府应当加强科学技术普及与传播工作，提高公众科学素养和科技文化水平。
并列两项任务
-/
def check_9bd25fc7e989_40 : Rule := ⟨"市、县（市、区）人民政府", "加强科学技术普及与传播工作", "提高公众科学素养和科技文化水平", []⟩
theorem rule_9bd25fc7e989_40 (x : Record) :
    review check_9bd25fc7e989_40 x = .missing ↔ gap check_9bd25fc7e989_40 x :=
  missing_iff check_9bd25fc7e989_40 x
example : tests check_9bd25fc7e989_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十九条（节选）　市、县（市）人民政府应当建立供热联席会议制度，研究、协调、解决涉及供热的重大事项及相关问题。
并列两项任务
-/
def check_1a591a385af0_39 : Rule := ⟨"市、县（市）人民政府", "建立供热联席会议制度", "研究、协调、解决涉及供热的重大事项及相关问题", []⟩
theorem rule_1a591a385af0_39 (x : Record) :
    review check_1a591a385af0_39 x = .missing ↔ gap check_1a591a385af0_39 x :=
  missing_iff check_1a591a385af0_39 x
example : tests check_1a591a385af0_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十四条（节选）　市、县（市）人民政府应当制定供热突发事件应急预案，建立相应的组织指挥系统和资金、物资应急保障体系；
并列两项任务
-/
def check_1a591a385af0_44 : Rule := ⟨"市、县（市）人民政府", "制定供热突发事件应急预案", "建立相应的组织指挥系统和资金、物资应急保障体系", []⟩
theorem rule_1a591a385af0_44 (x : Record) :
    review check_1a591a385af0_44 x = .missing ↔ gap check_1a591a385af0_44 x :=
  missing_iff check_1a591a385af0_44 x
example : tests check_1a591a385af0_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
