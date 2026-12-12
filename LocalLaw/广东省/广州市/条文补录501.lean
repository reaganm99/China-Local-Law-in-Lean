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

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十九条（节选）　建设项目办理首次登记时，建设单位应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权一并申请登记为业主共有。
阶段义务
-/
def check_7def60b050f4_19 : Clause := .duty "建设项目办理首次登记时" "建设单位" "将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权一并申请登记为业主共有"
theorem rule_7def60b050f4_19 (f : Key → Fact) :
    evaluate check_7def60b050f4_19 f = .opposed ↔ Opposed check_7def60b050f4_19 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第十二条（节选）　市专利行政主管部门发布临时禁令前，应当组织双方进行听证。
阶段义务
-/
def check_710ef395e3dc_12 : Clause := .duty "市专利行政主管部门发布临时禁令前" "" "组织双方进行听证"
theorem rule_710ef395e3dc_12 (f : Key → Fact) :
    evaluate check_710ef395e3dc_12 f = .opposed ↔ Opposed check_710ef395e3dc_12 f :=
  opposed_iff _ _
example : probes check_710ef395e3dc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第三十条（节选）　中小学校主管部门和学校在与有关部门、机构、社会组织及其他个人合作开展中小学生心理健康专业服务过程中，应当与相关机构和人员签订保密协议。
阶段义务
-/
def check_bdab1d75184a_30 : Clause := .duty "中小学校主管部门和学校在与有关部门、机构、社会组织及其他个人合作开展中小学生心理健康专业服务过程中" "" "与相关机构和人员签订保密协议"
theorem rule_bdab1d75184a_30 (f : Key → Fact) :
    evaluate check_bdab1d75184a_30 f = .opposed ↔ Opposed check_bdab1d75184a_30 f :=
  opposed_iff _ _
example : probes check_bdab1d75184a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十九条（节选）　市人民政府及其有关部门、知识城管委会在编制有关知识城的重大科技项目规划、计划、实施方案和制定有关政策文件过程中，应当听取知识城的企业、产业技术联盟的意见。
阶段义务
-/
def check_49c462488d24_49 : Clause := .duty "市人民政府及其有关部门、知识城管委会在编制有关知识城的重大科技项目规划、计划、实施方案和制定有关政策文件过程中" "" "听取知识城的企业、产业技术联盟的意见"
theorem rule_49c462488d24_49 (f : Key → Fact) :
    evaluate check_49c462488d24_49 f = .opposed ↔ Opposed check_49c462488d24_49 f :=
  opposed_iff _ _
example : probes check_49c462488d24_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十九条（节选）　市、区人民政府及其有关部门起草或者制定涉及市场主体经济活动的地方性法规、规章、规范性文件和其他政策措施时，应当按照规定进行公平竞争审查。
阶段义务
-/
def check_0b518ae15e59_79 : Clause := .duty "市、区人民政府及其有关部门起草或者制定涉及市场主体经济活动的地方性法规、规章、规范性文件和其他政策措施时" "" "按照规定进行公平竞争审查"
theorem rule_0b518ae15e59_79 (f : Key → Fact) :
    evaluate check_0b518ae15e59_79 f = .opposed ↔ Opposed check_0b518ae15e59_79 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十八条（节选）　采取供水管制措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_4e2181b9fd90_58 : Clause := .duty "采取供水管制措施时" "" "优先保障居民生活用水"
theorem rule_4e2181b9fd90_58 (f : Key → Fact) :
    evaluate check_4e2181b9fd90_58 f = .opposed ↔ Opposed check_4e2181b9fd90_58 f :=
  opposed_iff _ _
