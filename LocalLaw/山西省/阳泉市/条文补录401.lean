import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十二条（节选）　维修项目在三万元以上的，申请人应当委托具备相应资质的机构对工程造价进行审核。
条件义务
-/
def check_28d1f0f418bf_32 : Clause := .duty "维修项目在三万元以上的" "申请人" "委托具备相应资质的机构对工程造价进行审核"
theorem rule_28d1f0f418bf_32 (f : Key → Fact) :
    evaluate check_28d1f0f418bf_32 f = .opposed ↔ Opposed check_28d1f0f418bf_32 f :=
  opposed_iff _ _
example : probes check_28d1f0f418bf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十三条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门应当建立投诉受理渠道，并按照相关规定对违反本办法的行为进行处理。
并列义务
-/
def check_28d1f0f418bf_33 : Clause := .both "市、县（区）人民政府住房和城乡建设行政主管部门" "建立投诉受理渠道" "按照相关规定对违反本办法的行为进行处理"
theorem rule_28d1f0f418bf_33 (f : Key → Fact) :
    evaluate check_28d1f0f418bf_33 f = .opposed ↔ Opposed check_28d1f0f418bf_33 f :=
  opposed_iff _ _
example : probes check_28d1f0f418bf_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十三条（节选）　未经鉴定或者鉴定不合格的，不得投入使用。
条件禁止
-/
def check_853157b2be41_13 : Clause := .ban "未经鉴定或者鉴定不合格的" "" "投入使用"
theorem rule_853157b2be41_13 (f : Key → Fact) :
    evaluate check_853157b2be41_13 f = .opposed ↔ Opposed check_853157b2be41_13 f :=
  opposed_iff _ _
example : probes check_853157b2be41_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十二条（节选）　规章实施满两年需要继续实施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_88a1a68cbcbc_12 : Clause := .duty "规章实施满两年需要继续实施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_88a1a68cbcbc_12 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_12 f = .opposed ↔ Opposed check_88a1a68cbcbc_12 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十五条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_88a1a68cbcbc_25 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_88a1a68cbcbc_25 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_25 f = .opposed ↔ Opposed check_88a1a68cbcbc_25 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十九条（节选）　对有关专门委员会、常务委员会有关工作机构重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_88a1a68cbcbc_39 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构重要意见没有采纳的" "" "予以反馈"
theorem rule_88a1a68cbcbc_39 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_39 f = .opposed ↔ Opposed check_88a1a68cbcbc_39 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十二条（节选）　市人民代表大会常务委员会认为市人民政府具体应用问题的解释不适当的，应当责成市人民政府纠正或者依法予以撤销。
条件义务
-/
def check_88a1a68cbcbc_62 : Clause := .duty "市人民代表大会常务委员会认为市人民政府具体应用问题的解释不适当的" "" "责成市人民政府纠正或者依法予以撤销"
theorem rule_88a1a68cbcbc_62 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_62 f = .opposed ↔ Opposed check_88a1a68cbcbc_62 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第七十三条（节选）　法规部分条文被修改或者废止的，应当公布新的法规文本。
条件义务
-/
def check_88a1a68cbcbc_73 : Clause := .duty "法规部分条文被修改或者废止的" "" "公布新的法规文本"
theorem rule_88a1a68cbcbc_73 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_73 f = .opposed ↔ Opposed check_88a1a68cbcbc_73 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十四条（节选）　新建、改建、扩建的建筑物对供水水压需求超过城市公共供水管网水压标准的，建设单位或者产权人应当配套建设二次供水设施。
条件义务
-/
def check_f00cbfab531b_24 : Clause := .duty "新建、改建、扩建的建筑物对供水水压需求超过城市公共供水管网水压标准的" "建设单位或者产权人" "配套建设二次供水设施"
theorem rule_f00cbfab531b_24 (f : Key → Fact) :
    evaluate check_f00cbfab531b_24 f = .opposed ↔ Opposed check_f00cbfab531b_24 f :=
  opposed_iff _ _
example : probes check_f00cbfab531b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十二条（节选）　因城市建设确实需要修改的，应当依照规定程序进行。
条件义务
-/
def check_6b9dbf899700_22 : Clause := .duty "因城市建设确实需要修改的" "" "依照规定程序进行"
theorem rule_6b9dbf899700_22 (f : Key → Fact) :
    evaluate check_6b9dbf899700_22 f = .opposed ↔ Opposed check_6b9dbf899700_22 f :=
  opposed_iff _ _
