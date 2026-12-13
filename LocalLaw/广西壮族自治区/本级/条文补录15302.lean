import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十条（节选）　危险废物应当按照特性分类贮存，采用专用容器或者包装物，并采取符合国家环境保护标准的防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bb91f5e4999_40 : Rule :=
  ⟨"危险废物", "本分句依上下文确定的适用主体", "", "按照特性分类贮存，采用专用容器或者包装物，并采取符合国家环境保护标准的防护措施", .duty⟩
theorem rule_1bb91f5e4999_40 (e : Evidence) :
    review check_1bb91f5e4999_40 e = outcome check_1bb91f5e4999_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_40.context = .yes ∧ e.party check_1bb91f5e4999_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_40.action = .yes ∧ qualification check_1bb91f5e4999_40 e = .yes :=
  review_iff check_1bb91f5e4999_40 e
example : tests check_1bb91f5e4999_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十一条（节选）　产生危险废物的单位应当按照国家有关规定制定危险废物管理计划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bb91f5e4999_41 : Rule :=
  ⟨"产生危险废物的单位", "产生危险废物的单位", "", "按照国家有关规定制定危险废物管理计划", .duty⟩
theorem rule_1bb91f5e4999_41 (e : Evidence) :
    review check_1bb91f5e4999_41 e = outcome check_1bb91f5e4999_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_41.context = .yes ∧ e.party check_1bb91f5e4999_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_41.action = .yes ∧ qualification check_1bb91f5e4999_41 e = .yes :=
  review_iff check_1bb91f5e4999_41 e
example : tests check_1bb91f5e4999_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十八条（节选）　自然资源行政主管部门立案查处的土地违法案件，应当自立案之日起15日内报告上一级自然资源行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0955e979829f_28 : Rule :=
  ⟨"自然资源行政主管部门立案查处的土地违法案件，", "本分句依上下文确定的适用主体", "", "自立案之日起15日内报告上一级自然资源行政主管部门", .duty⟩
theorem rule_0955e979829f_28 (e : Evidence) :
    review check_0955e979829f_28 e = outcome check_0955e979829f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0955e979829f_28.context = .yes ∧ e.party check_0955e979829f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0955e979829f_28.action = .yes ∧ qualification check_0955e979829f_28 e = .yes :=
  review_iff check_0955e979829f_28 e
example : tests check_0955e979829f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十一条（节选）　县级以上人民政府自然资源主管部门应当会同同级发展改革等有关主管部门制定本级国土空间相关专项规划编制目录清单，报本级人民政府批准实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cca74435909_11 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "县级以上人民政府自然资源主管部门", "", "会同同级发展改革等有关主管部门制定本级国土空间相关专项规划编制目录清单，报本级人民政府批准实施", .duty⟩
theorem rule_0cca74435909_11 (e : Evidence) :
    review check_0cca74435909_11 e = outcome check_0cca74435909_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_11.context = .yes ∧ e.party check_0cca74435909_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_11.action = .yes ∧ qualification check_0cca74435909_11 e = .yes :=
  review_iff check_0cca74435909_11 e
example : tests check_0cca74435909_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十条（节选）　任何单位和个人建设占用土地的，必须经依法批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cca74435909_40 : Rule :=
  ⟨"任何单位和个人建设占用土地的，", "本分句依上下文确定的适用主体", "", "经依法批准", .duty⟩
theorem rule_0cca74435909_40 (e : Evidence) :
    review check_0cca74435909_40 e = outcome check_0cca74435909_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_40.context = .yes ∧ e.party check_0cca74435909_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_40.action = .yes ∧ qualification check_0cca74435909_40 e = .yes :=
  review_iff check_0cca74435909_40 e
example : tests check_0cca74435909_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十七条（节选）　有色金属矿采选、有色金属冶炼、化学原料及化学制品制造、电镀、石油加工、制革、铁合金、危险废物利用处置、固体废物填埋等行业中纳入排污许可重点管理的企业事业单位，应当列入土壤污染重点监管单位名录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47c7ed41ecfb_17 : Rule :=
  ⟨"有色金属矿采选、有色金属冶炼、化学原料及化学制品制造、电镀、石油加工、制革、铁合金、危险废物利用处置、固体废物填埋等行业中纳入排污许可重点管理的企业事业单位，", "本分句依上下文确定的适用主体", "", "列入土壤污染重点监管单位名录", .duty⟩
theorem rule_47c7ed41ecfb_17 (e : Evidence) :
    review check_47c7ed41ecfb_17 e = outcome check_47c7ed41ecfb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_17.context = .yes ∧ e.party check_47c7ed41ecfb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_17.action = .yes ∧ qualification check_47c7ed41ecfb_17 e = .yes :=
  review_iff check_47c7ed41ecfb_17 e
example : tests check_47c7ed41ecfb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十一条（节选）　从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、制革、化学原料及化学制品制造、电镀等行业企业，应当执行重金属污染物排放总量控制制度，依法实施强制性清洁生产审核，减少重金属污染物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47c7ed41ecfb_21 : Rule :=
  ⟨"从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、制革、化学原料及化学制品制造、电镀等行业企业，", "本分句依上下文确定的适用主体", "", "执行重金属污染物排放总量控制制度，依法实施强制性清洁生产审核，减少重金属污染物排放", .duty⟩
theorem rule_47c7ed41ecfb_21 (e : Evidence) :
    review check_47c7ed41ecfb_21 e = outcome check_47c7ed41ecfb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_21.context = .yes ∧ e.party check_47c7ed41ecfb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_21.action = .yes ∧ qualification check_47c7ed41ecfb_21 e = .yes :=
  review_iff check_47c7ed41ecfb_21 e
example : tests check_47c7ed41ecfb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十六条（节选）　农业投入品生产者、销售者和使用者应当按照有关规定，及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，并依法交由专门的机构或者组织进行无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47c7ed41ecfb_26 : Rule :=
  ⟨"农业投入品生产者、销售者和使用者", "农业投入品生产者、销售者和使用者", "", "按照有关规定，及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，并依法交由专门的机构或者组织进行无害化处理", .duty⟩
theorem rule_47c7ed41ecfb_26 (e : Evidence) :
    review check_47c7ed41ecfb_26 e = outcome check_47c7ed41ecfb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_26.context = .yes ∧ e.party check_47c7ed41ecfb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_26.action = .yes ∧ qualification check_47c7ed41ecfb_26 e = .yes :=
  review_iff check_47c7ed41ecfb_26 e
example : tests check_47c7ed41ecfb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门应当建立健全土壤污染防治专业技术人才培养机制，加强专业人员培训；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47c7ed41ecfb_53 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立健全土壤污染防治专业技术人才培养机制，加强专业人员培训", .duty⟩
theorem rule_47c7ed41ecfb_53 (e : Evidence) :
    review check_47c7ed41ecfb_53 e = outcome check_47c7ed41ecfb_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_53.context = .yes ∧ e.party check_47c7ed41ecfb_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_53.action = .yes ∧ qualification check_47c7ed41ecfb_53 e = .yes :=
  review_iff check_47c7ed41ecfb_53 e
example : tests check_47c7ed41ecfb_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十三条（节选）　县级以上人民政府应当建立健全地方金融风险监测预警机制，推进地方金融综合统计和监督管理信息共享，制定地方金融风险突发事件应急预案，及时有效处置金融风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d3eb1b531dd_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全地方金融风险监测预警机制，推进地方金融综合统计和监督管理信息共享，制定地方金融风险突发事件应急预案，及时有效处置金融风险", .duty⟩
theorem rule_5d3eb1b531dd_33 (e : Evidence) :
    review check_5d3eb1b531dd_33 e = outcome check_5d3eb1b531dd_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d3eb1b531dd_33.context = .yes ∧ e.party check_5d3eb1b531dd_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d3eb1b531dd_33.action = .yes ∧ qualification check_5d3eb1b531dd_33 e = .yes :=
  review_iff check_5d3eb1b531dd_33 e
example : tests check_5d3eb1b531dd_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十条（节选）　因自然因素造成的地质灾害，在县级以上人民政府进行治理时，遭受地质灾害威胁的单位和个人，应当服从安排，支持、参与地质灾害的治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_092116ffa523_10 : Rule :=
  ⟨"因自然因素造成的地质灾害，在县级以上人民政府进行治理时，遭受地质灾害威胁的单位和个人，", "本分句依上下文确定的适用主体", "", "服从安排，支持、参与地质灾害的治理", .duty⟩
theorem rule_092116ffa523_10 (e : Evidence) :
    review check_092116ffa523_10 e = outcome check_092116ffa523_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_10.context = .yes ∧ e.party check_092116ffa523_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_10.action = .yes ∧ qualification check_092116ffa523_10 e = .yes :=
  review_iff check_092116ffa523_10 e
example : tests check_092116ffa523_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十一条（节选）　探矿权人应当及时对勘查作业完毕后遗留的钻孔、探井、巷道和形成的危岩、危坡采取回填、封闭或者其他消除地质灾害隐患的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_092116ffa523_11 : Rule :=
  ⟨"探矿权人", "本分句依上下文确定的适用主体", "及时", "对勘查作业完毕后遗留的钻孔、探井、巷道和形成的危岩、危坡采取回填、封闭或者其他消除地质灾害隐患的措施", .duty⟩
theorem rule_092116ffa523_11 (e : Evidence) :
    review check_092116ffa523_11 e = outcome check_092116ffa523_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_11.context = .yes ∧ e.party check_092116ffa523_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_11.action = .yes ∧ qualification check_092116ffa523_11 e = .yes :=
  review_iff check_092116ffa523_11 e
example : tests check_092116ffa523_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十九条（节选）　科研机构、高等院校为了科学研究、教学等目的，确需发掘古生物化石的，应当向自治区人民政府自然资源行政主管部门提交发掘方案，按照国家规定程序组织评审同意后方得发掘。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_092116ffa523_19 : Rule :=
  ⟨"科研机构、高等院校为了科学研究、教学等目的，确需发掘古生物化石的，", "本分句依上下文确定的适用主体", "", "向自治区人民政府自然资源行政主管部门提交发掘方案，按照国家规定程序组织评审同意后方得发掘", .duty⟩