example : probes check_4e2181b9fd90_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十九条（节选）　全部使用或者部分使用财政资金建设的信息工程完成后，应当及时进行验收。
阶段义务
-/
def check_ee33a9bef93f_19 : Clause := .duty "全部使用或者部分使用财政资金建设的信息工程完成后" "" "及时进行验收"
theorem rule_ee33a9bef93f_19 (f : Key → Fact) :
    evaluate check_ee33a9bef93f_19 f = .opposed ↔ Opposed check_ee33a9bef93f_19 f :=
  opposed_iff _ _
example : probes check_ee33a9bef93f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第七条（节选）　全民健身周期间，市、区人民政府及其体育主管部门应当集中组织开展全民健身宣传和全民健身活动。
阶段义务
-/
def check_f8e710213dd4_7 : Clause := .duty "全民健身周期间" "市、区人民政府及其体育主管部门" "集中组织开展全民健身宣传和全民健身活动"
theorem rule_f8e710213dd4_7 (f : Key → Fact) :
    evaluate check_f8e710213dd4_7 f = .opposed ↔ Opposed check_f8e710213dd4_7 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十七条（节选）　公共体育设施投入使用前，应当确定管理和维护责任人。
阶段义务
-/
def check_f8e710213dd4_27 : Clause := .duty "公共体育设施投入使用前" "" "确定管理和维护责任人"
theorem rule_f8e710213dd4_27 (f : Key → Fact) :
    evaluate check_f8e710213dd4_27 f = .opposed ↔ Opposed check_f8e710213dd4_27 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第三十条（节选）　公共汽车电车线路经营者在线路投入运营前，应当根据线路经营协议编制线路行车作业计划。
阶段义务
-/
def check_ac70a1a9a5c4_30 : Clause := .duty "公共汽车电车线路经营者在线路投入运营前" "" "根据线路经营协议编制线路行车作业计划"
theorem rule_ac70a1a9a5c4_30 (f : Key → Fact) :
    evaluate check_ac70a1a9a5c4_30 f = .opposed ↔ Opposed check_ac70a1a9a5c4_30 f :=
  opposed_iff _ _
example : probes check_ac70a1a9a5c4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十九条（节选）　施工结束后，应当及时恢复原貌。
阶段义务
-/
def check_7f49e8eb3eca_19 : Clause := .duty "施工结束后" "" "及时恢复原貌"
theorem rule_7f49e8eb3eca_19 (f : Key → Fact) :
    evaluate check_7f49e8eb3eca_19 f = .opposed ↔ Opposed check_7f49e8eb3eca_19 f :=
  opposed_iff _ _
example : probes check_7f49e8eb3eca_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十六条（节选）　建设期间，应当就近安排面积相当的符合养老条件的过渡用房。
阶段义务
-/
def check_9082bdd79955_16 : Clause := .duty "建设期间" "" "就近安排面积相当的符合养老条件的过渡用房"
theorem rule_9082bdd79955_16 (f : Key → Fact) :
    evaluate check_9082bdd79955_16 f = .opposed ↔ Opposed check_9082bdd79955_16 f :=
  opposed_iff _ _
example : probes check_9082bdd79955_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第十三条（节选）　编制南沙新区的城乡规划、确定重点工程项目、引进大型项目等重大事项以及对南沙新区发展或者生态环境有重大影响的其他事项在决策前，南沙新区管理机构应当组织决策咨询委员会中相关领域的专家进行论证。
阶段义务
-/
def check_2779f59e98d6_13 : Clause := .duty "编制南沙新区的城乡规划、确定重点工程项目、引进大型项目等重大事项以及对南沙新区发展或者生态环境有重大影响的其他事项在决策前" "南沙新区管理机构" "组织决策咨询委员会中相关领域的专家进行论证"
theorem rule_2779f59e98d6_13 (f : Key → Fact) :
    evaluate check_2779f59e98d6_13 f = .opposed ↔ Opposed check_2779f59e98d6_13 f :=
  opposed_iff _ _
