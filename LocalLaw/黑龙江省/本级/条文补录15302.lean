import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十六条（节选）　对可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，法律援助机构收到人民法院、人民检察院、公安机关通知后，应当指派具有三年以上相关执业经历的律师担任辩护人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3f7af0b30d0_16 : Rule :=
  ⟨"对可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，法律援助机构收到人民法院、人民检察院、公安机关通知后，", "本分句依上下文确定的适用主体", "", "指派具有三年以上相关执业经历的律师担任辩护人", .duty⟩
theorem rule_f3f7af0b30d0_16 (e : Evidence) :
    review check_f3f7af0b30d0_16 e = outcome check_f3f7af0b30d0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3f7af0b30d0_16.context = .yes ∧ e.party check_f3f7af0b30d0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3f7af0b30d0_16.action = .yes ∧ qualification check_f3f7af0b30d0_16 e = .yes :=
  review_iff check_f3f7af0b30d0_16 e
example : tests check_f3f7af0b30d0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六十四条（节选）　因商品或者服务质量争议需要进行检测、鉴定的，消费者与经营者可以约定委托检测机构、鉴定组织单位；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f56872ff003_64 : Rule :=
  ⟨"因商品或者服务质量争议需要进行检测、鉴定的", "消费者与经营者", "", "约定委托检测机构、鉴定组织单位", .choice⟩
theorem rule_5f56872ff003_64 (e : Evidence) :
    review check_5f56872ff003_64 e = outcome check_5f56872ff003_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f56872ff003_64.context = .yes ∧ e.party check_5f56872ff003_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f56872ff003_64.action = .yes ∧ qualification check_5f56872ff003_64 e = .yes :=
  review_iff check_5f56872ff003_64 e
example : tests check_5f56872ff003_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十七条（节选）　住宅区的物业服务人劝阻、制止占用疏散通道、电动车违规停放、充电等消防安全违法行为，劝阻、制止无效的，应当及时报告有关部门、机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3b514684164_17 : Rule :=
  ⟨"住宅区的物业服务人劝阻、制止占用疏散通道、电动车违规停放、充电等消防安全违法行为，劝阻、制止无效的，", "本分句依上下文确定的适用主体", "及时", "报告有关部门、机构", .duty⟩
theorem rule_b3b514684164_17 (e : Evidence) :
    review check_b3b514684164_17 e = outcome check_b3b514684164_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_17.context = .yes ∧ e.party check_b3b514684164_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_17.action = .yes ∧ qualification check_b3b514684164_17 e = .yes :=
  review_iff check_b3b514684164_17 e
example : tests check_b3b514684164_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十八条（节选）　历史文化建筑的保护责任人，应当按照消防技术标准或者防火安全保障方案，建立健全消防安全管理制度，并根据建筑结构、文物性质等特点，采取有针对性的消防安全措施，消除火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3b514684164_28 : Rule :=
  ⟨"历史文化建筑的保护责任人，", "本分句依上下文确定的适用主体", "", "按照消防技术标准或者防火安全保障方案，建立健全消防安全管理制度，并根据建筑结构、文物性质等特点，采取有针对性的消防安全措施，消除火灾隐患", .duty⟩
theorem rule_b3b514684164_28 (e : Evidence) :
    review check_b3b514684164_28 e = outcome check_b3b514684164_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_28.context = .yes ∧ e.party check_b3b514684164_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_28.action = .yes ∧ qualification check_b3b514684164_28 e = .yes :=
  review_iff check_b3b514684164_28 e
example : tests check_b3b514684164_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第五条（节选）　其他组织或者个人不得进行涉案物价格鉴证。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70c73e77f330_5 : Rule :=
  ⟨"其他组织或者个人", "其他组织或者个人", "", "进行涉案物价格鉴证", .ban⟩
theorem rule_70c73e77f330_5 (e : Evidence) :
    review check_70c73e77f330_5 e = outcome check_70c73e77f330_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_5.context = .yes ∧ e.party check_70c73e77f330_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_5.action = .yes ∧ qualification check_70c73e77f330_5 e = .yes :=
  review_iff check_70c73e77f330_5 e
example : tests check_70c73e77f330_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十二条（节选）　价格鉴证应当自受理委托之日起七日内作出价格鉴证结论；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70c73e77f330_22 : Rule :=
  ⟨"价格鉴证", "本分句依上下文确定的适用主体", "", "自受理委托之日起七日内作出价格鉴证结论", .duty⟩
theorem rule_70c73e77f330_22 (e : Evidence) :
    review check_70c73e77f330_22 e = outcome check_70c73e77f330_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_22.context = .yes ∧ e.party check_70c73e77f330_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_22.action = .yes ∧ qualification check_70c73e77f330_22 e = .yes :=
  review_iff check_70c73e77f330_22 e
example : tests check_70c73e77f330_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十条（节选）　各级采供血机构及医疗机构的工作人员，不得在采供血过程中勒卡献血者和病人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bad8bc0616e_30 : Rule :=
  ⟨"各级采供血机构及医疗机构的工作人员，", "本分句依上下文确定的适用主体", "", "在采供血过程中勒卡献血者和病人", .ban⟩
theorem rule_0bad8bc0616e_30 (e : Evidence) :
    review check_0bad8bc0616e_30 e = outcome check_0bad8bc0616e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_30.context = .yes ∧ e.party check_0bad8bc0616e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_30.action = .yes ∧ qualification check_0bad8bc0616e_30 e = .yes :=
  review_iff check_0bad8bc0616e_30 e
example : tests check_0bad8bc0616e_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十五条（节选）　医疗机构不得为用血者提供虚假证明。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bad8bc0616e_35 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "为用血者提供虚假证明", .ban⟩
theorem rule_0bad8bc0616e_35 (e : Evidence) :
    review check_0bad8bc0616e_35 e = outcome check_0bad8bc0616e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_35.context = .yes ∧ e.party check_0bad8bc0616e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_35.action = .yes ∧ qualification check_0bad8bc0616e_35 e = .yes :=
  review_iff check_0bad8bc0616e_35 e
example : tests check_0bad8bc0616e_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十三条（节选）　电力设施所有人或者其委托的管理人应当对所管理的电力设施定期进行巡视和维护，及时排除故障，处理事故。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6609f2a8cf6b_23 : Rule :=
  ⟨"电力设施所有人或者其委托的管理人", "电力设施所有人或者其委托的管理人", "", "对所管理的电力设施定期进行巡视和维护，及时排除故障，处理事故", .duty⟩
theorem rule_6609f2a8cf6b_23 (e : Evidence) :
    review check_6609f2a8cf6b_23 e = outcome check_6609f2a8cf6b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6609f2a8cf6b_23.context = .yes ∧ e.party check_6609f2a8cf6b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6609f2a8cf6b_23.action = .yes ∧ qualification check_6609f2a8cf6b_23 e = .yes :=
  review_iff check_6609f2a8cf6b_23 e
example : tests check_6609f2a8cf6b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十二条（节选）　任何单位和个人不得对畜禽和畜禽产品注水或者注入其他物质；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ad135230c5a_22 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对畜禽和畜禽产品注水或者注入其他物质", .ban⟩
theorem rule_3ad135230c5a_22 (e : Evidence) :
    review check_3ad135230c5a_22 e = outcome check_3ad135230c5a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ad135230c5a_22.context = .yes ∧ e.party check_3ad135230c5a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ad135230c5a_22.action = .yes ∧ qualification check_3ad135230c5a_22 e = .yes :=
  review_iff check_3ad135230c5a_22 e