theorem rule_092116ffa523_19 (e : Evidence) :
    review check_092116ffa523_19 e = outcome check_092116ffa523_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_19.context = .yes ∧ e.party check_092116ffa523_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_19.action = .yes ∧ qualification check_092116ffa523_19 e = .yes :=
  review_iff check_092116ffa523_19 e
example : tests check_092116ffa523_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十三条（节选）　协助事项属于被请求的行政主管部门职权范围的，应当依法予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_168518b7c9d2_33 : Rule :=
  ⟨"协助事项属于被请求的行政主管部门职权范围的，", "本分句依上下文确定的适用主体", "依法", "予以协助", .duty⟩
theorem rule_168518b7c9d2_33 (e : Evidence) :
    review check_168518b7c9d2_33 e = outcome check_168518b7c9d2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_33.context = .yes ∧ e.party check_168518b7c9d2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_33.action = .yes ∧ qualification check_168518b7c9d2_33 e = .yes :=
  review_iff check_168518b7c9d2_33 e
example : tests check_168518b7c9d2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十六条（节选）　公安机关应当加强对城市管理综合执法工作的支持和保障，配合城市管理综合执法部门建立协调联络机制和妨害城市管理综合执法案件快速移交处置机制，依法打击相关违法行为，对涉嫌犯罪的依法查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_168518b7c9d2_36 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强对城市管理综合执法工作的支持和保障，配合城市管理综合执法部门建立协调联络机制和妨害城市管理综合执法案件快速移交处置机制，依法打击相关违法行为，对涉嫌犯罪的依法查处", .duty⟩
theorem rule_168518b7c9d2_36 (e : Evidence) :
    review check_168518b7c9d2_36 e = outcome check_168518b7c9d2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_36.context = .yes ∧ e.party check_168518b7c9d2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_36.action = .yes ∧ qualification check_168518b7c9d2_36 e = .yes :=
  review_iff check_168518b7c9d2_36 e
example : tests check_168518b7c9d2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十六条（节选）　外商投资企业工会应当会同企业行政方面组织职工开展文化学习和业务技术培训，提高职工的文化科学水平和业务技术素质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56290dbb403d_26 : Rule :=
  ⟨"外商投资企业工会", "本分句依上下文确定的适用主体", "", "会同企业行政方面组织职工开展文化学习和业务技术培训，提高职工的文化科学水平和业务技术素质", .duty⟩
theorem rule_56290dbb403d_26 (e : Evidence) :
    review check_56290dbb403d_26 e = outcome check_56290dbb403d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_56290dbb403d_26.context = .yes ∧ e.party check_56290dbb403d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56290dbb403d_26.action = .yes ∧ qualification check_56290dbb403d_26 e = .yes :=
  review_iff check_56290dbb403d_26 e
example : tests check_56290dbb403d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十二条（节选）　属于人民法院受理的案件，当事人可以直接向人民法院起诉。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56290dbb403d_32 : Rule :=
  ⟨"属于人民法院受理的案件", "当事人", "", "直接向人民法院起诉", .choice⟩
theorem rule_56290dbb403d_32 (e : Evidence) :
    review check_56290dbb403d_32 e = outcome check_56290dbb403d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_56290dbb403d_32.context = .yes ∧ e.party check_56290dbb403d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56290dbb403d_32.action = .yes ∧ qualification check_56290dbb403d_32 e = .yes :=
  review_iff check_56290dbb403d_32 e
example : tests check_56290dbb403d_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第五条（节选）　多元化解矛盾纠纷工作应当坚持和发展新时代“枫桥经验”，健全社会稳定风险预警评估、矛盾纠纷排查化解、突发事件应对、社会心理疏导和危机干预、重点群体帮扶、重点地区管理、重点时期管控等制度，建立健全源头治理、排查发现、调处化解、处置防控的矛盾纠纷预防化解综合机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e482dc81a3c5_5 : Rule :=
  ⟨"多元化解矛盾纠纷工作", "多元化解矛盾纠纷工作", "", "坚持和发展新时代“枫桥经验”，健全社会稳定风险预警评估、矛盾纠纷排查化解、突发事件应对、社会心理疏导和危机干预、重点群体帮扶、重点地区管理、重点时期管控等制度，建立健全源头治理、排查发现、调处化解、处置防控的矛盾纠纷预防化解综合机制", .duty⟩
theorem rule_e482dc81a3c5_5 (e : Evidence) :
    review check_e482dc81a3c5_5 e = outcome check_e482dc81a3c5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_5.context = .yes ∧ e.party check_e482dc81a3c5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_5.action = .yes ∧ qualification check_e482dc81a3c5_5 e = .yes :=
  review_iff check_e482dc81a3c5_5 e
example : tests check_e482dc81a3c5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十条（节选）　发生突发事件时，政务部门、公共服务组织按照应对突发事件法律、法规规定，可以要求自然人、法人和非法人组织提供应对突发事件所必需的数据，并根据实际需要，依法、及时共享和开放相关公共数据；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78b8edc354ce_30 : Rule :=
  ⟨"发生突发事件时，政务部门、公共服务组织按照应对突发事件法律、法规规定，", "本分句依上下文确定的适用主体", "", "要求自然人、法人和非法人组织提供应对突发事件所必需的数据，并根据实际需要，依法、及时共享和开放相关公共数据", .choice⟩
theorem rule_78b8edc354ce_30 (e : Evidence) :
    review check_78b8edc354ce_30 e = outcome check_78b8edc354ce_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_30.context = .yes ∧ e.party check_78b8edc354ce_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_30.action = .yes ∧ qualification check_78b8edc354ce_30 e = .yes :=
  review_iff check_78b8edc354ce_30 e
example : tests check_78b8edc354ce_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十二条（节选）　自治区人民政府大数据主管部门应当会同自治区网信、公安、工业和信息化等部门制定公共数据脱敏、脱密等技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78b8edc354ce_42 : Rule :=
  ⟨"自治区人民政府大数据主管部门", "自治区人民政府大数据主管部门", "", "会同自治区网信、公安、工业和信息化等部门制定公共数据脱敏、脱密等技术规范", .duty⟩
theorem rule_78b8edc354ce_42 (e : Evidence) :
    review check_78b8edc354ce_42 e = outcome check_78b8edc354ce_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_42.context = .yes ∧ e.party check_78b8edc354ce_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_42.action = .yes ∧ qualification check_78b8edc354ce_42 e = .yes :=
  review_iff check_78b8edc354ce_42 e
example : tests check_78b8edc354ce_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十九条（节选）　自治区人民政府大数据主管部门应当会同网信、公安、国家安全、保密等相关部门和行业主管部门，评估授权运营主体设定的应用场景合规性和安全性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78b8edc354ce_49 : Rule :=
  ⟨"自治区人民政府大数据主管部门", "自治区人民政府大数据主管部门", "", "会同网信、公安、国家安全、保密等相关部门和行业主管部门，评估授权运营主体设定的应用场景合规性和安全性", .duty⟩
theorem rule_78b8edc354ce_49 (e : Evidence) :
    review check_78b8edc354ce_49 e = outcome check_78b8edc354ce_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_49.context = .yes ∧ e.party check_78b8edc354ce_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_49.action = .yes ∧ qualification check_78b8edc354ce_49 e = .yes :=
  review_iff check_78b8edc354ce_49 e
example : tests check_78b8edc354ce_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十五条（节选）　生产经营单位应当按照国家规定将本单位重大危险源及相应的安全措施、应急措施的实施情况报应急管理部门和有关部门备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_25 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照国家规定将本单位重大危险源及相应的安全措施、应急措施的实施情况报应急管理部门和有关部门备案", .duty⟩
theorem rule_5a84430c13b4_25 (e : Evidence) :
    review check_5a84430c13b4_25 e = outcome check_5a84430c13b4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_25.context = .yes ∧ e.party check_5a84430c13b4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_25.action = .yes ∧ qualification check_5a84430c13b4_25 e = .yes :=
  review_iff check_5a84430c13b4_25 e
example : tests check_5a84430c13b4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十七条（节选）　生产经营单位应当建立健全生产安全事故隐患排查制度，编制事故隐患排查清单，按照清单定期组织事故隐患排查，并及时消除事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_27 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "建立健全生产安全事故隐患排查制度，编制事故隐患排查清单，按照清单定期组织事故隐患排查，并及时消除事故隐患", .duty⟩
theorem rule_5a84430c13b4_27 (e : Evidence) :
    review check_5a84430c13b4_27 e = outcome check_5a84430c13b4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_27.context = .yes ∧ e.party check_5a84430c13b4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_27.action = .yes ∧ qualification check_5a84430c13b4_27 e = .yes :=
  review_iff check_5a84430c13b4_27 e
example : tests check_5a84430c13b4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十九条（节选）　生产经营单位委托其他具有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，明确各自的安全生产管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_29 : Rule :=
  ⟨"生产经营单位委托其他具有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，明确各自的安全生产管理责任", .duty⟩
theorem rule_5a84430c13b4_29 (e : Evidence) :
    review check_5a84430c13b4_29 e = outcome check_5a84430c13b4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_29.context = .yes ∧ e.party check_5a84430c13b4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_29.action = .yes ∧ qualification check_5a84430c13b4_29 e = .yes :=
  review_iff check_5a84430c13b4_29 e
example : tests check_5a84430c13b4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十条（节选）　生产经营单位应当为从业人员免费提供符合国家标准、行业标准的劳动防护用品，监督、教育从业人员按照使用规则佩戴、使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_30 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "为从业人员免费提供符合国家标准、行业标准的劳动防护用品，监督、教育从业人员按照使用规则佩戴、使用", .duty⟩
theorem rule_5a84430c13b4_30 (e : Evidence) :
    review check_5a84430c13b4_30 e = outcome check_5a84430c13b4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_30.context = .yes ∧ e.party check_5a84430c13b4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_30.action = .yes ∧ qualification check_5a84430c13b4_30 e = .yes :=
  review_iff check_5a84430c13b4_30 e
