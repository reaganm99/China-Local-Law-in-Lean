import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第十四条（节选）　文化广电和旅游、公安、市场监管、卫生健康、城市管理等部门应当按照各自职责对学校周边有关经营场所和流动商贩进行监督管理，依法查处出售非法出版物、假冒伪劣产品、不符合安全标准的食品和无证经营、占道经营等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3cca04da104_14 : Rule :=
  ⟨"文化广电和旅游、公安、市场监管、卫生健康、城市管理等部门", "文化广电和旅游、公安、市场监管、卫生健康、城市管理等部门", "", "按照各自职责对学校周边有关经营场所和流动商贩进行监督管理，依法查处出售非法出版物、假冒伪劣产品、不符合安全标准的食品和无证经营、占道经营等违法行为", .duty⟩
theorem rule_f3cca04da104_14 (e : Evidence) :
    review check_f3cca04da104_14 e = outcome check_f3cca04da104_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3cca04da104_14.context = .yes ∧ e.party check_f3cca04da104_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3cca04da104_14.action = .yes ∧ qualification check_f3cca04da104_14 e = .yes :=
  review_iff check_f3cca04da104_14 e
example : tests check_f3cca04da104_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第二十八条（节选）　学校在实验教学、实践教学、体育教学和科学实验前，应当对仪器电路、化学试剂、药品、体育设施、活动场所等进行检查，确保安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3cca04da104_28 : Rule :=
  ⟨"学校在实验教学、实践教学、体育教学和科学实验前，", "本分句依上下文确定的适用主体", "", "对仪器电路、化学试剂、药品、体育设施、活动场所等进行检查，确保安全", .duty⟩
theorem rule_f3cca04da104_28 (e : Evidence) :
    review check_f3cca04da104_28 e = outcome check_f3cca04da104_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3cca04da104_28.context = .yes ∧ e.party check_f3cca04da104_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3cca04da104_28.action = .yes ∧ qualification check_f3cca04da104_28 e = .yes :=
  review_iff check_f3cca04da104_28 e
example : tests check_f3cca04da104_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十九条（节选）　市、县（市、区）文化和旅游主管部门应当依法对旅游经营活动和旅游服务质量进行监管，会同民族宗教、公安、交通运输、自然资源和规划、市场监管、应急、卫生健康、消防等有关部门建立旅游联合执法机制，依法查处组织游客逃票、以不合理的低价组织旅游活动等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c77b42616b3_59 : Rule :=
  ⟨"市、县（市、区）文化和旅游主管部门", "市、县（市、区）文化和旅游主管部门", "依法", "对旅游经营活动和旅游服务质量进行监管，会同民族宗教、公安、交通运输、自然资源和规划、市场监管、应急、卫生健康、消防等有关部门建立旅游联合执法机制，依法查处组织游客逃票、以不合理的低价组织旅游活动等违法行为", .duty⟩
theorem rule_0c77b42616b3_59 (e : Evidence) :
    review check_0c77b42616b3_59 e = outcome check_0c77b42616b3_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c77b42616b3_59.context = .yes ∧ e.party check_0c77b42616b3_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c77b42616b3_59.action = .yes ∧ qualification check_0c77b42616b3_59 e = .yes :=
  review_iff check_0c77b42616b3_59 e
example : tests check_0c77b42616b3_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十九条（节选）　设有自行车道的公园，应当允许未安装动力装置的自行车进入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5c8356ed507_29 : Rule :=
  ⟨"设有自行车道的公园，", "本分句依上下文确定的适用主体", "", "允许未安装动力装置的自行车进入", .duty⟩
theorem rule_d5c8356ed507_29 (e : Evidence) :
    review check_d5c8356ed507_29 e = outcome check_d5c8356ed507_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c8356ed507_29.context = .yes ∧ e.party check_d5c8356ed507_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c8356ed507_29.action = .yes ∧ qualification check_d5c8356ed507_29 e = .yes :=
  review_iff check_d5c8356ed507_29 e
example : tests check_d5c8356ed507_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十七条（节选）　国土空间规划的组织编制机关，应当组织有关部门和专家对国土空间规划的实施情况进行动态监测和定期评估，对可能存在违反国土空间用途管制风险的情况及时预警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad3f4c51018f_17 : Rule :=
  ⟨"国土空间规划的组织编制机关，", "本分句依上下文确定的适用主体", "", "组织有关部门和专家对国土空间规划的实施情况进行动态监测和定期评估，对可能存在违反国土空间用途管制风险的情况及时预警", .duty⟩
theorem rule_ad3f4c51018f_17 (e : Evidence) :
    review check_ad3f4c51018f_17 e = outcome check_ad3f4c51018f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3f4c51018f_17.context = .yes ∧ e.party check_ad3f4c51018f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3f4c51018f_17.action = .yes ∧ qualification check_ad3f4c51018f_17 e = .yes :=
  review_iff check_ad3f4c51018f_17 e
example : tests check_ad3f4c51018f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十二条（节选）　利用地下空间进行建设的项目，应当符合地下空间相关专项规划和详细规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad3f4c51018f_32 : Rule :=
  ⟨"利用地下空间进行建设的项目，", "本分句依上下文确定的适用主体", "", "符合地下空间相关专项规划和详细规划", .duty⟩
theorem rule_ad3f4c51018f_32 (e : Evidence) :
    review check_ad3f4c51018f_32 e = outcome check_ad3f4c51018f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3f4c51018f_32.context = .yes ∧ e.party check_ad3f4c51018f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3f4c51018f_32.action = .yes ∧ qualification check_ad3f4c51018f_32 e = .yes :=
  review_iff check_ad3f4c51018f_32 e
example : tests check_ad3f4c51018f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第三十条（节选）　市、县（市）城市绿化行政主管部门应当建立城市古树名木档案，设置标志和科普牌，落实养护责任单位、责任人，加强监督和技术指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49d37d16ddd2_30 : Rule :=
  ⟨"市、县（市）城市绿化行政主管部门", "市、县（市）城市绿化行政主管部门", "", "建立城市古树名木档案，设置标志和科普牌，落实养护责任单位、责任人，加强监督和技术指导", .duty⟩
theorem rule_49d37d16ddd2_30 (e : Evidence) :
    review check_49d37d16ddd2_30 e = outcome check_49d37d16ddd2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_49d37d16ddd2_30.context = .yes ∧ e.party check_49d37d16ddd2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49d37d16ddd2_30.action = .yes ∧ qualification check_49d37d16ddd2_30 e = .yes :=
  review_iff check_49d37d16ddd2_30 e
example : tests check_49d37d16ddd2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十五条（节选）　任何单位和个人未经批准，不得引进、释放或者丢弃外来物种。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbc64dfbe1ad_25 : Rule :=
  ⟨"任何单位和个人未经批准，", "本分句依上下文确定的适用主体", "", "引进、释放或者丢弃外来物种", .ban⟩
theorem rule_dbc64dfbe1ad_25 (e : Evidence) :
    review check_dbc64dfbe1ad_25 e = outcome check_dbc64dfbe1ad_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbc64dfbe1ad_25.context = .yes ∧ e.party check_dbc64dfbe1ad_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbc64dfbe1ad_25.action = .yes ∧ qualification check_dbc64dfbe1ad_25 e = .yes :=
  review_iff check_dbc64dfbe1ad_25 e
example : tests check_dbc64dfbe1ad_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
