import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十七条（节选）　在公园内开展健身、娱乐等活动，应当服从公园管理机构（单位）的管理，遵守环境噪声及安全管理等相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91a3e2e534f7_37 : Rule :=
  ⟨"在公园内开展健身、娱乐等活动，", "本分句依上下文确定的适用主体", "", "服从公园管理机构（单位）的管理，遵守环境噪声及安全管理等相关规定", .duty⟩
theorem rule_91a3e2e534f7_37 (e : Evidence) :
    review check_91a3e2e534f7_37 e = outcome check_91a3e2e534f7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_91a3e2e534f7_37.context = .yes ∧ e.party check_91a3e2e534f7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91a3e2e534f7_37.action = .yes ∧ qualification check_91a3e2e534f7_37 e = .yes :=
  review_iff check_91a3e2e534f7_37 e
example : tests check_91a3e2e534f7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第五条（节选）　发展和改革、市场监督管理、园林和环境卫生、交通运输和港航、教育等部门应当按照各自职责，配合做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46551f9efa12_5 : Rule :=
  ⟨"发展和改革、市场监督管理、园林和环境卫生、交通运输和港航、教育等部门", "发展和改革、市场监督管理、园林和环境卫生、交通运输和港航、教育等部门", "", "按照各自职责，配合做好养犬管理工作", .duty⟩
theorem rule_46551f9efa12_5 (e : Evidence) :
    review check_46551f9efa12_5 e = outcome check_46551f9efa12_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_46551f9efa12_5.context = .yes ∧ e.party check_46551f9efa12_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46551f9efa12_5.action = .yes ∧ qualification check_46551f9efa12_5 e = .yes :=
  review_iff check_46551f9efa12_5 e
example : tests check_46551f9efa12_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第三十三条（节选）　任何单位和个人发现流浪犬只，可以将其送交犬类收容场所或者报告公安机关。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46551f9efa12_33 : Rule :=
  ⟨"任何单位和个人发现流浪犬只，", "本分句依上下文确定的适用主体", "", "将其送交犬类收容场所或者报告公安机关", .choice⟩
theorem rule_46551f9efa12_33 (e : Evidence) :
    review check_46551f9efa12_33 e = outcome check_46551f9efa12_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_46551f9efa12_33.context = .yes ∧ e.party check_46551f9efa12_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46551f9efa12_33.action = .yes ∧ qualification check_46551f9efa12_33 e = .yes :=
  review_iff check_46551f9efa12_33 e
example : tests check_46551f9efa12_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十条（节选）　市交通部门应当会同公安、规划、建设等部门规划、建设出租汽车营业站点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb2336caf7cb_30 : Rule :=
  ⟨"市交通部门", "市交通部门", "", "会同公安、规划、建设等部门规划、建设出租汽车营业站点", .duty⟩
theorem rule_eb2336caf7cb_30 (e : Evidence) :
    review check_eb2336caf7cb_30 e = outcome check_eb2336caf7cb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2336caf7cb_30.context = .yes ∧ e.party check_eb2336caf7cb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2336caf7cb_30.action = .yes ∧ qualification check_eb2336caf7cb_30 e = .yes :=
  review_iff check_eb2336caf7cb_30 e
example : tests check_eb2336caf7cb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十六条（节选）　乘客应当文明乘车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb2336caf7cb_36 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "文明乘车", .duty⟩
theorem rule_eb2336caf7cb_36 (e : Evidence) :
    review check_eb2336caf7cb_36 e = outcome check_eb2336caf7cb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2336caf7cb_36.context = .yes ∧ e.party check_eb2336caf7cb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2336caf7cb_36.action = .yes ∧ qualification check_eb2336caf7cb_36 e = .yes :=
  review_iff check_eb2336caf7cb_36 e
example : tests check_eb2336caf7cb_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十二条（节选）　拟提请市人大常委会会议审议的地方性法规案，应当在会议举行的十五日前将法规案送市人大常委会；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8857ef91bd5b_22 : Rule :=
  ⟨"拟提请市人大常委会会议审议的地方性法规案，", "本分句依上下文确定的适用主体", "", "在会议举行的十五日前将法规案送市人大常委会", .duty⟩
