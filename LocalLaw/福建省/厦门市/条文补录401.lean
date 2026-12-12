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

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二十二条（节选）　代表建议、批评和意见由两个以上单位分别办理的，承办单位应当依照各自职责分别办理并答复代表。
条件义务
-/
def check_f8b6c7fc22d6_22 : Clause := .duty "代表建议、批评和意见由两个以上单位分别办理的" "承办单位" "依照各自职责分别办理并答复代表"
theorem rule_f8b6c7fc22d6_22 (f : Key → Fact) :
    evaluate check_f8b6c7fc22d6_22 f = .opposed ↔ Opposed check_f8b6c7fc22d6_22 f :=
  opposed_iff _ _
example : probes check_f8b6c7fc22d6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二十五条（节选）　属市人民政府办公厅交办的，应当同时抄送市人民政府办公厅。
条件义务
-/
def check_f8b6c7fc22d6_25 : Clause := .duty "属市人民政府办公厅交办的" "" "同时抄送市人民政府办公厅"
theorem rule_f8b6c7fc22d6_25 (f : Key → Fact) :
    evaluate check_f8b6c7fc22d6_25 f = .opposed ↔ Opposed check_f8b6c7fc22d6_25 f :=
  opposed_iff _ _
example : probes check_f8b6c7fc22d6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二十八条（节选）　属市人民政府办公厅交办的，应当同时抄送市人民政府办公厅。
条件义务
-/
def check_f8b6c7fc22d6_28 : Clause := .duty "属市人民政府办公厅交办的" "" "同时抄送市人民政府办公厅"
theorem rule_f8b6c7fc22d6_28 (f : Key → Fact) :
    evaluate check_f8b6c7fc22d6_28 f = .opposed ↔ Opposed check_f8b6c7fc22d6_28 f :=
  opposed_iff _ _
example : probes check_f8b6c7fc22d6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十一条（节选）　立法建议申请列入年度立法计划正式项目的，应当提交法规草案初稿。
条件义务
-/
def check_1da5582e4105_11 : Clause := .duty "立法建议申请列入年度立法计划正式项目的" "" "提交法规草案初稿"
theorem rule_1da5582e4105_11 (f : Key → Fact) :
    evaluate check_1da5582e4105_11 f = .opposed ↔ Opposed check_1da5582e4105_11 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十三条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过听证会、论证会等方式公开听取意见。
条件义务
-/
def check_1da5582e4105_13 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "通过听证会、论证会等方式公开听取意见"
theorem rule_1da5582e4105_13 (f : Key → Fact) :
    evaluate check_1da5582e4105_13 f = .opposed ↔ Opposed check_1da5582e4105_13 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十四条（节选）　法规草案涉及执法主体、职责划分、经费保障等主要内容存在较大分歧意见的，应当作出明确规定。
条件义务
-/
def check_1da5582e4105_14 : Clause := .duty "法规草案涉及执法主体、职责划分、经费保障等主要内容存在较大分歧意见的" "" "作出明确规定"
theorem rule_1da5582e4105_14 (f : Key → Fact) :
    evaluate check_1da5582e4105_14 f = .opposed ↔ Opposed check_1da5582e4105_14 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十六条（节选）　不能按时提出的，应当向主任会议作出书面报告。
条件义务
-/
def check_1da5582e4105_16 : Clause := .duty "不能按时提出的" "" "向主任会议作出书面报告"
theorem rule_1da5582e4105_16 (f : Key → Fact) :
    evaluate check_1da5582e4105_16 f = .opposed ↔ Opposed check_1da5582e4105_16 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_1da5582e4105_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_1da5582e4105_31 (f : Key → Fact) :
    evaluate check_1da5582e4105_31 f = .opposed ↔ Opposed check_1da5582e4105_31 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十二条（节选）　代表要求列席会议的，应当邀请其列席。