example : probes check_2779f59e98d6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十五条（节选）　博物馆使用受赠藏品时，应当根据捐赠人的意愿标明其来源。
阶段义务
-/
def check_a7d4bffbd845_15 : Clause := .duty "博物馆使用受赠藏品时" "" "根据捐赠人的意愿标明其来源"
theorem rule_a7d4bffbd845_15 (f : Key → Fact) :
    evaluate check_a7d4bffbd845_15 f = .opposed ↔ Opposed check_a7d4bffbd845_15 f :=
  opposed_iff _ _
example : probes check_a7d4bffbd845_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十九条（节选）　历史建筑修缮期间，施工单位应当在现场展示历史建筑的保护价值、修缮效果图等资料。
阶段义务
-/
def check_f9130055c8cc_39 : Clause := .duty "历史建筑修缮期间" "施工单位" "在现场展示历史建筑的保护价值、修缮效果图等资料"
theorem rule_f9130055c8cc_39 (f : Key → Fact) :
    evaluate check_f9130055c8cc_39 f = .opposed ↔ Opposed check_f9130055c8cc_39 f :=
  opposed_iff _ _
example : probes check_f9130055c8cc_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十三条（节选）　专项规划经依法批准后，组织编制机关应当按照要求将规划成果提交至国土空间基础信息平台。
阶段义务
-/
def check_394abda6a156_23 : Clause := .duty "专项规划经依法批准后" "组织编制机关" "按照要求将规划成果提交至国土空间基础信息平台"
theorem rule_394abda6a156_23 (f : Key → Fact) :
    evaluate check_394abda6a156_23 f = .opposed ↔ Opposed check_394abda6a156_23 f :=
  opposed_iff _ _
example : probes check_394abda6a156_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第五条（节选）　相关行政管理部门在编制本行业专项规划时，应当与地名规划确定的名称相衔接。
阶段义务
-/
def check_0bddd17f4d7f_5 : Clause := .duty "相关行政管理部门在编制本行业专项规划时" "" "与地名规划确定的名称相衔接"
theorem rule_0bddd17f4d7f_5 (f : Key → Fact) :
    evaluate check_0bddd17f4d7f_5 f = .opposed ↔ Opposed check_0bddd17f4d7f_5 f :=
  opposed_iff _ _
example : probes check_0bddd17f4d7f_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十二条（节选）　交通、旅游等公共服务标志使用标准地名的外文标注时，应当采用规范化的外文翻译。
阶段义务
-/
def check_0bddd17f4d7f_12 : Clause := .duty "交通、旅游等公共服务标志使用标准地名的外文标注时" "" "采用规范化的外文翻译"
theorem rule_0bddd17f4d7f_12 (f : Key → Fact) :
    evaluate check_0bddd17f4d7f_12 f = .opposed ↔ Opposed check_0bddd17f4d7f_12 f :=
  opposed_iff _ _
example : probes check_0bddd17f4d7f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十九条（节选）　各委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c864b564e634_39 : Clause := .duty "各委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c864b564e634_39 (f : Key → Fact) :
    evaluate check_c864b564e634_39 f = .opposed ↔ Opposed check_c864b564e634_39 f :=
  opposed_iff _ _
example : probes check_c864b564e634_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第五条（节选）　市规划和自然资源部门在审批与城市轨道交通出入口、通风亭等设施连接的其他建设工程时，应当提出预留与城市轨道交通相连接空间的规划设计要求。
阶段义务
-/
def check_bd6d64d17615_5 : Clause := .duty "市规划和自然资源部门在审批与城市轨道交通出入口、通风亭等设施连接的其他建设工程时" "" "提出预留与城市轨道交通相连接空间的规划设计要求"
theorem rule_bd6d64d17615_5 (f : Key → Fact) :
    evaluate check_bd6d64d17615_5 f = .opposed ↔ Opposed check_bd6d64d17615_5 f :=
  opposed_iff _ _