example : tests check_5a84430c13b4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十四条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_34 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_5a84430c13b4_34 (e : Evidence) :
    review check_5a84430c13b4_34 e = outcome check_5a84430c13b4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_34.context = .yes ∧ e.party check_5a84430c13b4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_34.action = .yes ∧ qualification check_5a84430c13b4_34 e = .yes :=
  review_iff check_5a84430c13b4_34 e
example : tests check_5a84430c13b4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十四条（节选）　监督检查不得影响被检查单位正常的生产经营活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_44 : Rule :=
  ⟨"监督检查", "本分句依上下文确定的适用主体", "", "影响被检查单位正常的生产经营活动", .ban⟩
theorem rule_5a84430c13b4_44 (e : Evidence) :
    review check_5a84430c13b4_44 e = outcome check_5a84430c13b4_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_44.context = .yes ∧ e.party check_5a84430c13b4_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_44.action = .yes ∧ qualification check_5a84430c13b4_44 e = .yes :=
  review_iff check_5a84430c13b4_44 e
example : tests check_5a84430c13b4_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十四条（节选）　生产安全事故发生后，事故现场作业人员、带班人员和安全生产管理人员等有关人员应当立即向本单位负责人报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_54 : Rule :=
  ⟨"生产安全事故发生后", "事故现场作业人员、带班人员和安全生产管理人员等有关人员", "立即", "向本单位负责人报告", .duty⟩
theorem rule_5a84430c13b4_54 (e : Evidence) :
    review check_5a84430c13b4_54 e = outcome check_5a84430c13b4_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_54.context = .yes ∧ e.party check_5a84430c13b4_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_54.action = .yes ∧ qualification check_5a84430c13b4_54 e = .yes :=
  review_iff check_5a84430c13b4_54 e
example : tests check_5a84430c13b4_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十六条（节选）　负有现场指挥职责的人民政府负责人，应当立即赶赴事故现场，组织指挥事故抢救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_56 : Rule :=
  ⟨"负有现场指挥职责的人民政府负责人，", "本分句依上下文确定的适用主体", "立即", "赶赴事故现场，组织指挥事故抢救", .duty⟩
theorem rule_5a84430c13b4_56 (e : Evidence) :
    review check_5a84430c13b4_56 e = outcome check_5a84430c13b4_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_56.context = .yes ∧ e.party check_5a84430c13b4_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_56.action = .yes ∧ qualification check_5a84430c13b4_56 e = .yes :=
  review_iff check_5a84430c13b4_56 e
example : tests check_5a84430c13b4_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十八条（节选）　负责生产安全事故调查处理的牵头部门应当及时收集、整理、归档事故调查处理全过程资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a84430c13b4_58 : Rule :=
  ⟨"负责生产安全事故调查处理的牵头部门", "负责生产安全事故调查处理的牵头部门", "及时", "收集、整理、归档事故调查处理全过程资料", .duty⟩
theorem rule_5a84430c13b4_58 (e : Evidence) :
    review check_5a84430c13b4_58 e = outcome check_5a84430c13b4_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_58.context = .yes ∧ e.party check_5a84430c13b4_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_58.action = .yes ∧ qualification check_5a84430c13b4_58 e = .yes :=
  review_iff check_5a84430c13b4_58 e
example : tests check_5a84430c13b4_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十一条（节选）　公路管理机构应当在公路及其桥梁、隧道、渡口设置限高、限宽、限长、限载标志，并根据需要在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测、稽查和卸载。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88f858509487_21 : Rule :=
  ⟨"公路管理机构", "公路管理机构", "", "在公路及其桥梁、隧道、渡口设置限高、限宽、限长、限载标志，并根据需要在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测、稽查和卸载", .duty⟩
theorem rule_88f858509487_21 (e : Evidence) :
    review check_88f858509487_21 e = outcome check_88f858509487_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_21.context = .yes ∧ e.party check_88f858509487_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_21.action = .yes ∧ qualification check_88f858509487_21 e = .yes :=
  review_iff check_88f858509487_21 e
example : tests check_88f858509487_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十二条（节选）　交通事故造成损坏或者污染公路的，公安机关交通管理部门在处理事故时，应当及时通知公路管理机构处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88f858509487_22 : Rule :=
  ⟨"交通事故造成损坏或者污染公路的，公安机关交通管理部门在处理事故时，", "本分句依上下文确定的适用主体", "及时", "通知公路管理机构处理", .duty⟩
theorem rule_88f858509487_22 (e : Evidence) :
    review check_88f858509487_22 e = outcome check_88f858509487_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f858509487_22.context = .yes ∧ e.party check_88f858509487_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f858509487_22.action = .yes ∧ qualification check_88f858509487_22 e = .yes :=
  review_iff check_88f858509487_22 e
example : tests check_88f858509487_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十四条（节选）　村民自治章程、村规民约以及村民会议或者村民代表讨论决定涉及村民利益的事项，不得以妇女未婚、结婚、离婚、丧偶等为由，侵害户籍在本村的妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面的合法权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33663d30cb0a_24 : Rule :=
  ⟨"村民自治章程、村规民约以及村民会议或者村民代表讨论决定涉及村民利益的事项，", "本分句依上下文确定的适用主体", "", "以妇女未婚、结婚、离婚、丧偶等为由，侵害户籍在本村的妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面的合法权益", .ban⟩
theorem rule_33663d30cb0a_24 (e : Evidence) :
    review check_33663d30cb0a_24 e = outcome check_33663d30cb0a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_24.context = .yes ∧ e.party check_33663d30cb0a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_24.action = .yes ∧ qualification check_33663d30cb0a_24 e = .yes :=
  review_iff check_33663d30cb0a_24 e
example : tests check_33663d30cb0a_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十六条（节选）　对非法搜身、侮辱、虐待、体罚、限制人身自由等侵犯职工人身权的行为，工会应当予以制止，要求纠正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b85398524fc_16 : Rule :=
  ⟨"对非法搜身、侮辱、虐待、体罚、限制人身自由等侵犯职工人身权的行为，工会", "本分句依上下文确定的适用主体", "", "予以制止，要求纠正", .duty⟩
theorem rule_2b85398524fc_16 (e : Evidence) :
    review check_2b85398524fc_16 e = outcome check_2b85398524fc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_16.context = .yes ∧ e.party check_2b85398524fc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_16.action = .yes ∧ qualification check_2b85398524fc_16 e = .yes :=
  review_iff check_2b85398524fc_16 e
example : tests check_2b85398524fc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十六条（节选）　各级人民政府和教育行政部门，应当重视和加强对各级教师培养培训机构的建设，改善办学条件，增强培养培训能力，提高办学效益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc5ccb12a94a_16 : Rule :=
  ⟨"各级人民政府和教育行政部门，", "本分句依上下文确定的适用主体", "", "重视和加强对各级教师培养培训机构的建设，改善办学条件，增强培养培训能力，提高办学效益", .duty⟩
theorem rule_dc5ccb12a94a_16 (e : Evidence) :
    review check_dc5ccb12a94a_16 e = outcome check_dc5ccb12a94a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_16.context = .yes ∧ e.party check_dc5ccb12a94a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_16.action = .yes ∧ qualification check_dc5ccb12a94a_16 e = .yes :=
  review_iff check_dc5ccb12a94a_16 e
example : tests check_dc5ccb12a94a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十五条（节选）　突发事件发生时，应当立即启动应急预案，及时优先疏散、转移和救护未成年人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8874921c0d76_25 : Rule :=
  ⟨"突发事件发生时，", "本分句依上下文确定的适用主体", "立即", "启动应急预案，及时优先疏散、转移和救护未成年人", .duty⟩
theorem rule_8874921c0d76_25 (e : Evidence) :
    review check_8874921c0d76_25 e = outcome check_8874921c0d76_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_25.context = .yes ∧ e.party check_8874921c0d76_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_25.action = .yes ∧ qualification check_8874921c0d76_25 e = .yes :=
  review_iff check_8874921c0d76_25 e
example : tests check_8874921c0d76_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十一条（节选）　文化、公安、工商、新闻出版广电等部门应当加强对图书、报刊、音像制品、影视节目、电子出版物、网络视听节目的监督检查，依法查处违法经营者，净化社会文化环境，保障未成年人身心健康。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8874921c0d76_31 : Rule :=
  ⟨"文化、公安、工商、新闻出版广电等部门", "文化、公安、工商、新闻出版广电等部门", "", "加强对图书、报刊、音像制品、影视节目、电子出版物、网络视听节目的监督检查，依法查处违法经营者，净化社会文化环境，保障未成年人身心健康", .duty⟩
theorem rule_8874921c0d76_31 (e : Evidence) :
    review check_8874921c0d76_31 e = outcome check_8874921c0d76_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_31.context = .yes ∧ e.party check_8874921c0d76_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_31.action = .yes ∧ qualification check_8874921c0d76_31 e = .yes :=
  review_iff check_8874921c0d76_31 e
example : tests check_8874921c0d76_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十二条（节选）　环境保护、卫生计生、工商、质监、食品药品监督等行政主管部门，应当依法加强对学校和其他未成年人集中活动的场所、设施、周边环境以及产品质量和食品安全的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8874921c0d76_32 : Rule :=
  ⟨"环境保护、卫生计生、工商、质监、食品药品监督等行政主管部门，", "本分句依上下文确定的适用主体", "依法", "加强对学校和其他未成年人集中活动的场所、设施、周边环境以及产品质量和食品安全的监督检查", .duty⟩