条件义务
-/
def check_1da5582e4105_32 : Clause := .duty "代表要求列席会议的" "" "邀请其列席"
theorem rule_1da5582e4105_32 (f : Key → Fact) :
    evaluate check_1da5582e4105_32 f = .opposed ↔ Opposed check_1da5582e4105_32 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十八条（节选）　对有关专门委员会的重要意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_1da5582e4105_38 : Clause := .duty "对有关专门委员会的重要意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_1da5582e4105_38 (f : Key → Fact) :
    evaluate check_1da5582e4105_38 f = .opposed ↔ Opposed check_1da5582e4105_38 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第七十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_1da5582e4105_71 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_1da5582e4105_71 (f : Key → Fact) :
    evaluate check_1da5582e4105_71 f = .opposed ↔ Opposed check_1da5582e4105_71 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第六条（节选）　工会或者劳动者代表依法就签订工资集体协议向用人单位书面提出集体协商要求的，用人单位不得拒绝协商。
条件禁止
-/
def check_6a04c9e59538_6 : Clause := .ban "工会或者劳动者代表依法就签订工资集体协议向用人单位书面提出集体协商要求的" "用人单位" "拒绝协商"
theorem rule_6a04c9e59538_6 (f : Key → Fact) :
    evaluate check_6a04c9e59538_6 f = .opposed ↔ Opposed check_6a04c9e59538_6 f :=
  opposed_iff _ _
example : probes check_6a04c9e59538_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十四条（节选）　非因劳动者原因造成用人单位停工、停产未超过一个工资支付周期的，用人单位应当按照劳动者本人正常劳动的工资标准支付工资。
条件义务
-/
def check_6a04c9e59538_24 : Clause := .duty "非因劳动者原因造成用人单位停工、停产未超过一个工资支付周期的" "用人单位" "按照劳动者本人正常劳动的工资标准支付工资"
theorem rule_6a04c9e59538_24 (f : Key → Fact) :
    evaluate check_6a04c9e59538_24 f = .opposed ↔ Opposed check_6a04c9e59538_24 f :=
  opposed_iff _ _
example : probes check_6a04c9e59538_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十一条（节选）　用人单位因拖欠劳动者工资经劳动和社会保障行政部门责令限期支付后仍拒不改正的，不得招用新的劳动者。
条件禁止
-/
def check_6a04c9e59538_31 : Clause := .ban "用人单位因拖欠劳动者工资经劳动和社会保障行政部门责令限期支付后仍拒不改正的" "" "招用新的劳动者"
theorem rule_6a04c9e59538_31 (f : Key → Fact) :
    evaluate check_6a04c9e59538_31 f = .opposed ↔ Opposed check_6a04c9e59538_31 f :=
  opposed_iff _ _
example : probes check_6a04c9e59538_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第六条（节选）　农村审计人员与被审计单位或者审计事项有利害关系的，应当回避。
条件义务
-/
def check_3e68379f5f17_6 : Clause := .duty "农村审计人员与被审计单位或者审计事项有利害关系的" "" "回避"
theorem rule_3e68379f5f17_6 (f : Key → Fact) :
    evaluate check_3e68379f5f17_6 f = .opposed ↔ Opposed check_3e68379f5f17_6 f :=
  opposed_iff _ _
example : probes check_3e68379f5f17_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第九条（节选）　捐赠人要求对自己捐赠情况给予保密的，应当予以保密。
条件义务
-/
def check_0d49b7259674_9 : Clause := .duty "捐赠人要求对自己捐赠情况给予保密的" "" "予以保密"
theorem rule_0d49b7259674_9 (f : Key → Fact) :
    evaluate check_0d49b7259674_9 f = .opposed ↔ Opposed check_0d49b7259674_9 f :=
  opposed_iff _ _
example : probes check_0d49b7259674_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十条（节选）　捐赠人要求为其捐赠兴办的公益事业命名的，应当经市、区人民政府批准。
条件义务
-/
def check_0d49b7259674_10 : Clause := .duty "捐赠人要求为其捐赠兴办的公益事业命名的" "" "经市、区人民政府批准"
theorem rule_0d49b7259674_10 (f : Key → Fact) :
    evaluate check_0d49b7259674_10 f = .opposed ↔ Opposed check_0d49b7259674_10 f :=
  opposed_iff _ _