theorem rule_8857ef91bd5b_22 (e : Evidence) :
    review check_8857ef91bd5b_22 e = outcome check_8857ef91bd5b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8857ef91bd5b_22.context = .yes ∧ e.party check_8857ef91bd5b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8857ef91bd5b_22.action = .yes ∧ qualification check_8857ef91bd5b_22 e = .yes :=
  review_iff check_8857ef91bd5b_22 e
example : tests check_8857ef91bd5b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十七条（节选）　在街道、广场、公园、公共绿地等公共场所组织或者开展娱乐、聚会、广场舞、体育锻炼等活动，应当加强自律管理，自觉遵守公共场所相关规定，采取有效措施，防止噪声污染；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6b1965e2153_17 : Rule :=
  ⟨"在街道、广场、公园、公共绿地等公共场所组织或者开展娱乐、聚会、广场舞、体育锻炼等活动，", "本分句依上下文确定的适用主体", "", "加强自律管理，自觉遵守公共场所相关规定，采取有效措施，防止噪声污染", .duty⟩
theorem rule_c6b1965e2153_17 (e : Evidence) :
    review check_c6b1965e2153_17 e = outcome check_c6b1965e2153_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6b1965e2153_17.context = .yes ∧ e.party check_c6b1965e2153_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6b1965e2153_17.action = .yes ∧ qualification check_c6b1965e2153_17 e = .yes :=
  review_iff check_c6b1965e2153_17 e
example : tests check_c6b1965e2153_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十七条（节选）　毗邻机场、地震监测台站、气象台、电台、电视台和通讯（含微波，卫星通讯）、电力等设施新建、扩建、改建各类建设工程的，应当在净空、视距、传输、抗干扰等方面符合其专业控制要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfbbf9ab7d58_47 : Rule :=
  ⟨"毗邻机场、地震监测台站、气象台、电台、电视台和通讯（含微波，卫星通讯）、电力等设施新建、扩建、改建各类建设工程的，", "本分句依上下文确定的适用主体", "", "在净空、视距、传输、抗干扰等方面符合其专业控制要求", .duty⟩
theorem rule_bfbbf9ab7d58_47 (e : Evidence) :
    review check_bfbbf9ab7d58_47 e = outcome check_bfbbf9ab7d58_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfbbf9ab7d58_47.context = .yes ∧ e.party check_bfbbf9ab7d58_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfbbf9ab7d58_47.action = .yes ∧ qualification check_bfbbf9ab7d58_47 e = .yes :=
  review_iff check_bfbbf9ab7d58_47 e
example : tests check_bfbbf9ab7d58_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十六条（节选）　连续停水超过二十四小时的，应当采取应急供水措施，为居民生活提供基本用水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d249ff2f7c_26 : Rule :=
  ⟨"连续停水超过二十四小时的，", "本分句依上下文确定的适用主体", "", "采取应急供水措施，为居民生活提供基本用水", .duty⟩
theorem rule_e7d249ff2f7c_26 (e : Evidence) :
    review check_e7d249ff2f7c_26 e = outcome check_e7d249ff2f7c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_26.context = .yes ∧ e.party check_e7d249ff2f7c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_26.action = .yes ∧ qualification check_e7d249ff2f7c_26 e = .yes :=
  review_iff check_e7d249ff2f7c_26 e
example : tests check_e7d249ff2f7c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十七条（节选）　用户需要变更用户名称、增加供水量、变更用水性质、迁移水表、终止用水的，应当向城市供水企业申请办理有关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d249ff2f7c_27 : Rule :=
  ⟨"用户需要变更用户名称、增加供水量、变更用水性质、迁移水表、终止用水的，", "本分句依上下文确定的适用主体", "", "向城市供水企业申请办理有关手续", .duty⟩
theorem rule_e7d249ff2f7c_27 (e : Evidence) :
    review check_e7d249ff2f7c_27 e = outcome check_e7d249ff2f7c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_27.context = .yes ∧ e.party check_e7d249ff2f7c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_27.action = .yes ∧ qualification check_e7d249ff2f7c_27 e = .yes :=
  review_iff check_e7d249ff2f7c_27 e