theorem rule_8874921c0d76_32 (e : Evidence) :
    review check_8874921c0d76_32 e = outcome check_8874921c0d76_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_32.context = .yes ∧ e.party check_8874921c0d76_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_32.action = .yes ∧ qualification check_8874921c0d76_32 e = .yes :=
  review_iff check_8874921c0d76_32 e
example : tests check_8874921c0d76_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十二条（节选）　公安机关、人民检察院、人民法院办理未成年人违法犯罪案件和涉及未成年人权益保护案件，应当采取适合未成年人身心特点的方式，并就涉及未成年人合法权益保护存在的问题，向有关组织和个人提出意见建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8874921c0d76_42 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人违法犯罪案件和涉及未成年人权益保护案件，", "本分句依上下文确定的适用主体", "", "采取适合未成年人身心特点的方式，并就涉及未成年人合法权益保护存在的问题，向有关组织和个人提出意见建议", .duty⟩
theorem rule_8874921c0d76_42 (e : Evidence) :
    review check_8874921c0d76_42 e = outcome check_8874921c0d76_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_42.context = .yes ∧ e.party check_8874921c0d76_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_42.action = .yes ∧ qualification check_8874921c0d76_42 e = .yes :=
  review_iff check_8874921c0d76_42 e
example : tests check_8874921c0d76_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十五条（节选）　村民小组组长应当召集本组村民传达村民委员会的有关决定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eb5c590b56d_15 : Rule :=
  ⟨"村民小组组长", "本分句依上下文确定的适用主体", "", "召集本组村民传达村民委员会的有关决定", .duty⟩
theorem rule_3eb5c590b56d_15 (e : Evidence) :
    review check_3eb5c590b56d_15 e = outcome check_3eb5c590b56d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_15.context = .yes ∧ e.party check_3eb5c590b56d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_15.action = .yes ∧ qualification check_3eb5c590b56d_15 e = .yes :=
  review_iff check_3eb5c590b56d_15 e
example : tests check_3eb5c590b56d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十六条（节选）　林业行政执法人员执行公务时，必须出示自治区统一印制的行政执法证件，并佩戴标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62b6d113b4d1_36 : Rule :=
  ⟨"林业行政执法人员执行公务时，", "本分句依上下文确定的适用主体", "", "出示自治区统一印制的行政执法证件，并佩戴标志", .duty⟩
theorem rule_62b6d113b4d1_36 (e : Evidence) :
    review check_62b6d113b4d1_36 e = outcome check_62b6d113b4d1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_62b6d113b4d1_36.context = .yes ∧ e.party check_62b6d113b4d1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62b6d113b4d1_36.action = .yes ∧ qualification check_62b6d113b4d1_36 e = .yes :=
  review_iff check_62b6d113b4d1_36 e
example : tests check_62b6d113b4d1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第九条（节选）　城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗应当将以治疗性康复为目的的运动疗法等残疾人医疗康复项目纳入医疗保险报销范围，逐步增加纳入基本医疗保障范围的医疗康复项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aabcd80cb4c1_9 : Rule :=
  ⟨"城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗", "本分句依上下文确定的适用主体", "", "将以治疗性康复为目的的运动疗法等残疾人医疗康复项目纳入医疗保险报销范围，逐步增加纳入基本医疗保障范围的医疗康复项目", .duty⟩
theorem rule_aabcd80cb4c1_9 (e : Evidence) :
    review check_aabcd80cb4c1_9 e = outcome check_aabcd80cb4c1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabcd80cb4c1_9.context = .yes ∧ e.party check_aabcd80cb4c1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabcd80cb4c1_9.action = .yes ∧ qualification check_aabcd80cb4c1_9 e = .yes :=
  review_iff check_aabcd80cb4c1_9 e
example : tests check_aabcd80cb4c1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十条（节选）　县级以上人民政府应当优先开展残疾儿童抢救性治疗和康复，对零至六周岁残疾儿童免费提供早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等内容的抢救性康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aabcd80cb4c1_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "优先", "开展残疾儿童抢救性治疗和康复，对零至六周岁残疾儿童免费提供早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等内容的抢救性康复服务", .duty⟩
theorem rule_aabcd80cb4c1_10 (e : Evidence) :
    review check_aabcd80cb4c1_10 e = outcome check_aabcd80cb4c1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabcd80cb4c1_10.context = .yes ∧ e.party check_aabcd80cb4c1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabcd80cb4c1_10.action = .yes ∧ qualification check_aabcd80cb4c1_10 e = .yes :=
  review_iff check_aabcd80cb4c1_10 e
example : tests check_aabcd80cb4c1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十五条（节选）　取水应当办理取水许可证，按照取水许可规定取水，并缴纳水资源费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1082d7ebd9a5_25 : Rule :=
  ⟨"取水", "本分句依上下文确定的适用主体", "", "办理取水许可证，按照取水许可规定取水，并缴纳水资源费", .duty⟩
theorem rule_1082d7ebd9a5_25 (e : Evidence) :
    review check_1082d7ebd9a5_25 e = outcome check_1082d7ebd9a5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_25.context = .yes ∧ e.party check_1082d7ebd9a5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_25.action = .yes ∧ qualification check_1082d7ebd9a5_25 e = .yes :=
  review_iff check_1082d7ebd9a5_25 e
example : tests check_1082d7ebd9a5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十五条（节选）　个人应当遵守消防法律、法规，接受消防安全宣传教育，学习安全用火用电用油用气等消防知识，参加消防演练，掌握基本的防火、灭火和报警、救生、逃生方法，提高防火、灭火和逃生自救能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_15 : Rule :=
  ⟨"个人", "个人", "", "遵守消防法律、法规，接受消防安全宣传教育，学习安全用火用电用油用气等消防知识，参加消防演练，掌握基本的防火、灭火和报警、救生、逃生方法，提高防火、灭火和逃生自救能力", .duty⟩
theorem rule_c72ecc48ed37_15 (e : Evidence) :
    review check_c72ecc48ed37_15 e = outcome check_c72ecc48ed37_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_15.context = .yes ∧ e.party check_c72ecc48ed37_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_15.action = .yes ∧ qualification check_c72ecc48ed37_15 e = .yes :=
  review_iff check_c72ecc48ed37_15 e
example : tests check_c72ecc48ed37_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十七条（节选）　消防站、消防供水、消防车通道、消防通信的基本建设和消防装备的投入，应当纳入城乡建设投资计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_17 : Rule :=
  ⟨"消防站、消防供水、消防车通道、消防通信的基本建设和消防装备的投入，", "本分句依上下文确定的适用主体", "", "纳入城乡建设投资计划", .duty⟩
theorem rule_c72ecc48ed37_17 (e : Evidence) :
    review check_c72ecc48ed37_17 e = outcome check_c72ecc48ed37_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_17.context = .yes ∧ e.party check_c72ecc48ed37_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_17.action = .yes ∧ qualification check_c72ecc48ed37_17 e = .yes :=
  review_iff check_c72ecc48ed37_17 e
example : tests check_c72ecc48ed37_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十五条（节选）　检测、维护记录应当完整准确，存档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_25 : Rule :=
  ⟨"检测、维护记录", "检测、维护记录", "", "完整准确，存档备查", .duty⟩
theorem rule_c72ecc48ed37_25 (e : Evidence) :
    review check_c72ecc48ed37_25 e = outcome check_c72ecc48ed37_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_25.context = .yes ∧ e.party check_c72ecc48ed37_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_25.action = .yes ∧ qualification check_c72ecc48ed37_25 e = .yes :=
  review_iff check_c72ecc48ed37_25 e
example : tests check_c72ecc48ed37_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十九条（节选）　已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的，建设单位应当依法取得建设工程规划许可，重新申请消防设计审查验收或者备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_29 : Rule :=
  ⟨"已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的", "建设单位", "依法", "取得建设工程规划许可，重新申请消防设计审查验收或者备案", .duty⟩
theorem rule_c72ecc48ed37_29 (e : Evidence) :
    review check_c72ecc48ed37_29 e = outcome check_c72ecc48ed37_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_29.context = .yes ∧ e.party check_c72ecc48ed37_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_29.action = .yes ∧ qualification check_c72ecc48ed37_29 e = .yes :=
  review_iff check_c72ecc48ed37_29 e
example : tests check_c72ecc48ed37_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十条（节选）　公众聚集场所在营业时间不得进行电焊、气焊、气割、砂轮切割和油漆等有火灾危险的施工、维修作业；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_30 : Rule :=
  ⟨"公众聚集场所在营业时间", "本分句依上下文确定的适用主体", "", "进行电焊、气焊、气割、砂轮切割和油漆等有火灾危险的施工、维修作业", .ban⟩
theorem rule_c72ecc48ed37_30 (e : Evidence) :
    review check_c72ecc48ed37_30 e = outcome check_c72ecc48ed37_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_30.context = .yes ∧ e.party check_c72ecc48ed37_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_30.action = .yes ∧ qualification check_c72ecc48ed37_30 e = .yes :=
  review_iff check_c72ecc48ed37_30 e
example : tests check_c72ecc48ed37_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十一条（节选）　从事电焊、气焊、自动消防系统操作等按照国家规定需持证上岗的各类人员，应当定期参加后续消防安全培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_31 : Rule :=
  ⟨"从事电焊、气焊、自动消防系统操作等按照国家规定需持证上岗的各类人员，", "本分句依上下文确定的适用主体", "定期", "参加后续消防安全培训", .duty⟩
theorem rule_c72ecc48ed37_31 (e : Evidence) :
    review check_c72ecc48ed37_31 e = outcome check_c72ecc48ed37_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_31.context = .yes ∧ e.party check_c72ecc48ed37_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_31.action = .yes ∧ qualification check_c72ecc48ed37_31 e = .yes :=
  review_iff check_c72ecc48ed37_31 e
example : tests check_c72ecc48ed37_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十五条（节选）　隧道、高速公路、大中型桥梁应当配置必要的防火、灭火和抢险救援设施、设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_35 : Rule :=
  ⟨"隧道、高速公路、大中型桥梁", "本分句依上下文确定的适用主体", "", "配置必要的防火、灭火和抢险救援设施、设备", .duty⟩