example : probes check_6b9dbf899700_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第三十五条（节选）　影响安全的，应当设置围栏等安全设施。
条件义务
-/
def check_6b9dbf899700_35 : Clause := .duty "影响安全的" "" "设置围栏等安全设施"
theorem rule_6b9dbf899700_35 (f : Key → Fact) :
    evaluate check_6b9dbf899700_35 f = .opposed ↔ Opposed check_6b9dbf899700_35 f :=
  opposed_iff _ _
example : probes check_6b9dbf899700_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十条（节选）　市人民政府生态环境主管部门及有关部门应当向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单，并录入企业信用信息公示系统。
并列义务
-/
def check_e7df511470a1_10 : Clause := .both "市人民政府生态环境主管部门及有关部门" "向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单" "录入企业信用信息公示系统"
theorem rule_e7df511470a1_10 (f : Key → Fact) :
    evaluate check_e7df511470a1_10 f = .opposed ↔ Opposed check_e7df511470a1_10 f :=
  opposed_iff _ _
example : probes check_e7df511470a1_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第九条（节选）　对没有国家标准或者行业标准的，市人民政府有关部门应当按照法定程序制定本行政区域的地方标准。
条件义务
-/
def check_ae9c86965c4f_9 : Clause := .duty "对没有国家标准或者行业标准的" "市人民政府有关部门" "按照法定程序制定本行政区域的地方标准"
theorem rule_ae9c86965c4f_9 (f : Key → Fact) :
    evaluate check_ae9c86965c4f_9 f = .opposed ↔ Opposed check_ae9c86965c4f_9 f :=
  opposed_iff _ _
example : probes check_ae9c86965c4f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三十一条（节选）　道路测试主体存在违规操作的，市人民政府相关主管部门应当取消其测试资格并定期公布违规操作测试主体名单。
条件义务
-/
def check_682d85304e29_31 : Clause := .duty "道路测试主体存在违规操作的" "市人民政府相关主管部门" "取消其测试资格并定期公布违规操作测试主体名单"
theorem rule_682d85304e29_31 (f : Key → Fact) :
    evaluate check_682d85304e29_31 f = .opposed ↔ Opposed check_682d85304e29_31 f :=
  opposed_iff _ _
example : probes check_682d85304e29_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第七条（节选）　接到举报的有关部门应当依法及时处理，并将处理结果反馈投诉举报人。
并列义务
-/
def check_206f65518703_7 : Clause := .both "接到举报的有关部门" "依法及时处理" "将处理结果反馈投诉举报人"
theorem rule_206f65518703_7 (f : Key → Fact) :
    evaluate check_206f65518703_7 f = .opposed ↔ Opposed check_206f65518703_7 f :=
  opposed_iff _ _
example : probes check_206f65518703_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第九条（节选）　正常状态下非道路移动机械排放黑烟等明显可视污染物的，其所有人或者使用人应当及时维修。
条件义务
-/
def check_206f65518703_9 : Clause := .duty "正常状态下非道路移动机械排放黑烟等明显可视污染物的" "其所有人或者使用人" "及时维修"
theorem rule_206f65518703_9 (f : Key → Fact) :
    evaluate check_206f65518703_9 f = .opposed ↔ Opposed check_206f65518703_9 f :=
  opposed_iff _ _
example : probes check_206f65518703_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十六条（节选）　市、县（区）人民政府应当将爱国卫生工作纳入目标管理责任体系，并负责对本行政区域内的爱国卫生工作进行监督考核。
并列义务
-/
def check_3ae52e018cc5_26 : Clause := .both "市、县（区）人民政府" "将爱国卫生工作纳入目标管理责任体系" "负责对本行政区域内的爱国卫生工作进行监督考核"
theorem rule_3ae52e018cc5_26 (f : Key → Fact) :
    evaluate check_3ae52e018cc5_26 f = .opposed ↔ Opposed check_3ae52e018cc5_26 f :=
  opposed_iff _ _
example : probes check_3ae52e018cc5_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第二十六条（节选）　物业管理委员会成员发生缺额的，街道办事处、乡（镇）人民政府应当及时进行补充。
条件义务
-/
def check_464a96bedbd1_26 : Clause := .duty "物业管理委员会成员发生缺额的" "街道办事处、乡（镇）人民政府" "及时进行补充"
theorem rule_464a96bedbd1_26 (f : Key → Fact) :
    evaluate check_464a96bedbd1_26 f = .opposed ↔ Opposed check_464a96bedbd1_26 f :=
  opposed_iff _ _