example : tests check_e7d249ff2f7c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十二条（节选）　发生城市供水突发事件、公共安全事故，城市供水企业不依法采取应急措施、不配合政府采取的供水管制措施，危及或者可能严重危及公共安全时，经市人民政府同意，市水行政主管部门可以对城市供水企业实行临时接管。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d249ff2f7c_42 : Rule :=
  ⟨"发生城市供水突发事件、公共安全事故，城市供水企业不依法采取应急措施、不配合政府采取的供水管制措施，危及或者可能严重危及公共安全时，经市人民政府同意", "市水行政主管部门", "", "对城市供水企业实行临时接管", .choice⟩
theorem rule_e7d249ff2f7c_42 (e : Evidence) :
    review check_e7d249ff2f7c_42 e = outcome check_e7d249ff2f7c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_42.context = .yes ∧ e.party check_e7d249ff2f7c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_42.action = .yes ∧ qualification check_e7d249ff2f7c_42 e = .yes :=
  review_iff check_e7d249ff2f7c_42 e
example : tests check_e7d249ff2f7c_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十五条（节选）　施工作业需排水的，建设单位应当已修建预处理设施，且排水符合本条第一款第二项规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d249ff2f7c_45 : Rule :=
  ⟨"施工作业需排水的", "建设单位", "", "已修建预处理设施，且排水符合本条第一款第二项规定的标准", .duty⟩
theorem rule_e7d249ff2f7c_45 (e : Evidence) :
    review check_e7d249ff2f7c_45 e = outcome check_e7d249ff2f7c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_45.context = .yes ∧ e.party check_e7d249ff2f7c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_45.action = .yes ∧ qualification check_e7d249ff2f7c_45 e = .yes :=
  review_iff check_e7d249ff2f7c_45 e
example : tests check_e7d249ff2f7c_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十九条（节选）　从事餐饮、美容美发、洗车、汽车修理、加油站等经营项目以及建设项目施工的排水户，应当按照国家技术规范建设相应的隔油池、毛发收集池、沉砂池等污水预处理设施，并定期清疏，保障预处理设施正常运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d249ff2f7c_49 : Rule :=
  ⟨"从事餐饮、美容美发、洗车、汽车修理、加油站等经营项目以及建设项目施工的排水户，", "本分句依上下文确定的适用主体", "", "按照国家技术规范建设相应的隔油池、毛发收集池、沉砂池等污水预处理设施，并定期清疏，保障预处理设施正常运行", .duty⟩
theorem rule_e7d249ff2f7c_49 (e : Evidence) :
    review check_e7d249ff2f7c_49 e = outcome check_e7d249ff2f7c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_49.context = .yes ∧ e.party check_e7d249ff2f7c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_49.action = .yes ∧ qualification check_e7d249ff2f7c_49 e = .yes :=
  review_iff check_e7d249ff2f7c_49 e
example : tests check_e7d249ff2f7c_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十六条（节选）　人行道的乔木覆盖率不得低于百分之八十。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b0caa63b752_16 : Rule :=
  ⟨"人行道的乔木覆盖率", "本分句依上下文确定的适用主体", "", "低于百分之八十", .ban⟩
theorem rule_3b0caa63b752_16 (e : Evidence) :
    review check_3b0caa63b752_16 e = outcome check_3b0caa63b752_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b0caa63b752_16.context = .yes ∧ e.party check_3b0caa63b752_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b0caa63b752_16.action = .yes ∧ qualification check_3b0caa63b752_16 e = .yes :=
  review_iff check_3b0caa63b752_16 e
example : tests check_3b0caa63b752_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十六条（节选）　志愿者、志愿服务组织参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，应当服从有关人民政府应急指挥机构的统一指挥、协调和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd2b0c6a2d57_26 : Rule :=
  ⟨"志愿者、志愿服务组织参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，", "本分句依上下文确定的适用主体", "", "服从有关人民政府应急指挥机构的统一指挥、协调和管理", .duty⟩
theorem rule_fd2b0c6a2d57_26 (e : Evidence) :
    review check_fd2b0c6a2d57_26 e = outcome check_fd2b0c6a2d57_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd2b0c6a2d57_26.context = .yes ∧ e.party check_fd2b0c6a2d57_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd2b0c6a2d57_26.action = .yes ∧ qualification check_fd2b0c6a2d57_26 e = .yes :=
  review_iff check_fd2b0c6a2d57_26 e