theorem rule_c72ecc48ed37_35 (e : Evidence) :
    review check_c72ecc48ed37_35 e = outcome check_c72ecc48ed37_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_35.context = .yes ∧ e.party check_c72ecc48ed37_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_35.action = .yes ∧ qualification check_c72ecc48ed37_35 e = .yes :=
  review_iff check_c72ecc48ed37_35 e
example : tests check_c72ecc48ed37_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十六条（节选）　农村建筑物应当符合有关消防安全规定，设置必要的防火灭火设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_36 : Rule :=
  ⟨"农村建筑物", "农村建筑物", "", "符合有关消防安全规定，设置必要的防火灭火设施", .duty⟩
theorem rule_c72ecc48ed37_36 (e : Evidence) :
    review check_c72ecc48ed37_36 e = outcome check_c72ecc48ed37_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_36.context = .yes ∧ e.party check_c72ecc48ed37_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_36.action = .yes ∧ qualification check_c72ecc48ed37_36 e = .yes :=
  review_iff check_c72ecc48ed37_36 e
example : tests check_c72ecc48ed37_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十九条（节选）　发现火灾隐患，高层民用建筑的业主、使用人、受委托的消防服务单位应当立即采取措施予以整改；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_39 : Rule :=
  ⟨"发现火灾隐患", "高层民用建筑的业主、使用人、受委托的消防服务单位", "立即", "采取措施予以整改", .duty⟩
theorem rule_c72ecc48ed37_39 (e : Evidence) :
    review check_c72ecc48ed37_39 e = outcome check_c72ecc48ed37_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_39.context = .yes ∧ e.party check_c72ecc48ed37_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_39.action = .yes ∧ qualification check_c72ecc48ed37_39 e = .yes :=
  review_iff check_c72ecc48ed37_39 e
example : tests check_c72ecc48ed37_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十条（节选）　供电企业应当定期对供电设施、电气线路进行检测，及时更换、改造老化供电设施和电气线路；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_40 : Rule :=
  ⟨"供电企业", "供电企业", "定期", "对供电设施、电气线路进行检测，及时更换、改造老化供电设施和电气线路", .duty⟩
theorem rule_c72ecc48ed37_40 (e : Evidence) :
    review check_c72ecc48ed37_40 e = outcome check_c72ecc48ed37_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_40.context = .yes ∧ e.party check_c72ecc48ed37_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_40.action = .yes ∧ qualification check_c72ecc48ed37_40 e = .yes :=
  review_iff check_c72ecc48ed37_40 e
example : tests check_c72ecc48ed37_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十四条（节选）　县级以上人民政府消防救援机构经本级人民政府批准可以招聘政府专职消防人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_44 : Rule :=
  ⟨"县级以上人民政府消防救援机构经本级人民政府批准", "本分句依上下文确定的适用主体", "", "招聘政府专职消防人员", .choice⟩
theorem rule_c72ecc48ed37_44 (e : Evidence) :
    review check_c72ecc48ed37_44 e = outcome check_c72ecc48ed37_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_44.context = .yes ∧ e.party check_c72ecc48ed37_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_44.action = .yes ∧ qualification check_c72ecc48ed37_44 e = .yes :=
  review_iff check_c72ecc48ed37_44 e
example : tests check_c72ecc48ed37_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十七条（节选）　任何单位和个人发现火灾都应当及时报警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_47 : Rule :=
  ⟨"任何单位和个人发现火灾都", "本分句依上下文确定的适用主体", "", "及时报警", .duty⟩
theorem rule_c72ecc48ed37_47 (e : Evidence) :
    review check_c72ecc48ed37_47 e = outcome check_c72ecc48ed37_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_47.context = .yes ∧ e.party check_c72ecc48ed37_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_47.action = .yes ∧ qualification check_c72ecc48ed37_47 e = .yes :=
  review_iff check_c72ecc48ed37_47 e
example : tests check_c72ecc48ed37_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十八条（节选）　消防救援机构有权根据需要封闭火灾现场。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_48 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "根据需要封闭火灾现场", .right⟩
theorem rule_c72ecc48ed37_48 (e : Evidence) :
    review check_c72ecc48ed37_48 e = outcome check_c72ecc48ed37_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_48.context = .yes ∧ e.party check_c72ecc48ed37_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_48.action = .yes ∧ qualification check_c72ecc48ed37_48 e = .yes :=
  review_iff check_c72ecc48ed37_48 e
example : tests check_c72ecc48ed37_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十九条（节选）　根据扑救火灾的紧急需要，有关人民政府应当组织人员、调集所需物资支援灭火救援。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_49 : Rule :=
  ⟨"根据扑救火灾的紧急需要", "有关人民政府", "", "组织人员、调集所需物资支援灭火救援", .duty⟩
theorem rule_c72ecc48ed37_49 (e : Evidence) :
    review check_c72ecc48ed37_49 e = outcome check_c72ecc48ed37_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_49.context = .yes ∧ e.party check_c72ecc48ed37_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_49.action = .yes ∧ qualification check_c72ecc48ed37_49 e = .yes :=
  review_iff check_c72ecc48ed37_49 e
example : tests check_c72ecc48ed37_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十条（节选）　对造成人员死亡或者产生社会影响的一般及以上火灾事故，县级以上人民政府应当按照规定组织火灾事故调查组进行调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_50 : Rule :=
  ⟨"对造成人员死亡或者产生社会影响的一般及以上火灾事故", "县级以上人民政府", "", "按照规定组织火灾事故调查组进行调查", .duty⟩
theorem rule_c72ecc48ed37_50 (e : Evidence) :
    review check_c72ecc48ed37_50 e = outcome check_c72ecc48ed37_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_50.context = .yes ∧ e.party check_c72ecc48ed37_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_50.action = .yes ∧ qualification check_c72ecc48ed37_50 e = .yes :=
  review_iff check_c72ecc48ed37_50 e
example : tests check_c72ecc48ed37_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十二条（节选）　县级以上人民政府应当落实火灾事故责任追究制度，依法调查处理工程建设、中介服务、消防产品质量、使用管理等各方主体责任，追究属地管理和部门监管责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_52 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "落实火灾事故责任追究制度，依法调查处理工程建设、中介服务、消防产品质量、使用管理等各方主体责任，追究属地管理和部门监管责任", .duty⟩
theorem rule_c72ecc48ed37_52 (e : Evidence) :
    review check_c72ecc48ed37_52 e = outcome check_c72ecc48ed37_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_52.context = .yes ∧ e.party check_c72ecc48ed37_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_52.action = .yes ∧ qualification check_c72ecc48ed37_52 e = .yes :=
  review_iff check_c72ecc48ed37_52 e
example : tests check_c72ecc48ed37_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十条（节选）　消防救援机构应当依法受理、及时查处单位和个人对火灾隐患、消防违法行为的投诉、举报，并在十五日内将处理结果告知投诉人、举报人，同时将查处情况抄告相关行业主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ecc48ed37_60 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "依法", "受理、及时查处单位和个人对火灾隐患、消防违法行为的投诉、举报，并在十五日内将处理结果告知投诉人、举报人，同时将查处情况抄告相关行业主管部门", .duty⟩
theorem rule_c72ecc48ed37_60 (e : Evidence) :
    review check_c72ecc48ed37_60 e = outcome check_c72ecc48ed37_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_60.context = .yes ∧ e.party check_c72ecc48ed37_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_60.action = .yes ∧ qualification check_c72ecc48ed37_60 e = .yes :=
  review_iff check_c72ecc48ed37_60 e
example : tests check_c72ecc48ed37_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第六条（节选）　公安、边防、海关、交通运输、环境保护、工商行政管理、水利、国土资源、海事、住房和城乡建设、旅游、林业、气象等部门，应当根据各自的职责，协助和配合渔业行政主管部门监督检查渔业法律、法规的实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c58b2087891c_6 : Rule :=
  ⟨"公安、边防、海关、交通运输、环境保护、工商行政管理、水利、国土资源、海事、住房和城乡建设、旅游、林业、气象等部门，", "本分句依上下文确定的适用主体", "", "根据各自的职责，协助和配合渔业行政主管部门监督检查渔业法律、法规的实施", .duty⟩
theorem rule_c58b2087891c_6 (e : Evidence) :
    review check_c58b2087891c_6 e = outcome check_c58b2087891c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_6.context = .yes ∧ e.party check_c58b2087891c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_6.action = .yes ∧ qualification check_c58b2087891c_6 e = .yes :=
  review_iff check_c58b2087891c_6 e
example : tests check_c58b2087891c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十八条（节选）　县级以上人民政府应当采取措施，建立健全水产品质量安全服务体系，加强水产品质量安全检验、监测和监督工作，推广生态养殖、水产无公害农产品认证和产地标识制度，提高水产品质量安全水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c58b2087891c_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施，建立健全水产品质量安全服务体系，加强水产品质量安全检验、监测和监督工作，推广生态养殖、水产无公害农产品认证和产地标识制度，提高水产品质量安全水平", .duty⟩
theorem rule_c58b2087891c_18 (e : Evidence) :
    review check_c58b2087891c_18 e = outcome check_c58b2087891c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_18.context = .yes ∧ e.party check_c58b2087891c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_18.action = .yes ∧ qualification check_c58b2087891c_18 e = .yes :=
  review_iff check_c58b2087891c_18 e
example : tests check_c58b2087891c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十一条（节选）　造成渔业资源损失的，应当负责赔偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c58b2087891c_31 : Rule :=
  ⟨"造成渔业资源损失的，", "本分句依上下文确定的适用主体", "", "负责赔偿", .duty⟩
theorem rule_c58b2087891c_31 (e : Evidence) :
    review check_c58b2087891c_31 e = outcome check_c58b2087891c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_31.context = .yes ∧ e.party check_c58b2087891c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_31.action = .yes ∧ qualification check_c58b2087891c_31 e = .yes :=
  review_iff check_c58b2087891c_31 e