example : tests check_3ad135230c5a_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十七条（节选）　油气勘探开发单位进行钻井时，应当使用密闭钻井液循环罐等设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1b3c5ba3ab0_17 : Rule :=
  ⟨"油气勘探开发单位进行钻井时，", "本分句依上下文确定的适用主体", "", "使用密闭钻井液循环罐等设备", .duty⟩
theorem rule_e1b3c5ba3ab0_17 (e : Evidence) :
    review check_e1b3c5ba3ab0_17 e = outcome check_e1b3c5ba3ab0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1b3c5ba3ab0_17.context = .yes ∧ e.party check_e1b3c5ba3ab0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1b3c5ba3ab0_17.action = .yes ∧ qualification check_e1b3c5ba3ab0_17 e = .yes :=
  review_iff check_e1b3c5ba3ab0_17 e
example : tests check_e1b3c5ba3ab0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十九条（节选）　已建井场的土油池应当按照所在地市级以上人民政府的统一规划逐步进行整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1b3c5ba3ab0_19 : Rule :=
  ⟨"已建井场的土油池", "本分句依上下文确定的适用主体", "", "按照所在地市级以上人民政府的统一规划逐步进行整改", .duty⟩
theorem rule_e1b3c5ba3ab0_19 (e : Evidence) :
    review check_e1b3c5ba3ab0_19 e = outcome check_e1b3c5ba3ab0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1b3c5ba3ab0_19.context = .yes ∧ e.party check_e1b3c5ba3ab0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1b3c5ba3ab0_19.action = .yes ∧ qualification check_e1b3c5ba3ab0_19 e = .yes :=
  review_iff check_e1b3c5ba3ab0_19 e
example : tests check_e1b3c5ba3ab0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十五条（节选）　油气勘探开发单位使用放射源的，应当加强在分装、使用、运输、储存过程中的管理，防止丢失、被盗或者操作事故发生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1b3c5ba3ab0_25 : Rule :=
  ⟨"油气勘探开发单位使用放射源的，", "本分句依上下文确定的适用主体", "", "加强在分装、使用、运输、储存过程中的管理，防止丢失、被盗或者操作事故发生", .duty⟩
theorem rule_e1b3c5ba3ab0_25 (e : Evidence) :
    review check_e1b3c5ba3ab0_25 e = outcome check_e1b3c5ba3ab0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1b3c5ba3ab0_25.context = .yes ∧ e.party check_e1b3c5ba3ab0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1b3c5ba3ab0_25.action = .yes ∧ qualification check_e1b3c5ba3ab0_25 e = .yes :=
  review_iff check_e1b3c5ba3ab0_25 e
example : tests check_e1b3c5ba3ab0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十七条（节选）　运输易挥发、易扬散、易泄漏的油气勘探开发原料或者产品，应当使用密闭运输工具或者采取有效防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1b3c5ba3ab0_27 : Rule :=
  ⟨"运输易挥发、易扬散、易泄漏的油气勘探开发原料或者产品，", "本分句依上下文确定的适用主体", "", "使用密闭运输工具或者采取有效防护措施", .duty⟩
theorem rule_e1b3c5ba3ab0_27 (e : Evidence) :
    review check_e1b3c5ba3ab0_27 e = outcome check_e1b3c5ba3ab0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1b3c5ba3ab0_27.context = .yes ∧ e.party check_e1b3c5ba3ab0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1b3c5ba3ab0_27.action = .yes ∧ qualification check_e1b3c5ba3ab0_27 e = .yes :=
  review_iff check_e1b3c5ba3ab0_27 e
example : tests check_e1b3c5ba3ab0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第六条（节选）　油气田和输油气管道及其附属设施所在地的人民政府（以下简称有关人民政府）及其公安等部门，油气企业、新闻媒体以及社区居民委员会和村民委员会应当开展油气田治安保卫法制宣传教育和相关知识的普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99e94f673fd2_6 : Rule :=
  ⟨"油气田和输油气管道及其附属设施所在地的人民政府（以下简称有关人民政府）及其公安等部门", "油气企业、新闻媒体以及社区居民委员会和村民委员会", "", "开展油气田治安保卫法制宣传教育和相关知识的普及活动", .duty⟩
theorem rule_99e94f673fd2_6 (e : Evidence) :
    review check_99e94f673fd2_6 e = outcome check_99e94f673fd2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e94f673fd2_6.context = .yes ∧ e.party check_99e94f673fd2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e94f673fd2_6.action = .yes ∧ qualification check_99e94f673fd2_6 e = .yes :=
  review_iff check_99e94f673fd2_6 e
example : tests check_99e94f673fd2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十四条（节选）　采矿权人领取采矿许可证后，大型矿山在２年内，中型矿山在１年内，小型矿山在６个月内，应当进行矿山建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ec45ceee83f_24 : Rule :=
  ⟨"采矿权人领取采矿许可证后，大型矿山在２年内，中型矿山在１年内，小型矿山在６个月内，", "本分句依上下文确定的适用主体", "", "进行矿山建设", .duty⟩
theorem rule_0ec45ceee83f_24 (e : Evidence) :
    review check_0ec45ceee83f_24 e = outcome check_0ec45ceee83f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ec45ceee83f_24.context = .yes ∧ e.party check_0ec45ceee83f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ec45ceee83f_24.action = .yes ∧ qualification check_0ec45ceee83f_24 e = .yes :=
  review_iff check_0ec45ceee83f_24 e
example : tests check_0ec45ceee83f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第十九条（节选）　采集、归集自然人公共信用信息，应当以公民身份号码作为关联匹配的标识；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d20dc786b57_19 : Rule :=
  ⟨"采集、归集自然人公共信用信息，", "本分句依上下文确定的适用主体", "", "以公民身份号码作为关联匹配的标识", .duty⟩
theorem rule_2d20dc786b57_19 (e : Evidence) :
    review check_2d20dc786b57_19 e = outcome check_2d20dc786b57_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d20dc786b57_19.context = .yes ∧ e.party check_2d20dc786b57_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d20dc786b57_19.action = .yes ∧ qualification check_2d20dc786b57_19 e = .yes :=
  review_iff check_2d20dc786b57_19 e
example : tests check_2d20dc786b57_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四条（节选）　社会治安综合治理应当坚持打防结合、预防为主、专门机关工作与群防群治相结合的方针，实行谁主管、谁负责的原则和条块结合、以块为主的属地管理原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_4 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "坚持打防结合、预防为主、专门机关工作与群防群治相结合的方针，实行谁主管、谁负责的原则和条块结合、以块为主的属地管理原则", .duty⟩
theorem rule_ee201675896d_4 (e : Evidence) :
    review check_ee201675896d_4 e = outcome check_ee201675896d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_4.context = .yes ∧ e.party check_ee201675896d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_4.action = .yes ∧ qualification check_ee201675896d_4 e = .yes :=
  review_iff check_ee201675896d_4 e
example : tests check_ee201675896d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第八条（节选）　审判机关、检察机关和公安、司法行政机关，应当依照法定职责，在社会治安综合治理中发挥主要作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_8 : Rule :=
  ⟨"审判机关、检察机关和公安、司法行政机关，", "本分句依上下文确定的适用主体", "", "依照法定职责，在社会治安综合治理中发挥主要作用", .duty⟩