example : tests check_fd2b0c6a2d57_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十二条（节选）　市、区房屋行政管理部门应当督促和指导房屋安全责任人落实危险房屋治理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60382a2061a4_32 : Rule :=
  ⟨"市、区房屋行政管理部门", "市、区房屋行政管理部门", "", "督促和指导房屋安全责任人落实危险房屋治理措施", .duty⟩
theorem rule_60382a2061a4_32 (e : Evidence) :
    review check_60382a2061a4_32 e = outcome check_60382a2061a4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_60382a2061a4_32.context = .yes ∧ e.party check_60382a2061a4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60382a2061a4_32.action = .yes ∧ qualification check_60382a2061a4_32 e = .yes :=
  review_iff check_60382a2061a4_32 e
example : tests check_60382a2061a4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十一条（节选）　单位或者个人发现蚁害，可以委托白蚁防治单位进行灭治。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60382a2061a4_41 : Rule :=
  ⟨"单位或者个人发现蚁害，", "本分句依上下文确定的适用主体", "", "委托白蚁防治单位进行灭治", .choice⟩
theorem rule_60382a2061a4_41 (e : Evidence) :
    review check_60382a2061a4_41 e = outcome check_60382a2061a4_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_60382a2061a4_41.context = .yes ∧ e.party check_60382a2061a4_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60382a2061a4_41.action = .yes ∧ qualification check_60382a2061a4_41 e = .yes :=
  review_iff check_60382a2061a4_41 e
example : tests check_60382a2061a4_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十六条（节选）　公安、教育等行政管理部门在办理暂住户口登记和暂（居）住证、接受义务教育阶段入学申请及其他需要出示房屋租赁备案证明的事项时，发现未取得房屋租赁备案证明的，应当告知申请人依照本条例办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_817aa7a2d896_26 : Rule :=
  ⟨"公安、教育等行政管理部门在办理暂住户口登记和暂（居）住证、接受义务教育阶段入学申请及其他需要出示房屋租赁备案证明的事项时，发现未取得房屋租赁备案证明的，", "本分句依上下文确定的适用主体", "", "告知申请人依照本条例办理", .duty⟩
theorem rule_817aa7a2d896_26 (e : Evidence) :
    review check_817aa7a2d896_26 e = outcome check_817aa7a2d896_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_817aa7a2d896_26.context = .yes ∧ e.party check_817aa7a2d896_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_817aa7a2d896_26.action = .yes ∧ qualification check_817aa7a2d896_26 e = .yes :=
  review_iff check_817aa7a2d896_26 e
example : tests check_817aa7a2d896_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十七条（节选）　单独建立政府专职消防队有困难的镇，可以与相邻镇、本镇辖区内单位或者邻近单位联合组建。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb1b3e249e94_27 : Rule :=
  ⟨"单独建立政府专职消防队有困难的镇，", "本分句依上下文确定的适用主体", "", "与相邻镇、本镇辖区内单位或者邻近单位联合组建", .choice⟩
theorem rule_bb1b3e249e94_27 (e : Evidence) :
    review check_bb1b3e249e94_27 e = outcome check_bb1b3e249e94_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_27.context = .yes ∧ e.party check_bb1b3e249e94_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_27.action = .yes ∧ qualification check_bb1b3e249e94_27 e = .yes :=
  review_iff check_bb1b3e249e94_27 e
example : tests check_bb1b3e249e94_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三条（节选）　燃气的生产、储存、输配、经营和使用，必须贯彻“安全第一，预防为主”的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a85441047056_3 : Rule :=
  ⟨"燃气的生产、储存、输配、经营和使用，", "本分句依上下文确定的适用主体", "", "贯彻“安全第一，预防为主”的方针", .duty⟩
theorem rule_a85441047056_3 (e : Evidence) :
    review check_a85441047056_3 e = outcome check_a85441047056_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a85441047056_3.context = .yes ∧ e.party check_a85441047056_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a85441047056_3.action = .yes ∧ qualification check_a85441047056_3 e = .yes :=
  review_iff check_a85441047056_3 e
example : tests check_a85441047056_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十二条（节选）　市、区爱卫会应当健全爱国卫生工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b5b02c7cf71_12 : Rule :=
  ⟨"市、区爱卫会", "本分句依上下文确定的适用主体", "", "健全爱国卫生工作机制", .duty⟩