example : probes check_0d49b7259674_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第二十四条（节选）　未确定规划条件的，不得提供国有土地使用权。
条件禁止
-/
def check_480b70ef33e5_24 : Clause := .ban "未确定规划条件的" "" "提供国有土地使用权"
theorem rule_480b70ef33e5_24 (f : Key → Fact) :
    evaluate check_480b70ef33e5_24 f = .opposed ↔ Opposed check_480b70ef33e5_24 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十二条（节选）　变更的内容涉及利害关系人合法权益的，市城乡规划主管部门应当采取听证等形式听取利害关系人意见。
条件义务
-/
def check_480b70ef33e5_42 : Clause := .duty "变更的内容涉及利害关系人合法权益的" "市城乡规划主管部门" "采取听证等形式听取利害关系人意见"
theorem rule_480b70ef33e5_42 (f : Key → Fact) :
    evaluate check_480b70ef33e5_42 f = .opposed ↔ Opposed check_480b70ef33e5_42 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十四条（节选）　建设单位或者个人未取得相应建设工程规划许可证、乡村建设规划许可证、临时建设工程规划许可证进行建设的，供水、供电单位不得提供施工用水、用电。
条件禁止
-/
def check_480b70ef33e5_44 : Clause := .ban "建设单位或者个人未取得相应建设工程规划许可证、乡村建设规划许可证、临时建设工程规划许可证进行建设的" "供水、供电单位" "提供施工用水、用电"
theorem rule_480b70ef33e5_44 (f : Key → Fact) :
    evaluate check_480b70ef33e5_44 f = .opposed ↔ Opposed check_480b70ef33e5_44 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五十一条（节选）　历史风貌街（片）区、历史风貌建筑和依照城乡规划确定需要进行建筑立面控制管理区域的建筑涉及外立面改变的，建设单位应当将建筑外立面变更设计方案报市城乡规划主管部门审查。
条件义务
-/
def check_480b70ef33e5_51 : Clause := .duty "历史风貌街（片）区、历史风貌建筑和依照城乡规划确定需要进行建筑立面控制管理区域的建筑涉及外立面改变的" "建设单位" "将建筑外立面变更设计方案报市城乡规划主管部门审查"
theorem rule_480b70ef33e5_51 (f : Key → Fact) :
    evaluate check_480b70ef33e5_51 f = .opposed ↔ Opposed check_480b70ef33e5_51 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十八条（节选）　出现破旧、污损、残缺的，应当及时粉刷、修饰、清污或者拆除。
条件义务
-/
def check_d60bbb56fa37_18 : Clause := .duty "出现破旧、污损、残缺的" "" "及时粉刷、修饰、清污或者拆除"
theorem rule_d60bbb56fa37_18 (f : Key → Fact) :
    evaluate check_d60bbb56fa37_18 f = .opposed ↔ Opposed check_d60bbb56fa37_18 f :=
  opposed_iff _ _
example : probes check_d60bbb56fa37_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十四条（节选）　承担市政工程设施勘察、设计、施工、工程监理的单位应当具有相应的资质等级，并按照资质等级承担相应的市政工程设施的勘察、设计、施工、工程监理任务。
并列义务
-/
def check_18b1a9e58074_14 : Clause := .both "承担市政工程设施勘察、设计、施工、工程监理的单位" "具有相应的资质等级" "按照资质等级承担相应的市政工程设施的勘察、设计、施工、工程监理任务"
theorem rule_18b1a9e58074_14 (f : Key → Fact) :
    evaluate check_18b1a9e58074_14 f = .opposed ↔ Opposed check_18b1a9e58074_14 f :=
  opposed_iff _ _