theorem rule_ee201675896d_8 (e : Evidence) :
    review check_ee201675896d_8 e = outcome check_ee201675896d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_8.context = .yes ∧ e.party check_ee201675896d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_8.action = .yes ∧ qualification check_ee201675896d_8 e = .yes :=
  review_iff check_ee201675896d_8 e
example : tests check_ee201675896d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十条（节选）　社会治安综合治理委员会实行委员分工负责制和专门工作小组机制，各成员单位应当各司其职、各负其责，建立密切配合、互相协调的工作制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_10 : Rule :=
  ⟨"社会治安综合治理委员会实行委员分工负责制和专门工作小组机制", "各成员单位", "", "各司其职、各负其责，建立密切配合、互相协调的工作制度", .duty⟩
theorem rule_ee201675896d_10 (e : Evidence) :
    review check_ee201675896d_10 e = outcome check_ee201675896d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_10.context = .yes ∧ e.party check_ee201675896d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_10.action = .yes ∧ qualification check_ee201675896d_10 e = .yes :=
  review_iff check_ee201675896d_10 e
example : tests check_ee201675896d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十八条（节选）　防范和处理邪教管理部门应当防范控制邪教组织的聚集滋事活动，会同相关部门依法打击邪教人员的违法犯罪活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_18 : Rule :=
  ⟨"防范和处理邪教管理部门", "防范和处理邪教管理部门", "", "防范控制邪教组织的聚集滋事活动，会同相关部门依法打击邪教人员的违法犯罪活动", .duty⟩
theorem rule_ee201675896d_18 (e : Evidence) :
    review check_ee201675896d_18 e = outcome check_ee201675896d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_18.context = .yes ∧ e.party check_ee201675896d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_18.action = .yes ∧ qualification check_ee201675896d_18 e = .yes :=
  review_iff check_ee201675896d_18 e
example : tests check_ee201675896d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十条（节选）　民政部门应当抓好基层政权和自治组织建设，指导社区居民自治章程、居民公约、村规民约的制定和执行，发挥群众自治组织在化解社会矛盾、维护公共安全和社会稳定方面的作用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_20 : Rule :=
  ⟨"民政部门", "民政部门", "", "抓好基层政权和自治组织建设，指导社区居民自治章程、居民公约、村规民约的制定和执行，发挥群众自治组织在化解社会矛盾、维护公共安全和社会稳定方面的作用", .duty⟩
theorem rule_ee201675896d_20 (e : Evidence) :
    review check_ee201675896d_20 e = outcome check_ee201675896d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_20.context = .yes ∧ e.party check_ee201675896d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_20.action = .yes ∧ qualification check_ee201675896d_20 e = .yes :=
  review_iff check_ee201675896d_20 e
example : tests check_ee201675896d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十八条（节选）　供水、供电、供热、燃油、燃气等行业主管部门应当加强对设施的安全管护工作，严格防范措施，协同有关部门打击危害公共安全的违法犯罪活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee201675896d_28 : Rule :=
  ⟨"供水、供电、供热、燃油、燃气等行业主管部门", "供水、供电、供热、燃油、燃气等行业主管部门", "", "加强对设施的安全管护工作，严格防范措施，协同有关部门打击危害公共安全的违法犯罪活动", .duty⟩
theorem rule_ee201675896d_28 (e : Evidence) :
    review check_ee201675896d_28 e = outcome check_ee201675896d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_28.context = .yes ∧ e.party check_ee201675896d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_28.action = .yes ∧ qualification check_ee201675896d_28 e = .yes :=
  review_iff check_ee201675896d_28 e
example : tests check_ee201675896d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十一条（节选）　各类调解组织的调解人员与一方当事人有利害关系的，应当回避；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_982cf178c284_51 : Rule :=
  ⟨"各类调解组织的调解人员与一方当事人有利害关系的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_982cf178c284_51 (e : Evidence) :
    review check_982cf178c284_51 e = outcome check_982cf178c284_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_982cf178c284_51.context = .yes ∧ e.party check_982cf178c284_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_982cf178c284_51.action = .yes ∧ qualification check_982cf178c284_51 e = .yes :=
  review_iff check_982cf178c284_51 e
example : tests check_982cf178c284_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第八条（节选）　各级人民政府应当对志愿者组织、志愿者、社会工作者，以及其他单位和个人进行指导、培训，提供必要的工作条件，对作出突出贡献的单位、集体和个人，按照国家有关规定给予表彰、奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2c9fc2b78f2_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "对志愿者组织、志愿者、社会工作者，以及其他单位和个人进行指导、培训，提供必要的工作条件，对作出突出贡献的单位、集体和个人，按照国家有关规定给予表彰、奖励", .duty⟩
theorem rule_f2c9fc2b78f2_8 (e : Evidence) :
    review check_f2c9fc2b78f2_8 e = outcome check_f2c9fc2b78f2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_8.context = .yes ∧ e.party check_f2c9fc2b78f2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_8.action = .yes ∧ qualification check_f2c9fc2b78f2_8 e = .yes :=
  review_iff check_f2c9fc2b78f2_8 e
example : tests check_f2c9fc2b78f2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十五条（节选）　单位种植、选育和个人种植工业用大麻，应当在种植后十个工作日内向种植地县级人民政府公安机关备案，提供认定种子或者品种来源凭证，说明种植面积、种植区域、用途等情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2c9fc2b78f2_25 : Rule :=
  ⟨"单位种植、选育和个人种植工业用大麻，", "本分句依上下文确定的适用主体", "", "在种植后十个工作日内向种植地县级人民政府公安机关备案，提供认定种子或者品种来源凭证，说明种植面积、种植区域、用途等情况", .duty⟩
theorem rule_f2c9fc2b78f2_25 (e : Evidence) :
    review check_f2c9fc2b78f2_25 e = outcome check_f2c9fc2b78f2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_25.context = .yes ∧ e.party check_f2c9fc2b78f2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_25.action = .yes ∧ qualification check_f2c9fc2b78f2_25 e = .yes :=
  review_iff check_f2c9fc2b78f2_25 e
example : tests check_f2c9fc2b78f2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第十三条（节选）　中小学校应当根据需要组织学生参观科技馆、博物馆等科普教育基地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fb3084b58f7_13 : Rule :=
  ⟨"中小学校", "中小学校", "", "根据需要组织学生参观科技馆、博物馆等科普教育基地", .duty⟩
theorem rule_5fb3084b58f7_13 (e : Evidence) :
    review check_5fb3084b58f7_13 e = outcome check_5fb3084b58f7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fb3084b58f7_13.context = .yes ∧ e.party check_5fb3084b58f7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fb3084b58f7_13.action = .yes ∧ qualification check_5fb3084b58f7_13 e = .yes :=
  review_iff check_5fb3084b58f7_13 e
example : tests check_5fb3084b58f7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十二条（节选）　科研机构、高等院校应当组织科技工作者和教师、学生开展科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fb3084b58f7_32 : Rule :=
  ⟨"科研机构、高等院校", "本分句依上下文确定的适用主体", "", "组织科技工作者和教师、学生开展科普活动", .duty⟩
theorem rule_5fb3084b58f7_32 (e : Evidence) :
    review check_5fb3084b58f7_32 e = outcome check_5fb3084b58f7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fb3084b58f7_32.context = .yes ∧ e.party check_5fb3084b58f7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fb3084b58f7_32.action = .yes ∧ qualification check_5fb3084b58f7_32 e = .yes :=
  review_iff check_5fb3084b58f7_32 e