example : probes check_bd6d64d17615_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十二条（节选）　110报警台接到生产安全事故报告时，应当立即转告负有安全生产监督管理职责的部门。
阶段义务
-/
def check_bf01e52da037_42 : Clause := .duty "110报警台接到生产安全事故报告时" "" "立即转告负有安全生产监督管理职责的部门"
theorem rule_bf01e52da037_42 (f : Key → Fact) :
    evaluate check_bf01e52da037_42 f = .opposed ↔ Opposed check_bf01e52da037_42 f :=
  opposed_iff _ _
example : probes check_bf01e52da037_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第十条（节选）　市交通行政主管部门拟定全市巡游出租汽车运力指标投放计划时，应当通过听证会、座谈会、问卷调查或者网络征求意见等方式听取公众意见。
阶段义务
-/
def check_78c65d315673_10 : Clause := .duty "市交通行政主管部门拟定全市巡游出租汽车运力指标投放计划时" "" "通过听证会、座谈会、问卷调查或者网络征求意见等方式听取公众意见"
theorem rule_78c65d315673_10 (f : Key → Fact) :
    evaluate check_78c65d315673_10 f = .opposed ↔ Opposed check_78c65d315673_10 f :=
  opposed_iff _ _
example : probes check_78c65d315673_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十六条（节选）　有关部门在接到举报后，应当及时处理。
阶段义务
-/
def check_96bfb17d468d_16 : Clause := .duty "有关部门在接到举报后" "" "及时处理"
theorem rule_96bfb17d468d_16 (f : Key → Fact) :
    evaluate check_96bfb17d468d_16 f = .opposed ↔ Opposed check_96bfb17d468d_16 f :=
  opposed_iff _ _
example : probes check_96bfb17d468d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十七条（节选）　粪池堵塞、粪便外溢时，管理单位应当及时疏通、清除。
阶段义务
-/
def check_96bfb17d468d_47 : Clause := .duty "粪池堵塞、粪便外溢时" "管理单位" "及时疏通、清除"
theorem rule_96bfb17d468d_47 (f : Key → Fact) :
    evaluate check_96bfb17d468d_47 f = .opposed ↔ Opposed check_96bfb17d468d_47 f :=
  opposed_iff _ _
example : probes check_96bfb17d468d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十二条（节选）　快递从业人员和车辆在进入上述区域为用户提供快递服务时，应当遵守相关单位对作业时间、通行路线、停靠区域等管理规定。
阶段义务
-/
def check_66dcc5a3f5d9_12 : Clause := .duty "快递从业人员和车辆在进入上述区域为用户提供快递服务时" "" "遵守相关单位对作业时间、通行路线、停靠区域等管理规定"
theorem rule_66dcc5a3f5d9_12 (f : Key → Fact) :
    evaluate check_66dcc5a3f5d9_12 f = .opposed ↔ Opposed check_66dcc5a3f5d9_12 f :=
  opposed_iff _ _
example : probes check_66dcc5a3f5d9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十七条（节选）　慈善组织的公开募捐资格注销后，不得独自开展公开募捐活动。
阶段禁止
-/
def check_c057acaf272e_17 : Clause := .ban "慈善组织的公开募捐资格注销后" "" "独自开展公开募捐活动"
theorem rule_c057acaf272e_17 (f : Key → Fact) :
    evaluate check_c057acaf272e_17 f = .opposed ↔ Opposed check_c057acaf272e_17 f :=
  opposed_iff _ _
example : probes check_c057acaf272e_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十七条（节选）　房屋转让或者出租时，房屋转让人、出租人应当将房屋建筑主体和承重结构的变动情况在房屋买卖合同、租赁合同中注明或者以其他方式书面告知受让人或者承租人。
阶段义务
-/
def check_f9097eda5949_17 : Clause := .duty "房屋转让或者出租时" "房屋转让人、出租人" "将房屋建筑主体和承重结构的变动情况在房屋买卖合同、租赁合同中注明或者以其他方式书面告知受让人或者承租人"
theorem rule_f9097eda5949_17 (f : Key → Fact) :
    evaluate check_f9097eda5949_17 f = .opposed ↔ Opposed check_f9097eda5949_17 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二十四条（节选）　房屋使用安全责任人收到《房屋安全鉴定通知书》后，应当及时委托符合条件的房屋安全鉴定单位进行安全鉴定或者采取措施排除房屋安全隐患。