example : probes check_464a96bedbd1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十条（节选）　因客观条件无法设置集中充电场所的，应当划出一定的安全区域集中管理。
条件义务
-/
def check_6d4f4192b9b5_30 : Clause := .duty "因客观条件无法设置集中充电场所的" "" "划出一定的安全区域集中管理"
theorem rule_6d4f4192b9b5_30 (f : Key → Fact) :
    evaluate check_6d4f4192b9b5_30 f = .opposed ↔ Opposed check_6d4f4192b9b5_30 f :=
  opposed_iff _ _
example : probes check_6d4f4192b9b5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十四条（节选）　互联网租赁电动自行车挤占人行道、车行道、绿化道等道路、区域停放的，运营企业应当及时清理。
条件义务
-/
def check_6d4f4192b9b5_34 : Clause := .duty "互联网租赁电动自行车挤占人行道、车行道、绿化道等道路、区域停放的" "运营企业" "及时清理"
theorem rule_6d4f4192b9b5_34 (f : Key → Fact) :
    evaluate check_6d4f4192b9b5_34 f = .opposed ↔ Opposed check_6d4f4192b9b5_34 f :=
  opposed_iff _ _
example : probes check_6d4f4192b9b5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十六条（节选）　道路两侧及隔离带上设置的道路交通信号灯、交通标志灯、管线、照明设施或者种植的植物出现损坏、照明不足等影响道路交通安全情形的，交通运输、住建、电力、绿化、通讯等部门及道路养护管理单位应当及时进行修复或者排除。
条件义务
-/
def check_aaa2613985c0_16 : Clause := .duty "道路两侧及隔离带上设置的道路交通信号灯、交通标志灯、管线、照明设施或者种植的植物出现损坏、照明不足等影响道路交通安全情形的" "交通运输、住建、电力、绿化、通讯等部门及道路养护管理单位" "及时进行修复或者排除"
theorem rule_aaa2613985c0_16 (f : Key → Fact) :
    evaluate check_aaa2613985c0_16 f = .opposed ↔ Opposed check_aaa2613985c0_16 f :=
  opposed_iff _ _
example : probes check_aaa2613985c0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十八条（节选）　公安机关交通管理部门应当建立公开办事制度、执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公众的监督。
并列义务
-/
def check_aaa2613985c0_38 : Clause := .both "公安机关交通管理部门" "建立公开办事制度、执法责任制度、执法质量考核评议制度和执法过错追究制度" "接受社会和公众的监督"
theorem rule_aaa2613985c0_38 (f : Key → Fact) :
    evaluate check_aaa2613985c0_38 f = .opposed ↔ Opposed check_aaa2613985c0_38 f :=
  opposed_iff _ _
example : probes check_aaa2613985c0_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第九条（节选）　新建、改建、扩建建筑的地下管线影响热网管道安全的，应当由供热行政主管部门组织相关单位协商解决。
条件义务
-/
def check_574e8e95fe28_9 : Clause := .duty "新建、改建、扩建建筑的地下管线影响热网管道安全的" "" "由供热行政主管部门组织相关单位协商解决"
theorem rule_574e8e95fe28_9 (f : Key → Fact) :
    evaluate check_574e8e95fe28_9 f = .opposed ↔ Opposed check_574e8e95fe28_9 f :=
  opposed_iff _ _
example : probes check_574e8e95fe28_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十五条（节选）　热用户室内装饰影响供热设施抢修的，产权人应当配合供热企业予以拆除。
条件义务
-/
def check_574e8e95fe28_15 : Clause := .duty "热用户室内装饰影响供热设施抢修的" "产权人" "配合供热企业予以拆除"
theorem rule_574e8e95fe28_15 (f : Key → Fact) :
    evaluate check_574e8e95fe28_15 f = .opposed ↔ Opposed check_574e8e95fe28_15 f :=
  opposed_iff _ _
example : probes check_574e8e95fe28_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十六条（节选）　工程建设影响供热设施安全的，建设单位应当采取相应保护措施。
条件义务
-/
def check_574e8e95fe28_16 : Clause := .duty "工程建设影响供热设施安全的" "建设单位" "采取相应保护措施"
theorem rule_574e8e95fe28_16 (f : Key → Fact) :
    evaluate check_574e8e95fe28_16 f = .opposed ↔ Opposed check_574e8e95fe28_16 f :=
  opposed_iff _ _
example : probes check_574e8e95fe28_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第十四条（节选）　经查证属实的，应当对举报人给予奖励。
条件义务
-/
def check_1ee0c16b754a_14 : Clause := .duty "经查证属实的" "" "对举报人给予奖励"
theorem rule_1ee0c16b754a_14 (f : Key → Fact) :
    evaluate check_1ee0c16b754a_14 f = .opposed ↔ Opposed check_1ee0c16b754a_14 f :=
  opposed_iff _ _
example : probes check_1ee0c16b754a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