example : tests check_5fb3084b58f7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第七条（节选）　县级以上人民政府应当制定科学技术普及事业发展规划，加强科学技术普及场馆、设施的建设和管理，鼓励和扶持社会力量兴办科学技术普及事业，加强科学技术普及培训和资源开发，开展全民科学素质教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93e5f2919bfa_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定科学技术普及事业发展规划，加强科学技术普及场馆、设施的建设和管理，鼓励和扶持社会力量兴办科学技术普及事业，加强科学技术普及培训和资源开发，开展全民科学素质教育", .duty⟩
theorem rule_93e5f2919bfa_7 (e : Evidence) :
    review check_93e5f2919bfa_7 e = outcome check_93e5f2919bfa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_93e5f2919bfa_7.context = .yes ∧ e.party check_93e5f2919bfa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93e5f2919bfa_7.action = .yes ∧ qualification check_93e5f2919bfa_7 e = .yes :=
  review_iff check_93e5f2919bfa_7 e
example : tests check_93e5f2919bfa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第五十四条（节选）　利用财政性资金设立的科学技术计划项目所取得的科学技术成果，项目承担者应当在项目结题之后三个月内向立项部门报送成果信息及其技术转移情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93e5f2919bfa_54 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目所取得的科学技术成果，项目承担者", "本分句依上下文确定的适用主体", "", "在项目结题之后三个月内向立项部门报送成果信息及其技术转移情况", .duty⟩
theorem rule_93e5f2919bfa_54 (e : Evidence) :
    review check_93e5f2919bfa_54 e = outcome check_93e5f2919bfa_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_93e5f2919bfa_54.context = .yes ∧ e.party check_93e5f2919bfa_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93e5f2919bfa_54.action = .yes ∧ qualification check_93e5f2919bfa_54 e = .yes :=
  review_iff check_93e5f2919bfa_54 e
example : tests check_93e5f2919bfa_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十八条（节选）　各级人民政府应当制定政策和采取措施，对农村劳动力和回乡初中毕业生进行职业教育，培养农村科技骨干，推广农村实用技术；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98b9df1fa250_18 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "制定政策和采取措施，对农村劳动力和回乡初中毕业生进行职业教育，培养农村科技骨干，推广农村实用技术", .duty⟩
theorem rule_98b9df1fa250_18 (e : Evidence) :
    review check_98b9df1fa250_18 e = outcome check_98b9df1fa250_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_18.context = .yes ∧ e.party check_98b9df1fa250_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_18.action = .yes ∧ qualification check_98b9df1fa250_18 e = .yes :=
  review_iff check_98b9df1fa250_18 e
example : tests check_98b9df1fa250_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十四条（节选）　各级教育、劳动和社会保障行政部门应当支持职业学校及培训机构的教育教学改革、建立质量检测和评估制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98b9df1fa250_24 : Rule :=
  ⟨"各级教育、劳动和社会保障行政部门", "各级教育、劳动和社会保障行政部门", "", "支持职业学校及培训机构的教育教学改革、建立质量检测和评估制度", .duty⟩
theorem rule_98b9df1fa250_24 (e : Evidence) :
    review check_98b9df1fa250_24 e = outcome check_98b9df1fa250_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_24.context = .yes ∧ e.party check_98b9df1fa250_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_24.action = .yes ∧ qualification check_98b9df1fa250_24 e = .yes :=
  review_iff check_98b9df1fa250_24 e
example : tests check_98b9df1fa250_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十二条（节选）　人民法院委派、委托的调解案件，因客观原因当事人无法自行收集相关证据的，经调解组织申请，人民法院可以协助调查取证或者批准调解组织向有关单位或者个人调查收集相关证据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_018ffe94b876_52 : Rule :=
  ⟨"人民法院委派、委托的调解案件，因客观原因当事人无法自行收集相关证据的，经调解组织申请", "人民法院", "", "协助调查取证或者批准调解组织向有关单位或者个人调查收集相关证据", .choice⟩
theorem rule_018ffe94b876_52 (e : Evidence) :
    review check_018ffe94b876_52 e = outcome check_018ffe94b876_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_018ffe94b876_52.context = .yes ∧ e.party check_018ffe94b876_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018ffe94b876_52.action = .yes ∧ qualification check_018ffe94b876_52 e = .yes :=
  review_iff check_018ffe94b876_52 e
example : tests check_018ffe94b876_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第六十条（节选）　人民调解员因从事调解工作致伤致残的，当地人民政府应当比照公职人员因公伤残的有关规定，提供必要的医疗、生活救助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_018ffe94b876_60 : Rule :=
  ⟨"人民调解员因从事调解工作致伤致残的", "当地人民政府", "", "比照公职人员因公伤残的有关规定，提供必要的医疗、生活救助", .duty⟩
theorem rule_018ffe94b876_60 (e : Evidence) :
    review check_018ffe94b876_60 e = outcome check_018ffe94b876_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_018ffe94b876_60.context = .yes ∧ e.party check_018ffe94b876_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018ffe94b876_60.action = .yes ∧ qualification check_018ffe94b876_60 e = .yes :=
  review_iff check_018ffe94b876_60 e
example : tests check_018ffe94b876_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第五条（节选）　边境地区国有企事业单位以及乡镇人民政府、街道办事处、村（居）民委员会和城乡社区应当配合有关部门开展边境管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_745591c921d2_5 : Rule :=
  ⟨"边境地区国有企事业单位以及乡镇人民政府、街道办事处、村（居）民委员会和城乡社区", "本分句依上下文确定的适用主体", "", "配合有关部门开展边境管理工作", .duty⟩
theorem rule_745591c921d2_5 (e : Evidence) :
    review check_745591c921d2_5 e = outcome check_745591c921d2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_745591c921d2_5.context = .yes ∧ e.party check_745591c921d2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_745591c921d2_5.action = .yes ∧ qualification check_745591c921d2_5 e = .yes :=
  review_iff check_745591c921d2_5 e
example : tests check_745591c921d2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十二条（节选）　出入边境管理区的人员应当按照国家有关规定持合法有效证件，接受所在地移民管理机构、公安机关的检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_745591c921d2_12 : Rule :=
  ⟨"出入边境管理区的人员", "出入边境管理区的人员", "", "按照国家有关规定持合法有效证件，接受所在地移民管理机构、公安机关的检查", .duty⟩
theorem rule_745591c921d2_12 (e : Evidence) :
    review check_745591c921d2_12 e = outcome check_745591c921d2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_745591c921d2_12.context = .yes ∧ e.party check_745591c921d2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_745591c921d2_12.action = .yes ∧ qualification check_745591c921d2_12 e = .yes :=
  review_iff check_745591c921d2_12 e
example : tests check_745591c921d2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十二条（节选）　船舶和人员进入界河（江、湖）活动的，应当由有关主管部门批准或者备案，向所在地公安机关报告，并接受查验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_745591c921d2_22 : Rule :=
  ⟨"船舶和人员进入界河（江、湖）活动的，", "本分句依上下文确定的适用主体", "", "由有关主管部门批准或者备案，向所在地公安机关报告，并接受查验", .duty⟩