阶段义务
-/
def check_f9097eda5949_24 : Clause := .duty "房屋使用安全责任人收到《房屋安全鉴定通知书》后" "" "及时委托符合条件的房屋安全鉴定单位进行安全鉴定或者采取措施排除房屋安全隐患"
theorem rule_f9097eda5949_24 (f : Key → Fact) :
    evaluate check_f9097eda5949_24 f = .opposed ↔ Opposed check_f9097eda5949_24 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二十四条（节选）　规划和自然资源行政管理部门在提出建设用地规划条件时，应当将海绵城市建设和防洪排涝相关要求、排水设施设计条件等纳入规划条件。
阶段义务
-/
def check_a15888d3b283_24 : Clause := .duty "规划和自然资源行政管理部门在提出建设用地规划条件时" "" "将海绵城市建设和防洪排涝相关要求、排水设施设计条件等纳入规划条件"
theorem rule_a15888d3b283_24 (f : Key → Fact) :
    evaluate check_a15888d3b283_24 f = .opposed ↔ Opposed check_a15888d3b283_24 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五十条（节选）　水务行政主管部门及有关部门对排水活动、排水与污水处理设施运行维护等情况进行监督检查时，被监督检查的单位和个人应当予以配合。
阶段义务
-/
def check_a15888d3b283_50 : Clause := .duty "水务行政主管部门及有关部门对排水活动、排水与污水处理设施运行维护等情况进行监督检查时" "被监督检查的单位和个人" "予以配合"
theorem rule_a15888d3b283_50 (f : Key → Fact) :
    evaluate check_a15888d3b283_50 f = .opposed ↔ Opposed check_a15888d3b283_50 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十五条（节选）　相关行政管理部门的行政执法人员在执法时，应当向当事人出示行政执法证件。
阶段义务
-/
def check_6da637f67460_15 : Clause := .duty "相关行政管理部门的行政执法人员在执法时" "" "向当事人出示行政执法证件"
theorem rule_6da637f67460_15 (f : Key → Fact) :
    evaluate check_6da637f67460_15 f = .opposed ↔ Opposed check_6da637f67460_15 f :=
  opposed_iff _ _
example : probes check_6da637f67460_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第二十一条（节选）　市、区人民代表大会常务委员会开展满意度测评前，应当组织常务委员会组成人员、人大代表广泛听取公众对政务服务工作和政务服务事项实施情况的意见。
阶段义务
-/
def check_8965c6c24b5d_21 : Clause := .duty "市、区人民代表大会常务委员会开展满意度测评前" "" "组织常务委员会组成人员、人大代表广泛听取公众对政务服务工作和政务服务事项实施情况的意见"
theorem rule_8965c6c24b5d_21 (f : Key → Fact) :
    evaluate check_8965c6c24b5d_21 f = .opposed ↔ Opposed check_8965c6c24b5d_21 f :=
  opposed_iff _ _
example : probes check_8965c6c24b5d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十九条（节选）　公安行政管理部门在接到当地文物行政主管部门发出的协助保护新发现不可移动文物的通知后，应当立即前往现场予以协助。
阶段义务
-/
def check_e055e87aa3da_39 : Clause := .duty "公安行政管理部门在接到当地文物行政主管部门发出的协助保护新发现不可移动文物的通知后" "" "立即前往现场予以协助"
theorem rule_e055e87aa3da_39 (f : Key → Fact) :
    evaluate check_e055e87aa3da_39 f = .opposed ↔ Opposed check_e055e87aa3da_39 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十条（节选）　区人民政府组织编制本辖区的旅游发展规划时，应当与市旅游发展规划相衔接。