theorem rule_6b5b02c7cf71_12 (e : Evidence) :
    review check_6b5b02c7cf71_12 e = outcome check_6b5b02c7cf71_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b5b02c7cf71_12.context = .yes ∧ e.party check_6b5b02c7cf71_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b5b02c7cf71_12.action = .yes ∧ qualification check_6b5b02c7cf71_12 e = .yes :=
  review_iff check_6b5b02c7cf71_12 e
example : tests check_6b5b02c7cf71_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十六条（节选）　市、区人民政府及各单位应当依据《海口市病媒生物预防控制管理办法》的有关规定，组织落实本辖区或者本单位病媒生物的预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b5b02c7cf71_36 : Rule :=
  ⟨"市、区人民政府及各单位", "市、区人民政府及各单位", "", "依据《海口市病媒生物预防控制管理办法》的有关规定，组织落实本辖区或者本单位病媒生物的预防控制工作", .duty⟩
theorem rule_6b5b02c7cf71_36 (e : Evidence) :
    review check_6b5b02c7cf71_36 e = outcome check_6b5b02c7cf71_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b5b02c7cf71_36.context = .yes ∧ e.party check_6b5b02c7cf71_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b5b02c7cf71_36.action = .yes ∧ qualification check_6b5b02c7cf71_36 e = .yes :=
  review_iff check_6b5b02c7cf71_36 e
example : tests check_6b5b02c7cf71_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第五十二条（节选）　有关行政执法部门在对爱国卫生工作执法过程中，如遇妨碍公务、执法行为受到阻挠等情况，需要公安机关协助时，公安机关应当依法予以处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b5b02c7cf71_52 : Rule :=
  ⟨"有关行政执法部门在对爱国卫生工作执法过程中，如遇妨碍公务、执法行为受到阻挠等情况，需要公安机关协助时", "公安机关", "依法", "予以处理", .duty⟩
theorem rule_6b5b02c7cf71_52 (e : Evidence) :
    review check_6b5b02c7cf71_52 e = outcome check_6b5b02c7cf71_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b5b02c7cf71_52.context = .yes ∧ e.party check_6b5b02c7cf71_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b5b02c7cf71_52.action = .yes ∧ qualification check_6b5b02c7cf71_52 e = .yes :=
  review_iff check_6b5b02c7cf71_52 e
example : tests check_6b5b02c7cf71_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第七条（节选）　市公安机关交通管理部门、教育等有关行政主管部门、实施高级中等教育的学校、电动自行车销售商等，应当加强驾驶电动自行车知识和通行规则的宣传教育，提高电动自行车驾驶人的交通安全意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6156c519629_7 : Rule :=
  ⟨"市公安机关交通管理部门、教育等有关行政主管部门、实施高级中等教育的学校、电动自行车销售商等，", "本分句依上下文确定的适用主体", "", "加强驾驶电动自行车知识和通行规则的宣传教育，提高电动自行车驾驶人的交通安全意识", .duty⟩
theorem rule_c6156c519629_7 (e : Evidence) :
    review check_c6156c519629_7 e = outcome check_c6156c519629_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6156c519629_7.context = .yes ∧ e.party check_c6156c519629_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6156c519629_7.action = .yes ∧ qualification check_c6156c519629_7 e = .yes :=
  review_iff check_c6156c519629_7 e
example : tests check_c6156c519629_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十三条（节选）　电动自行车的销售商应当提供废旧电池更换、回收服务，按照规定建立台账，并将收集的废旧电池交由生产企业回收利用或者委托给具有危险废物处置资质的单位进行集中处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6156c519629_13 : Rule :=
  ⟨"电动自行车的销售商", "本分句依上下文确定的适用主体", "", "提供废旧电池更换、回收服务，按照规定建立台账，并将收集的废旧电池交由生产企业回收利用或者委托给具有危险废物处置资质的单位进行集中处置", .duty⟩
theorem rule_c6156c519629_13 (e : Evidence) :
    review check_c6156c519629_13 e = outcome check_c6156c519629_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6156c519629_13.context = .yes ∧ e.party check_c6156c519629_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6156c519629_13.action = .yes ∧ qualification check_c6156c519629_13 e = .yes :=
  review_iff check_c6156c519629_13 e