theorem rule_745591c921d2_22 (e : Evidence) :
    review check_745591c921d2_22 e = outcome check_745591c921d2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_745591c921d2_22.context = .yes ∧ e.party check_745591c921d2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_745591c921d2_22.action = .yes ∧ qualification check_745591c921d2_22 e = .yes :=
  review_iff check_745591c921d2_22 e
example : tests check_745591c921d2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十五条（节选）　新闻媒体应当经常对公众发布交通安全公益广告，宣传交通安全知识，及时无偿公布公安机关交通管理部门和交通运输部门的重大交通管理信息以及气象部门提供的影响道路交通安全的恶劣气象条件信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_15 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "经常对公众发布交通安全公益广告，宣传交通安全知识，及时无偿公布公安机关交通管理部门和交通运输部门的重大交通管理信息以及气象部门提供的影响道路交通安全的恶劣气象条件信息", .duty⟩
theorem rule_d3f68cd1e21b_15 (e : Evidence) :
    review check_d3f68cd1e21b_15 e = outcome check_d3f68cd1e21b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_15.context = .yes ∧ e.party check_d3f68cd1e21b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_15.action = .yes ∧ qualification check_d3f68cd1e21b_15 e = .yes :=
  review_iff check_d3f68cd1e21b_15 e
example : tests check_d3f68cd1e21b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十六条（节选）　遇有雨、雪、雾、霾、沙尘、冰雹等恶劣气象条件时，公安机关交通管理、交通运输和城市管理等部门应当依据各自职责在急弯、陡坡、低洼、桥梁、隧道、临崖、临水等易发生交通事故路段增派执法人员和专业工作人员，疏导交通，排除道路安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_16 : Rule :=
  ⟨"遇有雨、雪、雾、霾、沙尘、冰雹等恶劣气象条件时", "公安机关交通管理、交通运输和城市管理等部门", "", "依据各自职责在急弯、陡坡、低洼、桥梁、隧道、临崖、临水等易发生交通事故路段增派执法人员和专业工作人员，疏导交通，排除道路安全隐患", .duty⟩
theorem rule_d3f68cd1e21b_16 (e : Evidence) :
    review check_d3f68cd1e21b_16 e = outcome check_d3f68cd1e21b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_16.context = .yes ∧ e.party check_d3f68cd1e21b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_16.action = .yes ∧ qualification check_d3f68cd1e21b_16 e = .yes :=
  review_iff check_d3f68cd1e21b_16 e
example : tests check_d3f68cd1e21b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十七条（节选）　交通事故多发单位和交通事故多发道路的经营管理单位，应当分析事故原因，采取整改措施，消除交通安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_17 : Rule :=
  ⟨"交通事故多发单位和交通事故多发道路的经营管理单位，", "本分句依上下文确定的适用主体", "", "分析事故原因，采取整改措施，消除交通安全隐患", .duty⟩
theorem rule_d3f68cd1e21b_17 (e : Evidence) :
    review check_d3f68cd1e21b_17 e = outcome check_d3f68cd1e21b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_17.context = .yes ∧ e.party check_d3f68cd1e21b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_17.action = .yes ∧ qualification check_d3f68cd1e21b_17 e = .yes :=
  review_iff check_d3f68cd1e21b_17 e
example : tests check_d3f68cd1e21b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第二十一条（节选）　报废机动车回收企业对报废机动车应当登记所有人身份证明和机动车号牌、发动机号码、车架号码等信息，向当事人提供机动车报废回收证明，并在规定的时限内到公安机关交通管理部门办理注销登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_21 : Rule :=
  ⟨"报废机动车回收企业对报废机动车", "本分句依上下文确定的适用主体", "", "登记所有人身份证明和机动车号牌、发动机号码、车架号码等信息，向当事人提供机动车报废回收证明，并在规定的时限内到公安机关交通管理部门办理注销登记", .duty⟩
theorem rule_d3f68cd1e21b_21 (e : Evidence) :
    review check_d3f68cd1e21b_21 e = outcome check_d3f68cd1e21b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_21.context = .yes ∧ e.party check_d3f68cd1e21b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_21.action = .yes ∧ qualification check_d3f68cd1e21b_21 e = .yes :=
  review_iff check_d3f68cd1e21b_21 e
example : tests check_d3f68cd1e21b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十三条（节选）　大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段可以施划收费停车泊位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_63 : Rule :=
  ⟨"大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段", "本分句依上下文确定的适用主体", "", "施划收费停车泊位", .choice⟩
theorem rule_d3f68cd1e21b_63 (e : Evidence) :
    review check_d3f68cd1e21b_63 e = outcome check_d3f68cd1e21b_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_63.context = .yes ∧ e.party check_d3f68cd1e21b_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_63.action = .yes ∧ qualification check_d3f68cd1e21b_63 e = .yes :=
  review_iff check_d3f68cd1e21b_63 e
example : tests check_d3f68cd1e21b_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十五条（节选）　对使用率高的停车泊位，交通警察或者停车泊位管理者应当采用合理便捷的方式告知停车泊位的使用情况，引导驾驶人便捷停车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_65 : Rule :=
  ⟨"对使用率高的停车泊位，交通警察或者停车泊位管理者", "本分句依上下文确定的适用主体", "", "采用合理便捷的方式告知停车泊位的使用情况，引导驾驶人便捷停车", .duty⟩
theorem rule_d3f68cd1e21b_65 (e : Evidence) :
    review check_d3f68cd1e21b_65 e = outcome check_d3f68cd1e21b_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_65.context = .yes ∧ e.party check_d3f68cd1e21b_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_65.action = .yes ∧ qualification check_d3f68cd1e21b_65 e = .yes :=
  review_iff check_d3f68cd1e21b_65 e
example : tests check_d3f68cd1e21b_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十七条（节选）　开辟和调整公共汽车、公路长途客车在城市道路上的行驶路线或者停靠站点，有关行政主管部门在批准前，应当征求公安机关交通管理部门意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_67 : Rule :=
  ⟨"开辟和调整公共汽车、公路长途客车在城市道路上的行驶路线或者停靠站点，有关行政主管部门在批准前，", "本分句依上下文确定的适用主体", "", "征求公安机关交通管理部门意见", .duty⟩
theorem rule_d3f68cd1e21b_67 (e : Evidence) :
    review check_d3f68cd1e21b_67 e = outcome check_d3f68cd1e21b_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_67.context = .yes ∧ e.party check_d3f68cd1e21b_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_67.action = .yes ∧ qualification check_d3f68cd1e21b_67 e = .yes :=
  review_iff check_d3f68cd1e21b_67 e
example : tests check_d3f68cd1e21b_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十九条（节选）　交通警察执行特别勤务应当严格按照警卫级别履行职责，在确保被警卫车辆安全通过的前提下，减少对社会车辆和行人的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_119 : Rule :=
  ⟨"交通警察执行特别勤务", "本分句依上下文确定的适用主体", "", "严格按照警卫级别履行职责，在确保被警卫车辆安全通过的前提下，减少对社会车辆和行人的影响", .duty⟩
theorem rule_d3f68cd1e21b_119 (e : Evidence) :
    review check_d3f68cd1e21b_119 e = outcome check_d3f68cd1e21b_119.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_119.context = .yes ∧ e.party check_d3f68cd1e21b_119.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_119.action = .yes ∧ qualification check_d3f68cd1e21b_119 e = .yes :=
  review_iff check_d3f68cd1e21b_119 e