阶段义务
-/
def check_f7b9a5611aae_20 : Clause := .duty "区人民政府组织编制本辖区的旅游发展规划时" "" "与市旅游发展规划相衔接"
theorem rule_f7b9a5611aae_20 (f : Key → Fact) :
    evaluate check_f7b9a5611aae_20 f = .opposed ↔ Opposed check_f7b9a5611aae_20 f :=
  opposed_iff _ _
example : probes check_f7b9a5611aae_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十八条（节选）　残疾人联合会对残疾人权益保障情况进行检查时，应当书面记录检查的时间、地点、内容、发现的问题以及处理情况。
阶段义务
-/
def check_44d37c6babfb_48 : Clause := .duty "残疾人联合会对残疾人权益保障情况进行检查时" "" "书面记录检查的时间、地点、内容、发现的问题以及处理情况"
theorem rule_44d37c6babfb_48 (f : Key → Fact) :
    evaluate check_44d37c6babfb_48 f = .opposed ↔ Opposed check_44d37c6babfb_48 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第二十三条（节选）　港口行政管理部门在审批河道范围内码头建设项目时，应当要求建设单位提供水务行政主管部门对工程建设方案的审查同意意见。
阶段义务
-/
def check_ec3525720597_23 : Clause := .duty "港口行政管理部门在审批河道范围内码头建设项目时" "" "要求建设单位提供水务行政主管部门对工程建设方案的审查同意意见"
theorem rule_ec3525720597_23 (f : Key → Fact) :
    evaluate check_ec3525720597_23 f = .opposed ↔ Opposed check_ec3525720597_23 f :=
  opposed_iff _ _
example : probes check_ec3525720597_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十六条（节选）　建设单位在申请建设工程规划许可证时，应当向城乡规划行政管理部门提供排水行政主管部门的审查同意意见。
阶段义务
-/
def check_ec3525720597_36 : Clause := .duty "建设单位在申请建设工程规划许可证时" "" "向城乡规划行政管理部门提供排水行政主管部门的审查同意意见"
theorem rule_ec3525720597_36 (f : Key → Fact) :
    evaluate check_ec3525720597_36 f = .opposed ↔ Opposed check_ec3525720597_36 f :=
  opposed_iff _ _
example : probes check_ec3525720597_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第十九条（节选）　各类船舶进入广州水域时，产权人和经营管理人不得开放、使用直排式厕所。
阶段禁止
-/
def check_d3b001ac09d2_19 : Clause := .ban "各类船舶进入广州水域时" "产权人和经营管理人" "开放、使用直排式厕所"
theorem rule_d3b001ac09d2_19 (f : Key → Fact) :
    evaluate check_d3b001ac09d2_19 f = .opposed ↔ Opposed check_d3b001ac09d2_19 f :=
  opposed_iff _ _
example : probes check_d3b001ac09d2_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四十条（节选）　规划和自然资源行政管理部门在办理用地手续之前，应当征求该湿地行政主管部门的意见。
阶段义务
-/
def check_67d15eb20b3b_40 : Clause := .duty "规划和自然资源行政管理部门在办理用地手续之前" "" "征求该湿地行政主管部门的意见"
theorem rule_67d15eb20b3b_40 (f : Key → Fact) :
    evaluate check_67d15eb20b3b_40 f = .opposed ↔ Opposed check_67d15eb20b3b_40 f :=
  opposed_iff _ _
example : probes check_67d15eb20b3b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第九条（节选）　申请人在充电设施用电报装申请前，应当告知物业服务人。
阶段义务
-/
def check_1fe36ad3fe2d_9 : Clause := .duty "申请人在充电设施用电报装申请前" "" "告知物业服务人"
theorem rule_1fe36ad3fe2d_9 (f : Key → Fact) :
    evaluate check_1fe36ad3fe2d_9 f = .opposed ↔ Opposed check_1fe36ad3fe2d_9 f :=
  opposed_iff _ _