example : tests check_c58b2087891c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三条（节选）　国家尚未制定突发事件分级标准和预警级别划分标准的，自治区人民政府可以根据实际情况制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_3 : Rule :=
  ⟨"国家尚未制定突发事件分级标准和预警级别划分标准的", "自治区人民政府", "", "根据实际情况制定", .choice⟩
theorem rule_1f21668d2bba_3 (e : Evidence) :
    review check_1f21668d2bba_3 e = outcome check_1f21668d2bba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_3.context = .yes ∧ e.party check_1f21668d2bba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_3.action = .yes ∧ qualification check_1f21668d2bba_3 e = .yes :=
  review_iff check_1f21668d2bba_3 e
example : tests check_1f21668d2bba_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第九条（节选）　工会、共青团、妇联、红十字会、慈善机构等团体、组织，应当组织和动员社会力量协助当地人民政府及其有关部门做好突发事件应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_9 : Rule :=
  ⟨"工会、共青团、妇联、红十字会、慈善机构等团体、组织，", "本分句依上下文确定的适用主体", "", "组织和动员社会力量协助当地人民政府及其有关部门做好突发事件应对工作", .duty⟩
theorem rule_1f21668d2bba_9 (e : Evidence) :
    review check_1f21668d2bba_9 e = outcome check_1f21668d2bba_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_9.context = .yes ∧ e.party check_1f21668d2bba_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_9.action = .yes ∧ qualification check_1f21668d2bba_9 e = .yes :=
  review_iff check_1f21668d2bba_9 e
example : tests check_1f21668d2bba_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十五条（节选）　县级以上人民政府制定的总体应急预案应当报上一级人民政府备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_15 : Rule :=
  ⟨"县级以上人民政府制定的总体应急预案", "本分句依上下文确定的适用主体", "", "报上一级人民政府备案", .duty⟩
theorem rule_1f21668d2bba_15 (e : Evidence) :
    review check_1f21668d2bba_15 e = outcome check_1f21668d2bba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_15.context = .yes ∧ e.party check_1f21668d2bba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_15.action = .yes ∧ qualification check_1f21668d2bba_15 e = .yes :=
  review_iff check_1f21668d2bba_15 e
example : tests check_1f21668d2bba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十七条（节选）　县级以上人民政府应当组织对容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行排查、登记、风险评估，建立危险源、危险区域的信息数据库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织对容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行排查、登记、风险评估，建立危险源、危险区域的信息数据库", .duty⟩
theorem rule_1f21668d2bba_17 (e : Evidence) :
    review check_1f21668d2bba_17 e = outcome check_1f21668d2bba_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_17.context = .yes ∧ e.party check_1f21668d2bba_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_17.action = .yes ∧ qualification check_1f21668d2bba_17 e = .yes :=
  review_iff check_1f21668d2bba_17 e
example : tests check_1f21668d2bba_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十八条（节选）　县级以上人民政府应当组织有关部门做好本地区气象灾害、海洋灾害、地质灾害、地震灾害、生物灾害等重大自然灾害区划工作，分析研究各类自然灾害活动规律、分布特点及其与衍生灾害关系，提高科学防御能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织有关部门做好本地区气象灾害、海洋灾害、地质灾害、地震灾害、生物灾害等重大自然灾害区划工作，分析研究各类自然灾害活动规律、分布特点及其与衍生灾害关系，提高科学防御能力", .duty⟩
theorem rule_1f21668d2bba_18 (e : Evidence) :
    review check_1f21668d2bba_18 e = outcome check_1f21668d2bba_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_18.context = .yes ∧ e.party check_1f21668d2bba_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_18.action = .yes ∧ qualification check_1f21668d2bba_18 e = .yes :=
  review_iff check_1f21668d2bba_18 e
example : tests check_1f21668d2bba_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当加强对事故灾难防控工作的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_19 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强对事故灾难防控工作的监督检查", .duty⟩
theorem rule_1f21668d2bba_19 (e : Evidence) :
    review check_1f21668d2bba_19 e = outcome check_1f21668d2bba_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_19.context = .yes ∧ e.party check_1f21668d2bba_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_19.action = .yes ∧ qualification check_1f21668d2bba_19 e = .yes :=
  review_iff check_1f21668d2bba_19 e
example : tests check_1f21668d2bba_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十条（节选）　县级以上人民政府有关部门应当落实食品药品安全监督管理责任，按照各自职责加强对生产、加工、经营过程的安全监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_20 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "落实食品药品安全监督管理责任，按照各自职责加强对生产、加工、经营过程的安全监管", .duty⟩
theorem rule_1f21668d2bba_20 (e : Evidence) :
    review check_1f21668d2bba_20 e = outcome check_1f21668d2bba_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_20.context = .yes ∧ e.party check_1f21668d2bba_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_20.action = .yes ∧ qualification check_1f21668d2bba_20 e = .yes :=
  review_iff check_1f21668d2bba_20 e
example : tests check_1f21668d2bba_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十九条（节选）　各级人民政府及其有关部门应当组织开展经常性的应急知识宣传、普及、教育活动，提高全社会风险隐患防范意识和避险、自救、互救能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_29 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "", "组织开展经常性的应急知识宣传、普及、教育活动，提高全社会风险隐患防范意识和避险、自救、互救能力", .duty⟩
theorem rule_1f21668d2bba_29 (e : Evidence) :
    review check_1f21668d2bba_29 e = outcome check_1f21668d2bba_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_29.context = .yes ∧ e.party check_1f21668d2bba_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_29.action = .yes ∧ qualification check_1f21668d2bba_29 e = .yes :=
  review_iff check_1f21668d2bba_29 e
example : tests check_1f21668d2bba_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十条（节选）　严重危害社会治安秩序的事件发生时，公安机关应当立即依法出动警力，根据现场情况依法采取相应的强制性措施，尽快使社会秩序恢复正常。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_40 : Rule :=
  ⟨"严重危害社会治安秩序的事件发生时", "公安机关", "立即", "依法出动警力，根据现场情况依法采取相应的强制性措施，尽快使社会秩序恢复正常", .duty⟩
theorem rule_1f21668d2bba_40 (e : Evidence) :
    review check_1f21668d2bba_40 e = outcome check_1f21668d2bba_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_40.context = .yes ∧ e.party check_1f21668d2bba_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_40.action = .yes ∧ qualification check_1f21668d2bba_40 e = .yes :=
  review_iff check_1f21668d2bba_40 e
example : tests check_1f21668d2bba_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十六条（节选）　突发事件的威胁和危害得到控制或者消除后，县级以上人民政府应当组织力量尽快恢复受影响地区的生产、生活和社会秩序，尽快组织修复被损坏的交通、通信、供水、排水、供电、供气、广播、电视等公共设施，及时组织救灾物资和生活必需品的调拨，保障受到突发事件危害的人员的基本生活。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_46 : Rule :=
  ⟨"突发事件的威胁和危害得到控制或者消除后", "县级以上人民政府", "", "组织力量尽快恢复受影响地区的生产、生活和社会秩序，尽快组织修复被损坏的交通、通信、供水、排水、供电、供气、广播、电视等公共设施，及时组织救灾物资和生活必需品的调拨，保障受到突发事件危害的人员的基本生活", .duty⟩
theorem rule_1f21668d2bba_46 (e : Evidence) :
    review check_1f21668d2bba_46 e = outcome check_1f21668d2bba_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_46.context = .yes ∧ e.party check_1f21668d2bba_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_46.action = .yes ∧ qualification check_1f21668d2bba_46 e = .yes :=
  review_iff check_1f21668d2bba_46 e
example : tests check_1f21668d2bba_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十八条（节选）　突发事件发生地受灾人员失去居住条件需要过渡性安置的，事发地县级人民政府应当采取多种方式安置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_48 : Rule :=
  ⟨"突发事件发生地受灾人员失去居住条件需要过渡性安置的", "事发地县级人民政府", "", "采取多种方式安置", .duty⟩
theorem rule_1f21668d2bba_48 (e : Evidence) :
    review check_1f21668d2bba_48 e = outcome check_1f21668d2bba_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_48.context = .yes ∧ e.party check_1f21668d2bba_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_48.action = .yes ∧ qualification check_1f21668d2bba_48 e = .yes :=
  review_iff check_1f21668d2bba_48 e
example : tests check_1f21668d2bba_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十九条（节选）　突发事件对事发地经济社会造成严重影响的，县级以上人民政府应当根据损失评估情况和有关规定，依法给予税费减免、财政资助等政策扶持，组织提供物资和人力等支援。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f21668d2bba_49 : Rule :=
  ⟨"突发事件对事发地经济社会造成严重影响的", "县级以上人民政府", "", "根据损失评估情况和有关规定，依法给予税费减免、财政资助等政策扶持，组织提供物资和人力等支援", .duty⟩
theorem rule_1f21668d2bba_49 (e : Evidence) :
    review check_1f21668d2bba_49 e = outcome check_1f21668d2bba_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_49.context = .yes ∧ e.party check_1f21668d2bba_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_49.action = .yes ∧ qualification check_1f21668d2bba_49 e = .yes :=
  review_iff check_1f21668d2bba_49 e
example : tests check_1f21668d2bba_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第八条（节选）　县级以上红十字会应当加强人道传播和资源动员，增强人道救助能力，广泛动员社会力量，参与助医、助学、助困、助幼、助老、助残等社会救助以及与其职责相关的其他人道主义服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bedbd3cbe742_8 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "加强人道传播和资源动员，增强人道救助能力，广泛动员社会力量，参与助医、助学、助困、助幼、助老、助残等社会救助以及与其职责相关的其他人道主义服务活动", .duty⟩
theorem rule_bedbd3cbe742_8 (e : Evidence) :
    review check_bedbd3cbe742_8 e = outcome check_bedbd3cbe742_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_8.context = .yes ∧ e.party check_bedbd3cbe742_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_8.action = .yes ∧ qualification check_bedbd3cbe742_8 e = .yes :=
  review_iff check_bedbd3cbe742_8 e