example : tests check_d3f68cd1e21b_119 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十五条（节选）　公安机关交通管理部门及其交通警察拖拽违法车辆，应当在拖拽地点将车辆存放场地和接受处理的地点采取有效方式通知驾驶人，同时报“110”指挥中心，以便于当事人查询。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3f68cd1e21b_125 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察拖拽违法车辆，", "本分句依上下文确定的适用主体", "", "在拖拽地点将车辆存放场地和接受处理的地点采取有效方式通知驾驶人，同时报“110”指挥中心，以便于当事人查询", .duty⟩
theorem rule_d3f68cd1e21b_125 (e : Evidence) :
    review check_d3f68cd1e21b_125 e = outcome check_d3f68cd1e21b_125.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_125.context = .yes ∧ e.party check_d3f68cd1e21b_125.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_125.action = .yes ∧ qualification check_d3f68cd1e21b_125 e = .yes :=
  review_iff check_d3f68cd1e21b_125 e
example : tests check_d3f68cd1e21b_125 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十四条（节选）　道路危险货物运输经营者对重复使用的危险货物包装物、容器，在重复使用前应当进行检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12453068b92d_34 : Rule :=
  ⟨"道路危险货物运输经营者对重复使用的危险货物包装物、容器，在重复使用前", "本分句依上下文确定的适用主体", "", "进行检查", .duty⟩
theorem rule_12453068b92d_34 (e : Evidence) :
    review check_12453068b92d_34 e = outcome check_12453068b92d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_12453068b92d_34.context = .yes ∧ e.party check_12453068b92d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12453068b92d_34.action = .yes ∧ qualification check_12453068b92d_34 e = .yes :=
  review_iff check_12453068b92d_34 e
example : tests check_12453068b92d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五十六条（节选）　道路运输和道路运输相关业务经营者是道路运输安全的责任主体，应当建立和落实道路运输安全制度，开展从业人员安全教育培训，排查事故隐患，采取有效预防措施，保证道路运输安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12453068b92d_56 : Rule :=
  ⟨"道路运输和道路运输相关业务经营者是道路运输安全的责任主体，", "本分句依上下文确定的适用主体", "", "建立和落实道路运输安全制度，开展从业人员安全教育培训，排查事故隐患，采取有效预防措施，保证道路运输安全", .duty⟩
theorem rule_12453068b92d_56 (e : Evidence) :
    review check_12453068b92d_56 e = outcome check_12453068b92d_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_12453068b92d_56.context = .yes ∧ e.party check_12453068b92d_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12453068b92d_56.action = .yes ∧ qualification check_12453068b92d_56 e = .yes :=
  review_iff check_12453068b92d_56 e
example : tests check_12453068b92d_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十一条（节选）　捐献人办理遗体和眼角膜捐献登记手续时，应当提供有效身份证件和有关证明材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2890d68474e8_11 : Rule :=
  ⟨"捐献人办理遗体和眼角膜捐献登记手续时，", "本分句依上下文确定的适用主体", "", "提供有效身份证件和有关证明材料", .duty⟩
theorem rule_2890d68474e8_11 (e : Evidence) :
    review check_2890d68474e8_11 e = outcome check_2890d68474e8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_11.context = .yes ∧ e.party check_2890d68474e8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_11.action = .yes ∧ qualification check_2890d68474e8_11 e = .yes :=
  review_iff check_2890d68474e8_11 e
example : tests check_2890d68474e8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十二条（节选）　邮政企业、快递企业应当依法建立并执行邮件、快件收寄验视制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1189bf0ba1b8_42 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "依法", "建立并执行邮件、快件收寄验视制度", .duty⟩
theorem rule_1189bf0ba1b8_42 (e : Evidence) :
    review check_1189bf0ba1b8_42 e = outcome check_1189bf0ba1b8_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1189bf0ba1b8_42.context = .yes ∧ e.party check_1189bf0ba1b8_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1189bf0ba1b8_42.action = .yes ∧ qualification check_1189bf0ba1b8_42 e = .yes :=
  review_iff check_1189bf0ba1b8_42 e
example : tests check_1189bf0ba1b8_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十四条（节选）　邮政管理机构、公安机关、国家安全机关和海关应当相互配合，建立健全安全保障机制，加强对邮政通信与信息安全的监督管理，确保邮政通信与信息安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1189bf0ba1b8_44 : Rule :=
  ⟨"邮政管理机构、公安机关、国家安全机关和海关", "本分句依上下文确定的适用主体", "", "相互配合，建立健全安全保障机制，加强对邮政通信与信息安全的监督管理，确保邮政通信与信息安全", .duty⟩
theorem rule_1189bf0ba1b8_44 (e : Evidence) :
    review check_1189bf0ba1b8_44 e = outcome check_1189bf0ba1b8_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1189bf0ba1b8_44.context = .yes ∧ e.party check_1189bf0ba1b8_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1189bf0ba1b8_44.action = .yes ∧ qualification check_1189bf0ba1b8_44 e = .yes :=
  review_iff check_1189bf0ba1b8_44 e
example : tests check_1189bf0ba1b8_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十四条（节选）　以野生动物为主要内容的旅游、观赏、摄影、摄像等活动，应当依法进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee7c0d77968_14 : Rule :=
  ⟨"以野生动物为主要内容的旅游、观赏、摄影、摄像等活动，", "本分句依上下文确定的适用主体", "", "依法进行", .duty⟩
theorem rule_1ee7c0d77968_14 (e : Evidence) :
    review check_1ee7c0d77968_14 e = outcome check_1ee7c0d77968_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee7c0d77968_14.context = .yes ∧ e.party check_1ee7c0d77968_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee7c0d77968_14.action = .yes ∧ qualification check_1ee7c0d77968_14 e = .yes :=
  review_iff check_1ee7c0d77968_14 e
example : tests check_1ee7c0d77968_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十条（节选）　经批准出售、购买、利用国家重点保护野生动物及其制品的，应当按照规定取得和使用专用标识，并建立档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee7c0d77968_20 : Rule :=
  ⟨"经批准出售、购买、利用国家重点保护野生动物及其制品的，", "本分句依上下文确定的适用主体", "", "按照规定取得和使用专用标识，并建立档案", .duty⟩
theorem rule_1ee7c0d77968_20 (e : Evidence) :
    review check_1ee7c0d77968_20 e = outcome check_1ee7c0d77968_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee7c0d77968_20.context = .yes ∧ e.party check_1ee7c0d77968_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee7c0d77968_20.action = .yes ∧ qualification check_1ee7c0d77968_20 e = .yes :=
  review_iff check_1ee7c0d77968_20 e
example : tests check_1ee7c0d77968_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第五条（节选）　县级以上负责野生药材资源保护工作的部门以及有关部门应当按照各自职责做好野生药材资源保护相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37a3203e9b91_5 : Rule :=
  ⟨"县级以上负责野生药材资源保护工作的部门以及有关部门", "县级以上负责野生药材资源保护工作的部门以及有关部门", "", "按照各自职责做好野生药材资源保护相关工作", .duty⟩
theorem rule_37a3203e9b91_5 (e : Evidence) :
    review check_37a3203e9b91_5 e = outcome check_37a3203e9b91_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a3203e9b91_5.context = .yes ∧ e.party check_37a3203e9b91_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a3203e9b91_5.action = .yes ∧ qualification check_37a3203e9b91_5 e = .yes :=
  review_iff check_37a3203e9b91_5 e