example : probes check_1fe36ad3fe2d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十二条（节选）　新开发建设项目的土地使用权划拨、出让前，土地行政管理部门应当在征求房屋行政主管部门的意见后确定物业服务区域。
阶段义务
-/
def check_0297df22a88d_12 : Clause := .duty "新开发建设项目的土地使用权划拨、出让前" "土地行政管理部门" "在征求房屋行政主管部门的意见后确定物业服务区域"
theorem rule_0297df22a88d_12 (f : Key → Fact) :
    evaluate check_0297df22a88d_12 f = .opposed ↔ Opposed check_0297df22a88d_12 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十五条（节选）　建设单位编制建设项目设计方案时，应当遵循一个物业服务区域配套建设独立使用的共用设施设备和物业服务用房的原则。
阶段义务
-/
def check_0297df22a88d_15 : Clause := .duty "建设单位编制建设项目设计方案时" "" "遵循一个物业服务区域配套建设独立使用的共用设施设备和物业服务用房的原则"
theorem rule_0297df22a88d_15 (f : Key → Fact) :
    evaluate check_0297df22a88d_15 f = .opposed ↔ Opposed check_0297df22a88d_15 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第七十五条（节选）　业主、业主大会对分摊情况提出异议时，供电单位、供水单位或者物业服务人应当及时答复。
阶段义务
-/
def check_0297df22a88d_75 : Clause := .duty "业主、业主大会对分摊情况提出异议时" "供电单位、供水单位或者物业服务人" "及时答复"
theorem rule_0297df22a88d_75 (f : Key → Fact) :
    evaluate check_0297df22a88d_75 f = .opposed ↔ Opposed check_0297df22a88d_75 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第九条（节选）　未经许可，任何单位和个人不得屠宰生猪。
批准或同意等前提
-/
def check_03f283a6cda7_9 : Clause := .ban "未经许可" "任何单位和个人" "屠宰生猪"
theorem rule_03f283a6cda7_9 (f : Key → Fact) :
    evaluate check_03f283a6cda7_9 f = .opposed ↔ Opposed check_03f283a6cda7_9 f :=
  opposed_iff _ _
example : probes check_03f283a6cda7_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十一条（节选）　商事调解组织承接政府购买服务项目开展调解服务时，不得向当事人另行收取调解服务费。
阶段禁止
-/
def check_ebb6bed89426_21 : Clause := .ban "商事调解组织承接政府购买服务项目开展调解服务时" "" "向当事人另行收取调解服务费"
theorem rule_ebb6bed89426_21 (f : Key → Fact) :
    evaluate check_ebb6bed89426_21 f = .opposed ↔ Opposed check_ebb6bed89426_21 f :=
  opposed_iff _ _
example : probes check_ebb6bed89426_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十五条（节选）　职工退休时，用人单位应当按照规定为其办理有关社会医疗保险手续。
阶段义务
-/
def check_c44b958f285e_25 : Clause := .duty "职工退休时" "用人单位" "按照规定为其办理有关社会医疗保险手续"
theorem rule_c44b958f285e_25 (f : Key → Fact) :
    evaluate check_c44b958f285e_25 f = .opposed ↔ Opposed check_c44b958f285e_25 f :=
  opposed_iff _ _
example : probes check_c44b958f285e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十七条（节选）　自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件发生时，社会工作服务机构应当按照市、区人民政府及其部门的要求依法参与应急救援、灾后重建、信息搜集、决策咨询、纠纷调处和心理辅导等工作。
阶段义务
-/
def check_6b7cfa451e48_27 : Clause := .duty "自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件发生时" "社会工作服务机构" "按照市、区人民政府及其部门的要求依法参与应急救援、灾后重建、信息搜集、决策咨询、纠纷调处和心理辅导等工作"
theorem rule_6b7cfa451e48_27 (f : Key → Fact) :
    evaluate check_6b7cfa451e48_27 f = .opposed ↔ Opposed check_6b7cfa451e48_27 f :=
  opposed_iff _ _