example : probes check_18b1a9e58074_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十四条（节选）　排水户在排水过程中造成城市排水设施损坏的，应当负责赔偿。
条件义务
-/
def check_18b1a9e58074_34 : Clause := .duty "排水户在排水过程中造成城市排水设施损坏的" "" "负责赔偿"
theorem rule_18b1a9e58074_34 (f : Key → Fact) :
    evaluate check_18b1a9e58074_34 f = .opposed ↔ Opposed check_18b1a9e58074_34 f :=
  opposed_iff _ _
example : probes check_18b1a9e58074_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十七条（节选）　因城市地下管线建设确需穿越城市排水设施的，应当经市政行政主管部门批准。
条件义务
-/
def check_18b1a9e58074_37 : Clause := .duty "因城市地下管线建设确需穿越城市排水设施的" "" "经市政行政主管部门批准"
theorem rule_18b1a9e58074_37 (f : Key → Fact) :
    evaluate check_18b1a9e58074_37 f = .opposed ↔ Opposed check_18b1a9e58074_37 f :=
  opposed_iff _ _
example : probes check_18b1a9e58074_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十七条（节选）　归侨、侨眷中属于中低收入家庭且按照本市的住房标准属于住房困难户的，有关部门应当在经济适用住房指标中优先安排解决。
条件义务
-/
def check_7d9ddf058f06_17 : Clause := .duty "归侨、侨眷中属于中低收入家庭且按照本市的住房标准属于住房困难户的" "有关部门" "在经济适用住房指标中优先安排解决"
theorem rule_7d9ddf058f06_17 (f : Key → Fact) :
    evaluate check_7d9ddf058f06_17 f = .opposed ↔ Opposed check_7d9ddf058f06_17 f :=
  opposed_iff _ _
example : probes check_7d9ddf058f06_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第六条（节选）　船舶进出港、锚泊、移泊或者靠离码头的，应当按照规定通过甚高频无线电话或者其他有效手段向海事机构报告船位和动态信息。
条件义务
-/
def check_476dde04e2fc_6 : Clause := .duty "船舶进出港、锚泊、移泊或者靠离码头的" "" "按照规定通过甚高频无线电话或者其他有效手段向海事机构报告船位和动态信息"
theorem rule_476dde04e2fc_6 (f : Key → Fact) :
    evaluate check_476dde04e2fc_6 f = .opposed ↔ Opposed check_476dde04e2fc_6 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十七条（节选）　船舶误发遇险求救信号的，应当立即报告海事机构。
条件义务
-/
def check_476dde04e2fc_27 : Clause := .duty "船舶误发遇险求救信号的" "" "立即报告海事机构"
theorem rule_476dde04e2fc_27 (f : Key → Fact) :
    evaluate check_476dde04e2fc_27 f = .opposed ↔ Opposed check_476dde04e2fc_27 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十五条（节选）　市人民政府应当建立船舶污染补偿机制，并对不明油污事故的应急清污给予适当补助和奖励。
并列义务
-/
def check_476dde04e2fc_45 : Clause := .both "市人民政府" "建立船舶污染补偿机制" "对不明油污事故的应急清污给予适当补助和奖励"
theorem rule_476dde04e2fc_45 (f : Key → Fact) :
    evaluate check_476dde04e2fc_45 f = .opposed ↔ Opposed check_476dde04e2fc_45 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十八条（节选）　使用休闲船舶从事经营性海上休闲活动的，应当依法进行商事登记。
条件义务
-/
def check_476dde04e2fc_48 : Clause := .duty "使用休闲船舶从事经营性海上休闲活动的" "" "依法进行商事登记"
theorem rule_476dde04e2fc_48 (f : Key → Fact) :
    evaluate check_476dde04e2fc_48 f = .opposed ↔ Opposed check_476dde04e2fc_48 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十五条（节选）　市海洋行政主管部门和有关涉海管理部门及其工作人员违法行使职权造成公民、法人和其他组织的合法权益受到损害的，应当依法承担赔偿责任。