example : tests check_c6156c519629_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十九条（节选）　电动自行车、超标电动自行车的号牌、行驶证灭失、丢失或者损坏的，车辆所有人应当持本人身份证明，向市公安机关交通管理部门交验车辆申请换领或者补领。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6156c519629_19 : Rule :=
  ⟨"电动自行车、超标电动自行车的号牌、行驶证灭失、丢失或者损坏的", "车辆所有人", "", "持本人身份证明，向市公安机关交通管理部门交验车辆申请换领或者补领", .duty⟩
theorem rule_c6156c519629_19 (e : Evidence) :
    review check_c6156c519629_19 e = outcome check_c6156c519629_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6156c519629_19.context = .yes ∧ e.party check_c6156c519629_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6156c519629_19.action = .yes ∧ qualification check_c6156c519629_19 e = .yes :=
  review_iff check_c6156c519629_19 e
example : tests check_c6156c519629_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十五条（节选）　违法行为人在规定期限内接受处理后，扣押车辆的部门应当立即退还车辆；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6156c519629_55 : Rule :=
  ⟨"违法行为人在规定期限内接受处理后", "扣押车辆的部门", "立即", "退还车辆", .duty⟩
theorem rule_c6156c519629_55 (e : Evidence) :
    review check_c6156c519629_55 e = outcome check_c6156c519629_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6156c519629_55.context = .yes ∧ e.party check_c6156c519629_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6156c519629_55.action = .yes ∧ qualification check_c6156c519629_55 e = .yes :=
  review_iff check_c6156c519629_55 e
example : tests check_c6156c519629_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第四条（节选）　病媒生物预防控制工作应当坚持以环境治理和控制病媒生物孳生为主、药械控制为辅的综合预防控制原则，实行政府组织、部门协调、单位负责、全民参与相结合，集中预防控制与日常预防控制相结合，群众自行预防控制与专业预防控制服务相结合，控制孳生条件与直接消杀相结合的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_4 : Rule :=
  ⟨"病媒生物预防控制工作", "病媒生物预防控制工作", "", "坚持以环境治理和控制病媒生物孳生为主、药械控制为辅的综合预防控制原则，实行政府组织、部门协调、单位负责、全民参与相结合，集中预防控制与日常预防控制相结合，群众自行预防控制与专业预防控制服务相结合，控制孳生条件与直接消杀相结合的方针", .duty⟩
theorem rule_8d2962a991d6_4 (e : Evidence) :
    review check_8d2962a991d6_4 e = outcome check_8d2962a991d6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_4.context = .yes ∧ e.party check_8d2962a991d6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_4.action = .yes ∧ qualification check_8d2962a991d6_4 e = .yes :=
  review_iff check_8d2962a991d6_4 e
example : tests check_8d2962a991d6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第七条（节选）　镇人民政府、街道办事处以及居民委员会、村民委员会应当按照市、区爱卫会的部署，组织辖区内的单位、居民户统一开展病媒生物的消杀、清除、孳生场所的治理等预防控制活动，并做好监督检查工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_7 : Rule :=
  ⟨"镇人民政府、街道办事处以及居民委员会、村民委员会", "镇人民政府、街道办事处以及居民委员会、村民委员会", "", "按照市、区爱卫会的部署，组织辖区内的单位、居民户统一开展病媒生物的消杀、清除、孳生场所的治理等预防控制活动，并做好监督检查工作", .duty⟩
theorem rule_8d2962a991d6_7 (e : Evidence) :
    review check_8d2962a991d6_7 e = outcome check_8d2962a991d6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_7.context = .yes ∧ e.party check_8d2962a991d6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_7.action = .yes ∧ qualification check_8d2962a991d6_7 e = .yes :=
  review_iff check_8d2962a991d6_7 e
example : tests check_8d2962a991d6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第九条（节选）　广播、电视、报刊、网站等媒体应当开展对病媒生物预防控制的宣传，引导单位和个人参与病媒生物预防控制活动，配合做好相关健康教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_9 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体", "本分句依上下文确定的适用主体", "", "开展对病媒生物预防控制的宣传，引导单位和个人参与病媒生物预防控制活动，配合做好相关健康教育工作", .duty⟩
theorem rule_8d2962a991d6_9 (e : Evidence) :
    review check_8d2962a991d6_9 e = outcome check_8d2962a991d6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_9.context = .yes ∧ e.party check_8d2962a991d6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_9.action = .yes ∧ qualification check_8d2962a991d6_9 e = .yes :=
  review_iff check_8d2962a991d6_9 e
