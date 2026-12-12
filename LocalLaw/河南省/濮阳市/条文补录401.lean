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

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十二条（节选）　市、县、区人民政府教育主管部门应当会同自然资源和规划、住房城乡建设等部门对中小学校、幼儿园布局规划实施情况每五年进行一次评估，并提出评估报告。
并列义务
-/
def check_27540e950a77_12 : Clause := .both "市、县、区人民政府教育主管部门" "会同自然资源和规划、住房城乡建设等部门对中小学校、幼儿园布局规划实施情况每五年进行一次评估" "提出评估报告"
theorem rule_27540e950a77_12 (f : Key → Fact) :
    evaluate check_27540e950a77_12 f = .opposed ↔ Opposed check_27540e950a77_12 f :=
  opposed_iff _ _
example : probes check_27540e950a77_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十六条（节选）　现有中小学校、幼儿园不动产权属存在争议的，市、县、区人民政府应当予以协调解决。
条件义务
-/
def check_27540e950a77_16 : Clause := .duty "现有中小学校、幼儿园不动产权属存在争议的" "市、县、区人民政府" "予以协调解决"
theorem rule_27540e950a77_16 (f : Key → Fact) :
    evaluate check_27540e950a77_16 f = .opposed ↔ Opposed check_27540e950a77_16 f :=
  opposed_iff _ _
example : probes check_27540e950a77_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第八条（节选）　公安机关、市场监督管理、自然资源和规划、税务等部门应当依法处理投诉、举报事项，并及时反馈处理结果。
并列义务
-/
def check_7ae6a03363fe_8 : Clause := .both "公安机关、市场监督管理、自然资源和规划、税务等部门" "依法处理投诉、举报事项" "及时反馈处理结果"
theorem rule_7ae6a03363fe_8 (f : Key → Fact) :
    evaluate check_7ae6a03363fe_8 f = .opposed ↔ Opposed check_7ae6a03363fe_8 f :=
  opposed_iff _ _
example : probes check_7ae6a03363fe_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第十五条（节选）　因住宿或者发生影响正常运输情况停车较长时间的，应当在专用公共停车场停放。
条件义务
-/
def check_0af0aa08bbe7_15 : Clause := .duty "因住宿或者发生影响正常运输情况停车较长时间的" "" "在专用公共停车场停放"
theorem rule_0af0aa08bbe7_15 (f : Key → Fact) :
    evaluate check_0af0aa08bbe7_15 f = .opposed ↔ Opposed check_0af0aa08bbe7_15 f :=
  opposed_iff _ _
example : probes check_0af0aa08bbe7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第十六条（节选）　市域外注册的危险化学品运输车辆在本市从事危险化学品运输的，应当将车辆信息、危险化学品品名和数量、运输路线和时间等情况向经营所在地化工产业园区报告。
条件义务
-/
def check_0af0aa08bbe7_16 : Clause := .duty "市域外注册的危险化学品运输车辆在本市从事危险化学品运输的" "" "将车辆信息、危险化学品品名和数量、运输路线和时间等情况向经营所在地化工产业园区报告"
theorem rule_0af0aa08bbe7_16 (f : Key → Fact) :
    evaluate check_0af0aa08bbe7_16 f = .opposed ↔ Opposed check_0af0aa08bbe7_16 f :=
  opposed_iff _ _
example : probes check_0af0aa08bbe7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十五条（节选）　市、县、区人民政府住房城乡建设主管部门应当在历史建筑保护名录公布之日起一年内编制完成历史建筑的保护图则，并向社会公布。
并列义务
-/
def check_453af2a7422d_15 : Clause := .both "市、县、区人民政府住房城乡建设主管部门" "在历史建筑保护名录公布之日起一年内编制完成历史建筑的保护图则" "向社会公布"
theorem rule_453af2a7422d_15 (f : Key → Fact) :
    evaluate check_453af2a7422d_15 f = .opposed ↔ Opposed check_453af2a7422d_15 f :=
  opposed_iff _ _
example : probes check_453af2a7422d_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十一条（节选）　对历史建筑进行维护、修缮、添加设施以及改变历史建筑的结构或者使用性质的，不得破坏历史建筑的历史特征、艺术特征、空间和风貌特色。
条件禁止
-/
def check_453af2a7422d_21 : Clause := .ban "对历史建筑进行维护、修缮、添加设施以及改变历史建筑的结构或者使用性质的" "" "破坏历史建筑的历史特征、艺术特征、空间和风貌特色"
theorem rule_453af2a7422d_21 (f : Key → Fact) :
    evaluate check_453af2a7422d_21 f = .opposed ↔ Opposed check_453af2a7422d_21 f :=
  opposed_iff _ _
example : probes check_453af2a7422d_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十九条（节选）　市、县、区人民政府以及相关部门应当建立历史建筑保护执法联动响应和协作机制，并根据工作需要组织开展联合执法。
并列义务
-/
def check_453af2a7422d_29 : Clause := .both "市、县、区人民政府以及相关部门" "建立历史建筑保护执法联动响应和协作机制" "根据工作需要组织开展联合执法"
theorem rule_453af2a7422d_29 (f : Key → Fact) :
    evaluate check_453af2a7422d_29 f = .opposed ↔ Opposed check_453af2a7422d_29 f :=
  opposed_iff _ _