条件义务
-/
def check_f2cb1e6fbf80_25 : Clause := .duty "市海洋行政主管部门和有关涉海管理部门及其工作人员违法行使职权造成公民、法人和其他组织的合法权益受到损害的" "" "依法承担赔偿责任"
theorem rule_f2cb1e6fbf80_25 (f : Key → Fact) :
    evaluate check_f2cb1e6fbf80_25 f = .opposed ↔ Opposed check_f2cb1e6fbf80_25 f :=
  opposed_iff _ _
example : probes check_f2cb1e6fbf80_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第七条（节选）　业主要求对物业管理区域进行调整的，应当向区建设行政主管部门提出书面申请。
条件义务
-/
def check_19c266686d9d_7 : Clause := .duty "业主要求对物业管理区域进行调整的" "" "向区建设行政主管部门提出书面申请"
theorem rule_19c266686d9d_7 (f : Key → Fact) :
    evaluate check_19c266686d9d_7 f = .opposed ↔ Opposed check_19c266686d9d_7 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第十四条（节选）　同一个物业管理区域内分期开发的物业在分期开发期间成立业主委员会的，应当在业主大会议事规则中明确本物业管理区域的业主委员会委员总数以及按照建筑面积比例预留尚未开发物业的委员名额。
条件义务
-/
def check_19c266686d9d_14 : Clause := .duty "同一个物业管理区域内分期开发的物业在分期开发期间成立业主委员会的" "" "在业主大会议事规则中明确本物业管理区域的业主委员会委员总数以及按照建筑面积比例预留尚未开发物业的委员名额"
theorem rule_19c266686d9d_14 (f : Key → Fact) :
    evaluate check_19c266686d9d_14 f = .opposed ↔ Opposed check_19c266686d9d_14 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二十六条（节选）　物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业管理区域。
条件义务
-/
def check_19c266686d9d_26 : Clause := .duty "物业服务合同终止的" "原物业服务企业" "在约定期限或者合理期限内退出物业管理区域"
theorem rule_19c266686d9d_26 (f : Key → Fact) :
    evaluate check_19c266686d9d_26 f = .opposed ↔ Opposed check_19c266686d9d_26 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二十九条（节选）　物业服务企业对违反规定停放机动车的，应当及时予以制止。
条件义务
-/
def check_19c266686d9d_29 : Clause := .duty "物业服务企业对违反规定停放机动车的" "" "及时予以制止"
theorem rule_19c266686d9d_29 (f : Key → Fact) :
    evaluate check_19c266686d9d_29 f = .opposed ↔ Opposed check_19c266686d9d_29 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十二条（节选）　一个物业管理区域有两个以上独立产权单位的，应当设立专项维修资金。
条件义务
-/
def check_19c266686d9d_32 : Clause := .duty "一个物业管理区域有两个以上独立产权单位的" "" "设立专项维修资金"
theorem rule_19c266686d9d_32 (f : Key → Fact) :
    evaluate check_19c266686d9d_32 f = .opposed ↔ Opposed check_19c266686d9d_32 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十六条（节选）　因拆迁或者其他原因造成物业灭失的，应当将专项维修资金余额退还业主。
条件义务
-/
def check_19c266686d9d_36 : Clause := .duty "因拆迁或者其他原因造成物业灭失的" "" "将专项维修资金余额退还业主"
theorem rule_19c266686d9d_36 (f : Key → Fact) :
    evaluate check_19c266686d9d_36 f = .opposed ↔ Opposed check_19c266686d9d_36 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十条（节选）　城镇排水设施覆盖范围内的各类施工作业需要向城镇排水设施排放污水的，建设单位应当依法申请领取污水排入排水管网许可证。
条件义务
-/
def check_993539fdd7ec_30 : Clause := .duty "城镇排水设施覆盖范围内的各类施工作业需要向城镇排水设施排放污水的" "建设单位" "依法申请领取污水排入排水管网许可证"
theorem rule_993539fdd7ec_30 (f : Key → Fact) :
    evaluate check_993539fdd7ec_30 f = .opposed ↔ Opposed check_993539fdd7ec_30 f :=
  opposed_iff _ _