example : tests check_8d2962a991d6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第十五条（节选）　本办法第十二条、第十三条第二款和第三款、第十四条规定的责任单位，应当按照规定将其负责的区域或者场所的病媒生物密度控制在国家规定的标准范围内，防控设施的合格率符合国家考核标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_15 : Rule :=
  ⟨"本办法第十二条、第十三条第二款和第三款、第十四条规定的责任单位，", "本分句依上下文确定的适用主体", "", "按照规定将其负责的区域或者场所的病媒生物密度控制在国家规定的标准范围内，防控设施的合格率符合国家考核标准", .duty⟩
theorem rule_8d2962a991d6_15 (e : Evidence) :
    review check_8d2962a991d6_15 e = outcome check_8d2962a991d6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_15.context = .yes ∧ e.party check_8d2962a991d6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_15.action = .yes ∧ qualification check_8d2962a991d6_15 e = .yes :=
  review_iff check_8d2962a991d6_15 e
example : tests check_8d2962a991d6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第二十二条（节选）　市、区爱卫办应当根据病媒生物消长和密度情况，适时组织开展集中、统一的病媒生物预防控制活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_22 : Rule :=
  ⟨"市、区爱卫办", "本分句依上下文确定的适用主体", "", "根据病媒生物消长和密度情况，适时组织开展集中、统一的病媒生物预防控制活动", .duty⟩
theorem rule_8d2962a991d6_22 (e : Evidence) :
    review check_8d2962a991d6_22 e = outcome check_8d2962a991d6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_22.context = .yes ∧ e.party check_8d2962a991d6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_22.action = .yes ∧ qualification check_8d2962a991d6_22 e = .yes :=
  review_iff check_8d2962a991d6_22 e
example : tests check_8d2962a991d6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第三十二条（节选）　市爱卫办应当加强对从事病媒生物预防控制有偿服务的单位的监督管理，发现问题责令限期整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_32 : Rule :=
  ⟨"市爱卫办", "本分句依上下文确定的适用主体", "", "加强对从事病媒生物预防控制有偿服务的单位的监督管理，发现问题责令限期整改", .duty⟩
theorem rule_8d2962a991d6_32 (e : Evidence) :
    review check_8d2962a991d6_32 e = outcome check_8d2962a991d6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_32.context = .yes ∧ e.party check_8d2962a991d6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_32.action = .yes ∧ qualification check_8d2962a991d6_32 e = .yes :=
  review_iff check_8d2962a991d6_32 e
example : tests check_8d2962a991d6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第三十四条（节选）　市、区爱卫办根据工作需要，可以聘任病媒生物预防控制监督员，协助宣传病媒生物预防控制知识，指导和监督有关单位、居民户做好病媒生物预防控制工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d2962a991d6_34 : Rule :=
  ⟨"市、区爱卫办根据工作需要，", "本分句依上下文确定的适用主体", "", "聘任病媒生物预防控制监督员，协助宣传病媒生物预防控制知识，指导和监督有关单位、居民户做好病媒生物预防控制工作", .choice⟩
theorem rule_8d2962a991d6_34 (e : Evidence) :
    review check_8d2962a991d6_34 e = outcome check_8d2962a991d6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d2962a991d6_34.context = .yes ∧ e.party check_8d2962a991d6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d2962a991d6_34.action = .yes ∧ qualification check_8d2962a991d6_34 e = .yes :=
  review_iff check_8d2962a991d6_34 e
example : tests check_8d2962a991d6_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十四条（节选）　科研机构、高等院校应当积极组织、支持和鼓励科技工作者、教师结合本职工作通过举办讲座、咨询等方式开展科普工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beea3571e9a6_14 : Rule :=
  ⟨"科研机构、高等院校", "本分句依上下文确定的适用主体", "", "积极组织、支持和鼓励科技工作者、教师结合本职工作通过举办讲座、咨询等方式开展科普工作", .duty⟩
theorem rule_beea3571e9a6_14 (e : Evidence) :
    review check_beea3571e9a6_14 e = outcome check_beea3571e9a6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_beea3571e9a6_14.context = .yes ∧ e.party check_beea3571e9a6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beea3571e9a6_14.action = .yes ∧ qualification check_beea3571e9a6_14 e = .yes :=
  review_iff check_beea3571e9a6_14 e