example : tests check_37a3203e9b91_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十四条（节选）　列入野生药材资源保护预警机制的野生药材物种，省食品药品监督管理部门应当会同同级野生动物植物保护管理部门发布禁采令或者禁捕令，并制定保护、恢复措施和计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37a3203e9b91_14 : Rule :=
  ⟨"列入野生药材资源保护预警机制的野生药材物种", "省食品药品监督管理部门", "", "会同同级野生动物植物保护管理部门发布禁采令或者禁捕令，并制定保护、恢复措施和计划", .duty⟩
theorem rule_37a3203e9b91_14 (e : Evidence) :
    review check_37a3203e9b91_14 e = outcome check_37a3203e9b91_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a3203e9b91_14.context = .yes ∧ e.party check_37a3203e9b91_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a3203e9b91_14.action = .yes ∧ qualification check_37a3203e9b91_14 e = .yes :=
  review_iff check_37a3203e9b91_14 e
example : tests check_37a3203e9b91_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第二十三条（节选）　县级以上地方野生药材资源保护管理机构应当对执行《中药材生产质量管理规范》的情况实施监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37a3203e9b91_23 : Rule :=
  ⟨"县级以上地方野生药材资源保护管理机构", "县级以上地方野生药材资源保护管理机构", "", "对执行《中药材生产质量管理规范》的情况实施监督", .duty⟩
theorem rule_37a3203e9b91_23 (e : Evidence) :
    review check_37a3203e9b91_23 e = outcome check_37a3203e9b91_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a3203e9b91_23.context = .yes ∧ e.party check_37a3203e9b91_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a3203e9b91_23.action = .yes ∧ qualification check_37a3203e9b91_23 e = .yes :=
  review_iff check_37a3203e9b91_23 e
example : tests check_37a3203e9b91_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十四条（节选）　县级以上负责野生药材资源保护工作的部门及其他相关机构依法没收的国家和省重点保护的活体野生动物药材物种，应当移送同级野生动物保护行政主管部门处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37a3203e9b91_34 : Rule :=
  ⟨"县级以上负责野生药材资源保护工作的部门及其他相关机构依法没收的国家和省重点保护的活体野生动物药材物种，", "本分句依上下文确定的适用主体", "", "移送同级野生动物保护行政主管部门处理", .duty⟩
theorem rule_37a3203e9b91_34 (e : Evidence) :
    review check_37a3203e9b91_34 e = outcome check_37a3203e9b91_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a3203e9b91_34.context = .yes ∧ e.party check_37a3203e9b91_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a3203e9b91_34.action = .yes ∧ qualification check_37a3203e9b91_34 e = .yes :=
  review_iff check_37a3203e9b91_34 e
example : tests check_37a3203e9b91_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十五条（节选）　县级以上负责野生药材资源保护工作的部门对依法没收的野生药材应当按照国家的有关规定拍卖或者变卖，所得款项上缴财政。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37a3203e9b91_35 : Rule :=
  ⟨"县级以上负责野生药材资源保护工作的部门对依法没收的野生药材", "本分句依上下文确定的适用主体", "", "按照国家的有关规定拍卖或者变卖，所得款项上缴财政", .duty⟩
theorem rule_37a3203e9b91_35 (e : Evidence) :
    review check_37a3203e9b91_35 e = outcome check_37a3203e9b91_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a3203e9b91_35.context = .yes ∧ e.party check_37a3203e9b91_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a3203e9b91_35.action = .yes ∧ qualification check_37a3203e9b91_35 e = .yes :=
  review_iff check_37a3203e9b91_35 e
example : tests check_37a3203e9b91_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十五条（节选）　地震监测设施受到破坏时，县级以上地震工作管理部门应当会同公安、规划、建设等有关部门采取有效措施，及时修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8120980145dc_15 : Rule :=
  ⟨"地震监测设施受到破坏时", "县级以上地震工作管理部门", "", "会同公安、规划、建设等有关部门采取有效措施，及时修复", .duty⟩
theorem rule_8120980145dc_15 (e : Evidence) :
    review check_8120980145dc_15 e = outcome check_8120980145dc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8120980145dc_15.context = .yes ∧ e.party check_8120980145dc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8120980145dc_15.action = .yes ∧ qualification check_8120980145dc_15 e = .yes :=
  review_iff check_8120980145dc_15 e
example : tests check_8120980145dc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十二条（节选）　外省地震安全性评价单位在本省从事地震安全性评价活动，应当到省地震工作管理部门办理备案手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8120980145dc_22 : Rule :=
  ⟨"外省地震安全性评价单位在本省从事地震安全性评价活动，", "本分句依上下文确定的适用主体", "", "到省地震工作管理部门办理备案手续", .duty⟩
theorem rule_8120980145dc_22 (e : Evidence) :
    review check_8120980145dc_22 e = outcome check_8120980145dc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8120980145dc_22.context = .yes ∧ e.party check_8120980145dc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8120980145dc_22.action = .yes ∧ qualification check_8120980145dc_22 e = .yes :=
  review_iff check_8120980145dc_22 e
example : tests check_8120980145dc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第四条（节选）　保护非物质文化遗产应当注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的方针和政府主导、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ca64c738f2d_4 : Rule :=
  ⟨"保护非物质文化遗产", "本分句依上下文确定的适用主体", "", "注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的方针和政府主导、社会参与的原则", .duty⟩
theorem rule_6ca64c738f2d_4 (e : Evidence) :
    review check_6ca64c738f2d_4 e = outcome check_6ca64c738f2d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ca64c738f2d_4.context = .yes ∧ e.party check_6ca64c738f2d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ca64c738f2d_4.action = .yes ∧ qualification check_6ca64c738f2d_4 e = .yes :=
  review_iff check_6ca64c738f2d_4 e
example : tests check_6ca64c738f2d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十一条（节选）　县级以上人民代表大会应当在每年第一季度结束前审查本级总预算草案及上一年度总预算执行情况的报告，批准本级预算和上一年度预算执行情况的报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc466d56f62_11 : Rule :=
  ⟨"县级以上人民代表大会", "本分句依上下文确定的适用主体", "", "在每年第一季度结束前审查本级总预算草案及上一年度总预算执行情况的报告，批准本级预算和上一年度预算执行情况的报告", .duty⟩
theorem rule_8cc466d56f62_11 (e : Evidence) :
    review check_8cc466d56f62_11 e = outcome check_8cc466d56f62_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc466d56f62_11.context = .yes ∧ e.party check_8cc466d56f62_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc466d56f62_11.action = .yes ∧ qualification check_8cc466d56f62_11 e = .yes :=
  review_iff check_8cc466d56f62_11 e
example : tests check_8cc466d56f62_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十三条（节选）　县级以上人民政府应当落实国家食品安全风险监测制度，对食源性疾病、食品污染以及食品中的有害因素进行监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "落实国家食品安全风险监测制度，对食源性疾病、食品污染以及食品中的有害因素进行监测", .duty⟩
theorem rule_0060519ef94d_13 (e : Evidence) :
    review check_0060519ef94d_13 e = outcome check_0060519ef94d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_13.context = .yes ∧ e.party check_0060519ef94d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_13.action = .yes ∧ qualification check_0060519ef94d_13 e = .yes :=
  review_iff check_0060519ef94d_13 e