example : probes check_453af2a7422d_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十七条（节选）　起草单位应当成立起草小组，并对任务、人员、时间和经费予以明确和落实。
并列义务
-/
def check_8197d3d17f94_17 : Clause := .both "起草单位" "成立起草小组" "对任务、人员、时间和经费予以明确和落实"
theorem rule_8197d3d17f94_17 (f : Key → Fact) :
    evaluate check_8197d3d17f94_17 f = .opposed ↔ Opposed check_8197d3d17f94_17 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8197d3d17f94_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8197d3d17f94_34 (f : Key → Fact) :
    evaluate check_8197d3d17f94_34 f = .opposed ↔ Opposed check_8197d3d17f94_34 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十三条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_8197d3d17f94_43 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_8197d3d17f94_43 (f : Key → Fact) :
    evaluate check_8197d3d17f94_43 f = .opposed ↔ Opposed check_8197d3d17f94_43 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_8197d3d17f94_56 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_8197d3d17f94_56 (f : Key → Fact) :
    evaluate check_8197d3d17f94_56 f = .opposed ↔ Opposed check_8197d3d17f94_56 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十一条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡公共供水管网水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_076c07539ec0_11 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡公共供水管网水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_076c07539ec0_11 (f : Key → Fact) :
    evaluate check_076c07539ec0_11 f = .opposed ↔ Opposed check_076c07539ec0_11 f :=
  opposed_iff _ _
example : probes check_076c07539ec0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十八条（节选）　责任单位应当在规定时限内办结，并反馈办理结果。
并列义务
-/
def check_049aef27d1f1_18 : Clause := .both "责任单位" "在规定时限内办结" "反馈办理结果"
theorem rule_049aef27d1f1_18 (f : Key → Fact) :
    evaluate check_049aef27d1f1_18 f = .opposed ↔ Opposed check_049aef27d1f1_18 f :=
  opposed_iff _ _
example : probes check_049aef27d1f1_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十七条（节选）　已建成的，应当逐步搬迁或者升级改造。
条件义务
-/
def check_2a5cc839d0b2_27 : Clause := .duty "已建成的" "" "逐步搬迁或者升级改造"
theorem rule_2a5cc839d0b2_27 (f : Key → Fact) :
    evaluate check_2a5cc839d0b2_27 f = .opposed ↔ Opposed check_2a5cc839d0b2_27 f :=
  opposed_iff _ _
example : probes check_2a5cc839d0b2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_2a5cc839d0b2_30 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_2a5cc839d0b2_30 (f : Key → Fact) :
    evaluate check_2a5cc839d0b2_30 f = .opposed ↔ Opposed check_2a5cc839d0b2_30 f :=
  opposed_iff _ _
example : probes check_2a5cc839d0b2_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第九条（节选）　已建成的城镇居住区未配套建设或者建设的配套居家社区养老服务设施达不到规划和建设指标要求的，所在地县、区人民政府应当通过新建、改建、扩建、购置、置换、租赁等方式配置居家社区养老服务设施。
条件义务
-/
def check_5d1db6630303_9 : Clause := .duty "已建成的城镇居住区未配套建设或者建设的配套居家社区养老服务设施达不到规划和建设指标要求的" "所在地县、区人民政府" "通过新建、改建、扩建、购置、置换、租赁等方式配置居家社区养老服务设施"
theorem rule_5d1db6630303_9 (f : Key → Fact) :
    evaluate check_5d1db6630303_9 f = .opposed ↔ Opposed check_5d1db6630303_9 f :=
  opposed_iff _ _
example : probes check_5d1db6630303_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十二条（节选）　验收不合格的，不得交付使用。
条件禁止
-/
def check_5d1db6630303_12 : Clause := .ban "验收不合格的" "" "交付使用"
theorem rule_5d1db6630303_12 (f : Key → Fact) :
    evaluate check_5d1db6630303_12 f = .opposed ↔ Opposed check_5d1db6630303_12 f :=
  opposed_iff _ _
example : probes check_5d1db6630303_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第七条（节选）　市、有关县（区）人民政府和管理机构应当设立马颊河保护专项资金，并纳入同级财政预算。
并列义务
-/
def check_64efa20cae60_7 : Clause := .both "市、有关县（区）人民政府和管理机构" "设立马颊河保护专项资金" "纳入同级财政预算"
theorem rule_64efa20cae60_7 (f : Key → Fact) :
    evaluate check_64efa20cae60_7 f = .opposed ↔ Opposed check_64efa20cae60_7 f :=
  opposed_iff _ _
example : probes check_64efa20cae60_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十二条（节选）　需要在马颊河新设、改设、扩大入河排污口的，应当报经有管辖权的生态环境主管部门同意。
条件义务
-/
def check_64efa20cae60_22 : Clause := .duty "需要在马颊河新设、改设、扩大入河排污口的" "" "报经有管辖权的生态环境主管部门同意"
theorem rule_64efa20cae60_22 (f : Key → Fact) :
    evaluate check_64efa20cae60_22 f = .opposed ↔ Opposed check_64efa20cae60_22 f :=
  opposed_iff _ _
example : probes check_64efa20cae60_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十九条（节选）　举报事项经查证属实的，应当对举报人予以奖励。
条件义务
-/
def check_64efa20cae60_39 : Clause := .duty "举报事项经查证属实的" "" "对举报人予以奖励"
theorem rule_64efa20cae60_39 (f : Key → Fact) :
    evaluate check_64efa20cae60_39 f = .opposed ↔ Opposed check_64efa20cae60_39 f :=
  opposed_iff _ _
example : probes check_64efa20cae60_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