example : tests check_beea3571e9a6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十八条（节选）　科技、教育、新闻、出版等部门和科学技术协会应当有针对性地向青少年推荐科普课外读物，组织有关专家编写适合青少年特点的科普课外读物，并向青少年优惠提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beea3571e9a6_28 : Rule :=
  ⟨"科技、教育、新闻、出版等部门和科学技术协会", "科技、教育、新闻、出版等部门和科学技术协会", "", "有针对性地向青少年推荐科普课外读物，组织有关专家编写适合青少年特点的科普课外读物，并向青少年优惠提供", .duty⟩
theorem rule_beea3571e9a6_28 (e : Evidence) :
    review check_beea3571e9a6_28 e = outcome check_beea3571e9a6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_beea3571e9a6_28.context = .yes ∧ e.party check_beea3571e9a6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beea3571e9a6_28.action = .yes ∧ qualification check_beea3571e9a6_28 e = .yes :=
  review_iff check_beea3571e9a6_28 e
example : tests check_beea3571e9a6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十五条（节选）　市、区人民政府应当重点培育新兴产业和未来产业，发展壮大优势产业，围绕高新技术产业、热带特色高效农业、海洋产业、现代服务业等支柱产业，聚焦数字经济、生物医药、海洋油气、机电制造、高端食品饮料、新能源汽车、电子信息、航空航天、生物降解新材料等重点产业推进科技创新，推动产业高端化、绿色化、智能化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_199af14e04bf_15 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "重点培育新兴产业和未来产业，发展壮大优势产业，围绕高新技术产业、热带特色高效农业、海洋产业、现代服务业等支柱产业，聚焦数字经济、生物医药、海洋油气、机电制造、高端食品饮料、新能源汽车、电子信息、航空航天、生物降解新材料等重点产业推进科技创新，推动产业高端化、绿色化、智能化", .duty⟩
theorem rule_199af14e04bf_15 (e : Evidence) :
    review check_199af14e04bf_15 e = outcome check_199af14e04bf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_199af14e04bf_15.context = .yes ∧ e.party check_199af14e04bf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_199af14e04bf_15.action = .yes ∧ qualification check_199af14e04bf_15 e = .yes :=
  review_iff check_199af14e04bf_15 e
example : tests check_199af14e04bf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十三条（节选）　在美舍河保护管理范围内，农业行政主管部门应当推广测土配方施肥技术，加强农药、化肥使用的监督管理，推进农业废弃物的回收利用，降低农药、化肥、农膜等对环境的污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31ffc7ce71c_13 : Rule :=
  ⟨"在美舍河保护管理范围内", "农业行政主管部门", "", "推广测土配方施肥技术，加强农药、化肥使用的监督管理，推进农业废弃物的回收利用，降低农药、化肥、农膜等对环境的污染", .duty⟩
theorem rule_c31ffc7ce71c_13 (e : Evidence) :
    review check_c31ffc7ce71c_13 e = outcome check_c31ffc7ce71c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31ffc7ce71c_13.context = .yes ∧ e.party check_c31ffc7ce71c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31ffc7ce71c_13.action = .yes ∧ qualification check_c31ffc7ce71c_13 e = .yes :=
  review_iff check_c31ffc7ce71c_13 e
example : tests check_c31ffc7ce71c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十一条（节选）　乡村违法建筑当事人逾期不拆除的，由主城区以外的镇人民政府组织拆除，违法建筑所在地的村民委员会应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ed4966f512e_21 : Rule :=
  ⟨"乡村违法建筑当事人逾期不拆除的，由主城区以外的镇人民政府组织拆除", "违法建筑所在地的村民委员会", "", "予以配合", .duty⟩
theorem rule_8ed4966f512e_21 (e : Evidence) :
    review check_8ed4966f512e_21 e = outcome check_8ed4966f512e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ed4966f512e_21.context = .yes ∧ e.party check_8ed4966f512e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ed4966f512e_21.action = .yes ∧ qualification check_8ed4966f512e_21 e = .yes :=
  review_iff check_8ed4966f512e_21 e
example : tests check_8ed4966f512e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