example : tests check_0060519ef94d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十四条（节选）　总部应当加强对所属分支机构、中央厨房、门店等的监督管理，定期进行检查评价，及时消除食品安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_54 : Rule :=
  ⟨"总部", "本分句依上下文确定的适用主体", "", "加强对所属分支机构、中央厨房、门店等的监督管理，定期进行检查评价，及时消除食品安全隐患", .duty⟩
theorem rule_0060519ef94d_54 (e : Evidence) :
    review check_0060519ef94d_54 e = outcome check_0060519ef94d_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_54.context = .yes ∧ e.party check_0060519ef94d_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_54.action = .yes ∧ qualification check_0060519ef94d_54 e = .yes :=
  review_iff check_0060519ef94d_54 e
example : tests check_0060519ef94d_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十八条（节选）　档案保存期限不得少于销售者停止销售后的六个月；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_68 : Rule :=
  ⟨"档案保存期限", "本分句依上下文确定的适用主体", "", "少于销售者停止销售后的六个月", .ban⟩
theorem rule_0060519ef94d_68 (e : Evidence) :
    review check_0060519ef94d_68 e = outcome check_0060519ef94d_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_68.context = .yes ∧ e.party check_0060519ef94d_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_68.action = .yes ∧ qualification check_0060519ef94d_68 e = .yes :=
  review_iff check_0060519ef94d_68 e
example : tests check_0060519ef94d_68 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十九条（节选）　食用农产品集中交易市场、商场、超市、便利店等固定场所的销售者采购食用农产品，应当依照食品安全法第六十五条的规定建立食用农产品进货查验记录制度，索取并留存食用农产品进货凭证，并核对供货者等有关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_69 : Rule :=
  ⟨"食用农产品集中交易市场、商场、超市、便利店等固定场所的销售者采购食用农产品，", "本分句依上下文确定的适用主体", "", "依照食品安全法第六十五条的规定建立食用农产品进货查验记录制度，索取并留存食用农产品进货凭证，并核对供货者等有关信息", .duty⟩
theorem rule_0060519ef94d_69 (e : Evidence) :
    review check_0060519ef94d_69 e = outcome check_0060519ef94d_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_69.context = .yes ∧ e.party check_0060519ef94d_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_69.action = .yes ∧ qualification check_0060519ef94d_69 e = .yes :=
  review_iff check_0060519ef94d_69 e
example : tests check_0060519ef94d_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第七十条（节选）　销售生鲜食用农产品，不得使用对食用农产品的真实色泽等感官性状造成明显改变的照明等设施误导消费者对商品的感官认知。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_70 : Rule :=
  ⟨"销售生鲜食用农产品，", "本分句依上下文确定的适用主体", "", "使用对食用农产品的真实色泽等感官性状造成明显改变的照明等设施误导消费者对商品的感官认知", .ban⟩
theorem rule_0060519ef94d_70 (e : Evidence) :
    review check_0060519ef94d_70 e = outcome check_0060519ef94d_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_70.context = .yes ∧ e.party check_0060519ef94d_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_70.action = .yes ∧ qualification check_0060519ef94d_70 e = .yes :=
  review_iff check_0060519ef94d_70 e
example : tests check_0060519ef94d_70 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第七十七条（节选）　食品生产加工小作坊生产的预包装食品包装上应当有食品标签，标明食品安全法第六十七条规定的除生产许可证编号以外的其他事项，并标注食品生产加工小作坊核准证编号和专用标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0060519ef94d_77 : Rule :=
  ⟨"食品生产加工小作坊生产的预包装食品包装上", "本分句依上下文确定的适用主体", "", "有食品标签，标明食品安全法第六十七条规定的除生产许可证编号以外的其他事项，并标注食品生产加工小作坊核准证编号和专用标识", .duty⟩
theorem rule_0060519ef94d_77 (e : Evidence) :
    review check_0060519ef94d_77 e = outcome check_0060519ef94d_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_77.context = .yes ∧ e.party check_0060519ef94d_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_77.action = .yes ∧ qualification check_0060519ef94d_77 e = .yes :=
  review_iff check_0060519ef94d_77 e
example : tests check_0060519ef94d_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第五条（节选）　已建成的高速公路，高速公路管理机构、高速公路经营企业应当为公安机关交通管理部门提供必要的业务用房；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41a05fc83c29_5 : Rule :=
  ⟨"已建成的高速公路", "高速公路管理机构、高速公路经营企业", "", "为公安机关交通管理部门提供必要的业务用房", .duty⟩
theorem rule_41a05fc83c29_5 (e : Evidence) :
    review check_41a05fc83c29_5 e = outcome check_41a05fc83c29_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_41a05fc83c29_5.context = .yes ∧ e.party check_41a05fc83c29_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41a05fc83c29_5.action = .yes ∧ qualification check_41a05fc83c29_5 e = .yes :=
  review_iff check_41a05fc83c29_5 e
example : tests check_41a05fc83c29_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十三条（节选）　接到车辆求助信息后，高速公路管理机构、高速公路经营企业应当调度指挥就近的救援车辆和人员及时赶赴现场施救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41a05fc83c29_23 : Rule :=
  ⟨"接到车辆求助信息后", "高速公路管理机构、高速公路经营企业", "", "调度指挥就近的救援车辆和人员及时赶赴现场施救", .duty⟩
theorem rule_41a05fc83c29_23 (e : Evidence) :
    review check_41a05fc83c29_23 e = outcome check_41a05fc83c29_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_41a05fc83c29_23.context = .yes ∧ e.party check_41a05fc83c29_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41a05fc83c29_23.action = .yes ∧ qualification check_41a05fc83c29_23 e = .yes :=
  review_iff check_41a05fc83c29_23 e
example : tests check_41a05fc83c29_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三十八条（节选）　对质量退化或者被污染的耕地、脆弱耕地、不稳定耕地，应当根据不同情况，按照有关规定，实行轮作休耕、土壤培肥、退耕还林还草还湿，对被污染的耕地采取风险管控和修复措施，推进连片治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66727f392d76_38 : Rule :=
  ⟨"对质量退化或者被污染的耕地、脆弱耕地、不稳定耕地，", "本分句依上下文确定的适用主体", "", "根据不同情况，按照有关规定，实行轮作休耕、土壤培肥、退耕还林还草还湿，对被污染的耕地采取风险管控和修复措施，推进连片治理", .duty⟩
theorem rule_66727f392d76_38 (e : Evidence) :
    review check_66727f392d76_38 e = outcome check_66727f392d76_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_66727f392d76_38.context = .yes ∧ e.party check_66727f392d76_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66727f392d76_38.action = .yes ∧ qualification check_66727f392d76_38 e = .yes :=
  review_iff check_66727f392d76_38 e
example : tests check_66727f392d76_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第九条（节选）　观测场周边水平距离100米范围内，非本底站工作人员不得进入；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baa0f220def7_9 : Rule :=
  ⟨"观测场周边水平距离100米范围内", "非本底站工作人员", "", "进入", .ban⟩
theorem rule_baa0f220def7_9 (e : Evidence) :
    review check_baa0f220def7_9 e = outcome check_baa0f220def7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_baa0f220def7_9.context = .yes ∧ e.party check_baa0f220def7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baa0f220def7_9.action = .yes ∧ qualification check_baa0f220def7_9 e = .yes :=
  review_iff check_baa0f220def7_9 e
example : tests check_baa0f220def7_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