example : probes check_6b7cfa451e48_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十一条（节选）　科技人员兼职期间，应当就兼职期限、保密内容、知识产权保护、收益分配、后续成果归属等与所在本单位、兼职单位进行约定。
阶段义务
-/
def check_ff3556877d73_31 : Clause := .duty "科技人员兼职期间" "" "就兼职期限、保密内容、知识产权保护、收益分配、后续成果归属等与所在本单位、兼职单位进行约定"
theorem rule_ff3556877d73_31 (f : Key → Fact) :
    evaluate check_ff3556877d73_31 f = .opposed ↔ Opposed check_ff3556877d73_31 f :=
  opposed_iff _ _
example : probes check_ff3556877d73_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第十条（节选）　市、区人民代表大会常务委员会和镇人民代表大会开展满意度测评前，应当组织常务委员会组成人员或者人大主席团成员、人大代表广泛听取公众对绣花式城市治理工作和民生实事、微实事办理情况的意见。
阶段义务
-/
def check_7daeeaac5c0a_10 : Clause := .duty "市、区人民代表大会常务委员会和镇人民代表大会开展满意度测评前" "" "组织常务委员会组成人员或者人大主席团成员、人大代表广泛听取公众对绣花式城市治理工作和民生实事、微实事办理情况的意见"
theorem rule_7daeeaac5c0a_10 (f : Key → Fact) :
    evaluate check_7daeeaac5c0a_10 f = .opposed ↔ Opposed check_7daeeaac5c0a_10 f :=
  opposed_iff _ _
example : probes check_7daeeaac5c0a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十四条（节选）　绿化工程开工前，建设单位应当按照国家、省和本市有关规定向审批该工程初步设计的绿化行政主管部门办理工程质量安全监督和开工报告备案手续。
阶段义务
-/
def check_68e198947cb1_24 : Clause := .duty "绿化工程开工前" "建设单位" "按照国家、省和本市有关规定向审批该工程初步设计的绿化行政主管部门办理工程质量安全监督和开工报告备案手续"
theorem rule_68e198947cb1_24 (f : Key → Fact) :
    evaluate check_68e198947cb1_24 f = .opposed ↔ Opposed check_68e198947cb1_24 f :=
  opposed_iff _ _
example : probes check_68e198947cb1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十六条（节选）　市场监督管理、工业和信息化、交通运输、城市管理和综合执法等行政管理部门和公安机关接到举报或者投诉后，应当依法及时查处并将查处结果回复举报人或者投诉人。
阶段义务
-/
def check_670724c0a563_36 : Clause := .duty "市场监督管理、工业和信息化、交通运输、城市管理和综合执法等行政管理部门和公安机关接到举报或者投诉后" "" "依法及时查处并将查处结果回复举报人或者投诉人"
theorem rule_670724c0a563_36 (f : Key → Fact) :
    evaluate check_670724c0a563_36 f = .opposed ↔ Opposed check_670724c0a563_36 f :=
  opposed_iff _ _
example : probes check_670724c0a563_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十一条（节选）　市、区人民政府在作出预防职务犯罪工作重大决策时，应当听取检察机关和审判机关的意见和建议。
阶段义务
-/
def check_d5f65e098446_11 : Clause := .duty "市、区人民政府在作出预防职务犯罪工作重大决策时" "" "听取检察机关和审判机关的意见和建议"
theorem rule_d5f65e098446_11 (f : Key → Fact) :
    evaluate check_d5f65e098446_11 f = .opposed ↔ Opposed check_d5f65e098446_11 f :=
  opposed_iff _ _
example : probes check_d5f65e098446_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