example : tests check_bedbd3cbe742_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十五条（节选）　公安机关应当及时受理报警，并依法查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d3cafba063_15 : Rule :=
  ⟨"公安机关", "公安机关", "及时", "受理报警，并依法查处", .duty⟩
theorem rule_d3d3cafba063_15 (e : Evidence) :
    review check_d3d3cafba063_15 e = outcome check_d3d3cafba063_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_15.context = .yes ∧ e.party check_d3d3cafba063_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_15.action = .yes ∧ qualification check_d3d3cafba063_15 e = .yes :=
  review_iff check_d3d3cafba063_15 e
example : tests check_d3d3cafba063_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十八条（节选）　县级以上人民政府应当完善职工基本医疗保险、城乡居民基本医疗保险、大病保险和医疗救助制度，保障老年人的基本医疗需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d3cafba063_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "完善职工基本医疗保险、城乡居民基本医疗保险、大病保险和医疗救助制度，保障老年人的基本医疗需要", .duty⟩
theorem rule_d3d3cafba063_18 (e : Evidence) :
    review check_d3d3cafba063_18 e = outcome check_d3d3cafba063_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_18.context = .yes ∧ e.party check_d3d3cafba063_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_18.action = .yes ∧ qualification check_d3d3cafba063_18 e = .yes :=
  review_iff check_d3d3cafba063_18 e
example : tests check_d3d3cafba063_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十六条（节选）　县级以上人民政府及其发展改革、人力资源社会保障、卫生健康等有关部门应当制定养老产业政策和措施，鼓励和引导社会资本发展休闲养生健康特色养老产业、老年健康服务管理产业、老年用品相关产业、中医药及壮瑶等民族医药产业，满足老年人不同层次、多样化的养老服务需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d3cafba063_36 : Rule :=
  ⟨"县级以上人民政府及其发展改革、人力资源社会保障、卫生健康等有关部门", "县级以上人民政府及其发展改革、人力资源社会保障、卫生健康等有关部门", "", "制定养老产业政策和措施，鼓励和引导社会资本发展休闲养生健康特色养老产业、老年健康服务管理产业、老年用品相关产业、中医药及壮瑶等民族医药产业，满足老年人不同层次、多样化的养老服务需求", .duty⟩
theorem rule_d3d3cafba063_36 (e : Evidence) :
    review check_d3d3cafba063_36 e = outcome check_d3d3cafba063_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_36.context = .yes ∧ e.party check_d3d3cafba063_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_36.action = .yes ∧ qualification check_d3d3cafba063_36 e = .yes :=
  review_iff check_d3d3cafba063_36 e
example : tests check_d3d3cafba063_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十八条（节选）　公安、司法行政、市场监督管理、广播电视、新闻出版、金融监督管理、工业和信息化、文化和旅游等有关部门，应当对老年人开展防骗、维权等宣传教育活动，及时处理侵害老年人消费权益的控告、投诉和举报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d3cafba063_38 : Rule :=
  ⟨"公安、司法行政、市场监督管理、广播电视、新闻出版、金融监督管理、工业和信息化、文化和旅游等有关部门，", "本分句依上下文确定的适用主体", "", "对老年人开展防骗、维权等宣传教育活动，及时处理侵害老年人消费权益的控告、投诉和举报", .duty⟩
theorem rule_d3d3cafba063_38 (e : Evidence) :
    review check_d3d3cafba063_38 e = outcome check_d3d3cafba063_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_38.context = .yes ∧ e.party check_d3d3cafba063_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_38.action = .yes ∧ qualification check_d3d3cafba063_38 e = .yes :=
  review_iff check_d3d3cafba063_38 e
example : tests check_d3d3cafba063_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十一条（节选）　在巴马盘阳河流域从事集中养殖畜禽、加工农畜产品的单位和个人，应当对病死畜禽、畜禽粪便、废水和其他废弃物进行无害化处理或者综合利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f787d9297f_31 : Rule :=
  ⟨"在巴马盘阳河流域从事集中养殖畜禽、加工农畜产品的单位和个人，", "本分句依上下文确定的适用主体", "", "对病死畜禽、畜禽粪便、废水和其他废弃物进行无害化处理或者综合利用", .duty⟩
theorem rule_43f787d9297f_31 (e : Evidence) :
    review check_43f787d9297f_31 e = outcome check_43f787d9297f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_31.context = .yes ∧ e.party check_43f787d9297f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_31.action = .yes ∧ qualification check_43f787d9297f_31 e = .yes :=
  review_iff check_43f787d9297f_31 e
example : tests check_43f787d9297f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十五条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门应当采取有效措施，加强对流域内森林资源、珍稀濒危野生动植物、自然地貌、地质遗迹的管理和保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f787d9297f_35 : Rule :=
  ⟨"河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门", "河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门", "", "采取有效措施，加强对流域内森林资源、珍稀濒危野生动植物、自然地貌、地质遗迹的管理和保护", .duty⟩
theorem rule_43f787d9297f_35 (e : Evidence) :
    review check_43f787d9297f_35 e = outcome check_43f787d9297f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_35.context = .yes ∧ e.party check_43f787d9297f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_35.action = .yes ∧ qualification check_43f787d9297f_35 e = .yes :=
  review_iff check_43f787d9297f_35 e
example : tests check_43f787d9297f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十二条（节选）　平陆运河建设保留的原河道，经论证符合条件的，可以用于建设港口设施、船舶应急锚地以及紧急避险水域等，提高平陆运河通航保障和原河道利用水平。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f953ef1d4022_12 : Rule :=
  ⟨"平陆运河建设保留的原河道，经论证符合条件的，", "本分句依上下文确定的适用主体", "", "用于建设港口设施、船舶应急锚地以及紧急避险水域等，提高平陆运河通航保障和原河道利用水平", .choice⟩
theorem rule_f953ef1d4022_12 (e : Evidence) :
    review check_f953ef1d4022_12 e = outcome check_f953ef1d4022_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f953ef1d4022_12.context = .yes ∧ e.party check_f953ef1d4022_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f953ef1d4022_12.action = .yes ∧ qualification check_f953ef1d4022_12 e = .yes :=
  review_iff check_f953ef1d4022_12 e
example : tests check_f953ef1d4022_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第五条（节选）　县级以上人民政府广播电视行政主管部门负责本行政区域内广播电视管理工作，发展改革、工业和信息化、公安、财政、工商、物价等有关部门应当按照各自职责做好广播电视管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8980488282e3_5 : Rule :=
  ⟨"县级以上人民政府广播电视行政主管部门负责本行政区域内广播电视管理工作", "发展改革、工业和信息化、公安、财政、工商、物价等有关部门", "", "按照各自职责做好广播电视管理工作", .duty⟩
theorem rule_8980488282e3_5 (e : Evidence) :
    review check_8980488282e3_5 e = outcome check_8980488282e3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8980488282e3_5.context = .yes ∧ e.party check_8980488282e3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8980488282e3_5.action = .yes ∧ qualification check_8980488282e3_5 e = .yes :=
  review_iff check_8980488282e3_5 e
example : tests check_8980488282e3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十一条（节选）　从事建设工程监理、质量检测、咨询、招标投标代理等中介服务活动的机构，应当按照其资质等级和经营范围开展中介服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6dcfe50c32d3_21 : Rule :=
  ⟨"从事建设工程监理、质量检测、咨询、招标投标代理等中介服务活动的机构，", "本分句依上下文确定的适用主体", "", "按照其资质等级和经营范围开展中介服务活动", .duty⟩
theorem rule_6dcfe50c32d3_21 (e : Evidence) :
    review check_6dcfe50c32d3_21 e = outcome check_6dcfe50c32d3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_21.context = .yes ∧ e.party check_6dcfe50c32d3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_21.action = .yes ∧ qualification check_6dcfe50c32d3_21 e = .yes :=
  review_iff check_6dcfe50c32d3_21 e
example : tests check_6dcfe50c32d3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第六条（节选）　从事工程勘察设计活动的单位，应当取得工程勘察设计资格证书（以下简称资格证书）。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_992dd5d68951_6 : Rule :=
  ⟨"从事工程勘察设计活动的单位，", "本分句依上下文确定的适用主体", "", "取得工程勘察设计资格证书（以下简称资格证书）", .duty⟩
theorem rule_992dd5d68951_6 (e : Evidence) :
    review check_992dd5d68951_6 e = outcome check_992dd5d68951_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_992dd5d68951_6.context = .yes ∧ e.party check_992dd5d68951_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_992dd5d68951_6.action = .yes ∧ qualification check_992dd5d68951_6 e = .yes :=
  review_iff check_992dd5d68951_6 e
example : tests check_992dd5d68951_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第九条（节选）　有关单位和个人对工程质量有异议或者对工程建设中使用的建筑材料、构配件、设备等质量有异议的，可以委托具有相应资格的工程质量检测机构或者产品质量检验机构进行检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8d6f1c2289c_9 : Rule :=
  ⟨"有关单位和个人对工程质量有异议或者对工程建设中使用的建筑材料、构配件、设备等质量有异议的，", "本分句依上下文确定的适用主体", "", "委托具有相应资格的工程质量检测机构或者产品质量检验机构进行检测", .choice⟩
theorem rule_e8d6f1c2289c_9 (e : Evidence) :
    review check_e8d6f1c2289c_9 e = outcome check_e8d6f1c2289c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_9.context = .yes ∧ e.party check_e8d6f1c2289c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_9.action = .yes ∧ qualification check_e8d6f1c2289c_9 e = .yes :=
  review_iff check_e8d6f1c2289c_9 e