example : probes check_993539fdd7ec_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十一条（节选）　承租社会保障性住房的，应当在接到办理入住手续通知后的二个月内办理交房手续并入住。
条件义务
-/
def check_8714938a5e45_31 : Clause := .duty "承租社会保障性住房的" "" "在接到办理入住手续通知后的二个月内办理交房手续并入住"
theorem rule_8714938a5e45_31 (f : Key → Fact) :
    evaluate check_8714938a5e45_31 f = .opposed ↔ Opposed check_8714938a5e45_31 f :=
  opposed_iff _ _
example : probes check_8714938a5e45_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十九条（节选）　申请家庭已取得社会保障性住房后又拥有其它住房的，应当主动向市住房保障行政管理部门申报并退出社会保障性住房。
条件义务
-/
def check_8714938a5e45_39 : Clause := .duty "申请家庭已取得社会保障性住房后又拥有其它住房的" "" "主动向市住房保障行政管理部门申报并退出社会保障性住房"
theorem rule_8714938a5e45_39 (f : Key → Fact) :
    evaluate check_8714938a5e45_39 f = .opposed ↔ Opposed check_8714938a5e45_39 f :=
  opposed_iff _ _
example : probes check_8714938a5e45_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十一条（节选）　市、区人民政府应当制定公共交通事业发展规划，并在财政、用地、道路使用等方面促进公共交通事业优先发展。
并列义务
-/
def check_ea9fad361c4a_21 : Clause := .both "市、区人民政府" "制定公共交通事业发展规划" "在财政、用地、道路使用等方面促进公共交通事业优先发展"
theorem rule_ea9fad361c4a_21 (f : Key → Fact) :
    evaluate check_ea9fad361c4a_21 f = .opposed ↔ Opposed check_ea9fad361c4a_21 f :=
  opposed_iff _ _
example : probes check_ea9fad361c4a_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十三条（节选）　未申请评估或者经评估未予通过的，不得作为节能技术、工艺、设备、材料和产品使用。
条件禁止
-/
def check_ea9fad361c4a_33 : Clause := .ban "未申请评估或者经评估未予通过的" "" "作为节能技术、工艺、设备、材料和产品使用"
theorem rule_ea9fad361c4a_33 (f : Key → Fact) :
    evaluate check_ea9fad361c4a_33 f = .opposed ↔ Opposed check_ea9fad361c4a_33 f :=
  opposed_iff _ _
example : probes check_ea9fad361c4a_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十条（节选）　确需变更的，应当报原审批机关批准。
条件义务
-/
def check_7f80dd1bf002_10 : Clause := .duty "确需变更的" "" "报原审批机关批准"
theorem rule_7f80dd1bf002_10 (f : Key → Fact) :
    evaluate check_7f80dd1bf002_10 f = .opposed ↔ Opposed check_7f80dd1bf002_10 f :=
  opposed_iff _ _
example : probes check_7f80dd1bf002_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十八条（节选）　符合条件的，市商务、旅游、会展等部门应当纳入相关的扶持项目。
条件义务
-/
def check_43d34c56fa59_18 : Clause := .duty "符合条件的" "市商务、旅游、会展等部门" "纳入相关的扶持项目"
theorem rule_43d34c56fa59_18 (f : Key → Fact) :
    evaluate check_43d34c56fa59_18 f = .opposed ↔ Opposed check_43d34c56fa59_18 f :=
  opposed_iff _ _
example : probes check_43d34c56fa59_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十条（节选）　符合条件的，市经济和信息化部门应当给予资金支持。
条件义务
-/
def check_43d34c56fa59_20 : Clause := .duty "符合条件的" "市经济和信息化部门" "给予资金支持"
theorem rule_43d34c56fa59_20 (f : Key → Fact) :
    evaluate check_43d34c56fa59_20 f = .opposed ↔ Opposed check_43d34c56fa59_20 f :=
  opposed_iff _ _
example : probes check_43d34c56fa59_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