example : tests check_e8d6f1c2289c_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十四条（节选）　建设工程出现质量事故，业主应当在24小时内向当地建设行政主管部门或者有关主管部门报告，并会同施工、监理、原勘察、原设计单位提出处理质量事故的意见或者方案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8d6f1c2289c_14 : Rule :=
  ⟨"建设工程出现质量事故", "业主", "", "在24小时内向当地建设行政主管部门或者有关主管部门报告，并会同施工、监理、原勘察、原设计单位提出处理质量事故的意见或者方案", .duty⟩
theorem rule_e8d6f1c2289c_14 (e : Evidence) :
    review check_e8d6f1c2289c_14 e = outcome check_e8d6f1c2289c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_14.context = .yes ∧ e.party check_e8d6f1c2289c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_14.action = .yes ∧ qualification check_e8d6f1c2289c_14 e = .yes :=
  review_iff check_e8d6f1c2289c_14 e
example : tests check_e8d6f1c2289c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十四条（节选）　因勘察、设计、施工的原因造成工程质量事故，勘察、设计、施工单位应当依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8d6f1c2289c_34 : Rule :=
  ⟨"因勘察、设计、施工的原因造成工程质量事故", "勘察、设计、施工单位", "依法", "承担责任", .duty⟩
theorem rule_e8d6f1c2289c_34 (e : Evidence) :
    review check_e8d6f1c2289c_34 e = outcome check_e8d6f1c2289c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_34.context = .yes ∧ e.party check_e8d6f1c2289c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_34.action = .yes ∧ qualification check_e8d6f1c2289c_34 e = .yes :=
  review_iff check_e8d6f1c2289c_34 e
example : tests check_e8d6f1c2289c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十五条（节选）　征集任务数较少的县（市、区），可以由设区的市人民政府征兵办公室会同同级人民政府卫生健康部门划片集中设立征兵体检站。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e77a4d17dba5_15 : Rule :=
  ⟨"征集任务数较少的县（市、区），", "本分句依上下文确定的适用主体", "", "由设区的市人民政府征兵办公室会同同级人民政府卫生健康部门划片集中设立征兵体检站", .choice⟩
theorem rule_e77a4d17dba5_15 (e : Evidence) :
    review check_e77a4d17dba5_15 e = outcome check_e77a4d17dba5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_15.context = .yes ∧ e.party check_e77a4d17dba5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_15.action = .yes ∧ qualification check_e77a4d17dba5_15 e = .yes :=
  review_iff check_e77a4d17dba5_15 e
example : tests check_e77a4d17dba5_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十九条（节选）　采取兵役机关送兵方式交接新兵的，设区的市人民政府征兵办公室应当根据送兵任务，细化送兵计划，选配送兵人员，组织业务培训，明确送兵地点、时限、联系方式、安全措施和其他注意事项，并组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e77a4d17dba5_19 : Rule :=
  ⟨"采取兵役机关送兵方式交接新兵的，设区的市人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "根据送兵任务，细化送兵计划，选配送兵人员，组织业务培训，明确送兵地点、时限、联系方式、安全措施和其他注意事项，并组织实施", .duty⟩
theorem rule_e77a4d17dba5_19 (e : Evidence) :
    review check_e77a4d17dba5_19 e = outcome check_e77a4d17dba5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_19.context = .yes ∧ e.party check_e77a4d17dba5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_19.action = .yes ∧ qualification check_e77a4d17dba5_19 e = .yes :=
  review_iff check_e77a4d17dba5_19 e
example : tests check_e77a4d17dba5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十一条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府应当建立协调机制，提供需求信息，引导志愿服务组织和志愿者及时有序开展志愿服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36cb7aec25a5_31 : Rule :=
  ⟨"发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的", "有关人民政府", "", "建立协调机制，提供需求信息，引导志愿服务组织和志愿者及时有序开展志愿服务活动", .duty⟩
theorem rule_36cb7aec25a5_31 (e : Evidence) :
    review check_36cb7aec25a5_31 e = outcome check_36cb7aec25a5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_31.context = .yes ∧ e.party check_36cb7aec25a5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_31.action = .yes ∧ qualification check_36cb7aec25a5_31 e = .yes :=
  review_iff check_36cb7aec25a5_31 e
example : tests check_36cb7aec25a5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当对扶贫对象中的军烈属、低保对象、留守儿童、留守老人、留守妇女、农村特困人员、残疾人、孤儿，以及失独家庭、因病致贫或者因病返贫贫困户、人口较少民族中的贫困户等重点贫困群体，在扶贫贷款、以工代赈、劳动力转移就业、扶贫产业项目或者困难救济等方面予以倾斜扶持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc06983fe49c_38 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "对扶贫对象中的军烈属、低保对象、留守儿童、留守老人、留守妇女、农村特困人员、残疾人、孤儿，以及失独家庭、因病致贫或者因病返贫贫困户、人口较少民族中的贫困户等重点贫困群体，在扶贫贷款、以工代赈、劳动力转移就业、扶贫产业项目或者困难救济等方面予以倾斜扶持", .duty⟩
theorem rule_cc06983fe49c_38 (e : Evidence) :
    review check_cc06983fe49c_38 e = outcome check_cc06983fe49c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_38.context = .yes ∧ e.party check_cc06983fe49c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_38.action = .yes ∧ qualification check_cc06983fe49c_38 e = .yes :=
  review_iff check_cc06983fe49c_38 e
example : tests check_cc06983fe49c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十四条（节选）　举办各类技术交易会的，举办单位应当向当地公安、消防和市场监督管理部门备案，并接受有关部门的监督和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c787f8783220_14 : Rule :=
  ⟨"举办各类技术交易会的", "举办单位", "", "向当地公安、消防和市场监督管理部门备案，并接受有关部门的监督和管理", .duty⟩
theorem rule_c787f8783220_14 (e : Evidence) :
    review check_c787f8783220_14 e = outcome check_c787f8783220_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_14.context = .yes ∧ e.party check_c787f8783220_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_14.action = .yes ∧ qualification check_c787f8783220_14 e = .yes :=
  review_iff check_c787f8783220_14 e
example : tests check_c787f8783220_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十四条（节选）　各级人民政府应当加强节水工程、设施建设和工艺技术推广，鼓励和支持社会节约用水，提高水资源利用效率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c0ff846b905_14 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强节水工程、设施建设和工艺技术推广，鼓励和支持社会节约用水，提高水资源利用效率", .duty⟩
theorem rule_3c0ff846b905_14 (e : Evidence) :
    review check_3c0ff846b905_14 e = outcome check_3c0ff846b905_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_14.context = .yes ∧ e.party check_3c0ff846b905_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_14.action = .yes ∧ qualification check_3c0ff846b905_14 e = .yes :=
  review_iff check_3c0ff846b905_14 e
example : tests check_3c0ff846b905_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六条（节选）　县级以上人民政府发展改革、住房和城乡建设、城市管理、生态环境、市场监督管理、教育、公安、交通运输、农业农村、卫生健康、商务、文化旅游、广播电视和网络信息安全等部门，工会、共产主义青年团、妇女联合会等人民团体，应当按照各自职责做好文明行为促进工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_6 : Rule :=
  ⟨"县级以上人民政府发展改革、住房和城乡建设、城市管理、生态环境、市场监督管理、教育、公安、交通运输、农业农村、卫生健康、商务、文化旅游、广播电视和网络信息安全等部门，工会、共产主义青年团、妇女联合会等人民团体，", "本分句依上下文确定的适用主体", "", "按照各自职责做好文明行为促进工作", .duty⟩
theorem rule_641e3d33b94c_6 (e : Evidence) :
    review check_641e3d33b94c_6 e = outcome check_641e3d33b94c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_6.context = .yes ∧ e.party check_641e3d33b94c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_6.action = .yes ∧ qualification check_641e3d33b94c_6 e = .yes :=
  review_iff check_641e3d33b94c_6 e
example : tests check_641e3d33b94c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十三条（节选）　医务人员应当言语文明，对患者实行人文关怀，加强与患者沟通交流；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_23 : Rule :=
  ⟨"医务人员", "医务人员", "", "言语文明，对患者实行人文关怀，加强与患者沟通交流", .duty⟩
theorem rule_641e3d33b94c_23 (e : Evidence) :
    review check_641e3d33b94c_23 e = outcome check_641e3d33b94c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_23.context = .yes ∧ e.party check_641e3d33b94c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_23.action = .yes ∧ qualification check_641e3d33b94c_23 e = .yes :=
  review_iff check_641e3d33b94c_23 e
example : tests check_641e3d33b94c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十九条（节选）　机场、火车站、汽车站、城市轨道交通车站、客运码头等应当规范设置购票区、等候区、出入通道，设置醒目导向标志，保持环境整洁卫生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_29 : Rule :=
  ⟨"机场、火车站、汽车站、城市轨道交通车站、客运码头等", "本分句依上下文确定的适用主体", "", "规范设置购票区、等候区、出入通道，设置醒目导向标志，保持环境整洁卫生", .duty⟩
theorem rule_641e3d33b94c_29 (e : Evidence) :
    review check_641e3d33b94c_29 e = outcome check_641e3d33b94c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_29.context = .yes ∧ e.party check_641e3d33b94c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_29.action = .yes ∧ qualification check_641e3d33b94c_29 e = .yes :=
  review_iff check_641e3d33b94c_29 e
example : tests check_641e3d33b94c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十七条（节选）　对实施见义勇为行为的公民，除按照规定予以表彰奖励外，本人或者家庭生活有困难的，县级以上人民政府应当予以救助和帮扶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_37 : Rule :=
  ⟨"对实施见义勇为行为的公民，除按照规定予以表彰奖励外，本人或者家庭生活有困难的", "县级以上人民政府", "", "予以救助和帮扶", .duty⟩
theorem rule_641e3d33b94c_37 (e : Evidence) :
    review check_641e3d33b94c_37 e = outcome check_641e3d33b94c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_37.context = .yes ∧ e.party check_641e3d33b94c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_37.action = .yes ∧ qualification check_641e3d33b94c_37 e = .yes :=
  review_iff check_641e3d33b94c_37 e
example : tests check_641e3d33b94c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
