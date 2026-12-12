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

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十八条（节选）　市级、旗区级文物保护单位灭失、损毁的，相应的文物行政部门应当组织进行价值评估并向社会公示。
条件义务
-/
def check_d45f46b5e009_18 : Clause := .duty "市级、旗区级文物保护单位灭失、损毁的" "相应的文物行政部门" "组织进行价值评估并向社会公示"
theorem rule_d45f46b5e009_18 (f : Key → Fact) :
    evaluate check_d45f46b5e009_18 f = .opposed ↔ Opposed check_d45f46b5e009_18 f :=
  opposed_iff _ _
example : probes check_d45f46b5e009_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十条（节选）　自然人、法人和非法人组织因依法采取不可移动文物保护措施或者配合市、旗区人民政府进行不可移动文物保护而遭受损失的，市、旗区人民政府应当对其损失予以补偿。
条件义务
-/
def check_d45f46b5e009_20 : Clause := .duty "自然人、法人和非法人组织因依法采取不可移动文物保护措施或者配合市、旗区人民政府进行不可移动文物保护而遭受损失的" "市、旗区人民政府" "对其损失予以补偿"
theorem rule_d45f46b5e009_20 (f : Key → Fact) :
    evaluate check_d45f46b5e009_20 f = .opposed ↔ Opposed check_d45f46b5e009_20 f :=
  opposed_iff _ _
example : probes check_d45f46b5e009_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十七条（节选）　市、旗区人民政府财政部门应当将中小学校、幼儿园建设资金列入财政预算，并及时、足额拨付到位。
并列义务
-/
def check_b76a7efce8a9_17 : Clause := .both "市、旗区人民政府财政部门" "将中小学校、幼儿园建设资金列入财政预算" "及时、足额拨付到位"
theorem rule_b76a7efce8a9_17 (f : Key → Fact) :
    evaluate check_b76a7efce8a9_17 f = .opposed ↔ Opposed check_b76a7efce8a9_17 f :=
  opposed_iff _ _
example : probes check_b76a7efce8a9_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十三条（节选）　开发建设单位配套建设的，自然资源部门应当将配套建设中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件一并公告。
条件义务
-/
def check_b76a7efce8a9_23 : Clause := .duty "开发建设单位配套建设的" "自然资源部门" "将配套建设中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件一并公告"
theorem rule_b76a7efce8a9_23 (f : Key → Fact) :
    evaluate check_b76a7efce8a9_23 f = .opposed ↔ Opposed check_b76a7efce8a9_23 f :=
  opposed_iff _ _
example : probes check_b76a7efce8a9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十七条（节选）　捐资兴建的中小学校、幼儿园确需撤并、拆除或者改变用途的，应当征得捐赠人的同意。
条件义务
-/
def check_b76a7efce8a9_27 : Clause := .duty "捐资兴建的中小学校、幼儿园确需撤并、拆除或者改变用途的" "" "征得捐赠人的同意"
theorem rule_b76a7efce8a9_27 (f : Key → Fact) :
    evaluate check_b76a7efce8a9_27 f = .opposed ↔ Opposed check_b76a7efce8a9_27 f :=
  opposed_iff _ _
example : probes check_b76a7efce8a9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_9a8ce6c14dde_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_9a8ce6c14dde_30 (f : Key → Fact) :
    evaluate check_9a8ce6c14dde_30 f = .opposed ↔ Opposed check_9a8ce6c14dde_30 f :=
  opposed_iff _ _
example : probes check_9a8ce6c14dde_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十七条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_9a8ce6c14dde_37 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_9a8ce6c14dde_37 (f : Key → Fact) :
    evaluate check_9a8ce6c14dde_37 f = .opposed ↔ Opposed check_9a8ce6c14dde_37 f :=
  opposed_iff _ _
example : probes check_9a8ce6c14dde_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十七条（节选）　有关国家机关未能在期限内做出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_9a8ce6c14dde_67 : Clause := .duty "有关国家机关未能在期限内做出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_9a8ce6c14dde_67 (f : Key → Fact) :
    evaluate check_9a8ce6c14dde_67 f = .opposed ↔ Opposed check_9a8ce6c14dde_67 f :=
  opposed_iff _ _
example : probes check_9a8ce6c14dde_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十九条（节选）　安装机械式立体停车设施的，应当符合用地、建筑、安全、消防、环保等相关要求和技术标准。
条件义务
-/
def check_445459cded0a_19 : Clause := .duty "安装机械式立体停车设施的" "" "符合用地、建筑、安全、消防、环保等相关要求和技术标准"
theorem rule_445459cded0a_19 (f : Key → Fact) :
    evaluate check_445459cded0a_19 f = .opposed ↔ Opposed check_445459cded0a_19 f :=
  opposed_iff _ _
example : probes check_445459cded0a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十六条（节选）　向社会购买运营、维护和管理服务的，应当按照政府采购的程序、方式以及其他要求选择停车场经营者。
条件义务
-/
def check_445459cded0a_26 : Clause := .duty "向社会购买运营、维护和管理服务的" "" "按照政府采购的程序、方式以及其他要求选择停车场经营者"
theorem rule_445459cded0a_26 (f : Key → Fact) :
    evaluate check_445459cded0a_26 f = .opposed ↔ Opposed check_445459cded0a_26 f :=
  opposed_iff _ _
example : probes check_445459cded0a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第二十五条（节选）　对携带犬只进入作出限制的，应当设置明显标识或者说明。
条件义务
-/
def check_aa6199ec458d_25 : Clause := .duty "对携带犬只进入作出限制的" "" "设置明显标识或者说明"
theorem rule_aa6199ec458d_25 (f : Key → Fact) :
    evaluate check_aa6199ec458d_25 f = .opposed ↔ Opposed check_aa6199ec458d_25 f :=
  opposed_iff _ _
example : probes check_aa6199ec458d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第四十一条（节选）　化工园区所在的经济技术开发区（园区）管理机构应当组织化工园区内的危险化学品单位联合建立专业应急救援队伍，并建立应急联勤联训联战机制。
并列义务
-/
def check_7a0f5ab5fc11_41 : Clause := .both "化工园区所在的经济技术开发区（园区）管理机构" "组织化工园区内的危险化学品单位联合建立专业应急救援队伍" "建立应急联勤联训联战机制"
theorem rule_7a0f5ab5fc11_41 (f : Key → Fact) :
    evaluate check_7a0f5ab5fc11_41 f = .opposed ↔ Opposed check_7a0f5ab5fc11_41 f :=
  opposed_iff _ _
example : probes check_7a0f5ab5fc11_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第四十八条（节选）　列入安全生产严重失信主体名单的危险化学品单位或者个人符合信用修复条件的，应急管理部门应当按照有关规定将其移出严重失信主体名单并解除管理措施。
条件义务
-/
def check_7a0f5ab5fc11_48 : Clause := .duty "列入安全生产严重失信主体名单的危险化学品单位或者个人符合信用修复条件的" "应急管理部门" "按照有关规定将其移出严重失信主体名单并解除管理措施"
theorem rule_7a0f5ab5fc11_48 (f : Key → Fact) :
    evaluate check_7a0f5ab5fc11_48 f = .opposed ↔ Opposed check_7a0f5ab5fc11_48 f :=
  opposed_iff _ _
example : probes check_7a0f5ab5fc11_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十条（节选）　市、旗区人民政府应当向同级人民代表大会常务委员会报告大气环境质量限期达标规划执行情况，并向社会公开。
并列义务
-/
def check_b092dfed780c_10 : Clause := .both "市、旗区人民政府" "向同级人民代表大会常务委员会报告大气环境质量限期达标规划执行情况" "向社会公开"
theorem rule_b092dfed780c_10 (f : Key → Fact) :
    evaluate check_b092dfed780c_10 f = .opposed ↔ Opposed check_b092dfed780c_10 f :=
  opposed_iff _ _
example : probes check_b092dfed780c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十一条（节选）　对不经过排气筒集中排放的，排放大气污染物的企业事业单位和其他生产经营者应当采取密闭、封闭、集中收集、过滤、吸附和分解等处理措施。
条件义务
-/
def check_b092dfed780c_31 : Clause := .duty "对不经过排气筒集中排放的" "排放大气污染物的企业事业单位和其他生产经营者" "采取密闭、封闭、集中收集、过滤、吸附和分解等处理措施"
theorem rule_b092dfed780c_31 (f : Key → Fact) :
    evaluate check_b092dfed780c_31 f = .opposed ↔ Opposed check_b092dfed780c_31 f :=
  opposed_iff _ _
example : probes check_b092dfed780c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第八条（节选）　新建、改建、扩建天然气开发项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，天然气开发单位不得开工建设。
条件禁止
-/
def check_f22cbfba19cb_8 : Clause := .ban "新建、改建、扩建天然气开发项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的" "天然气开发单位" "开工建设"
theorem rule_f22cbfba19cb_8 (f : Key → Fact) :
    evaluate check_f22cbfba19cb_8 f = .opposed ↔ Opposed check_f22cbfba19cb_8 f :=
  opposed_iff _ _
example : probes check_f22cbfba19cb_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十三条（节选）　施工过程中确需临时用地的，应当依法取得临时用地手续。
条件义务
-/
def check_f22cbfba19cb_23 : Clause := .duty "施工过程中确需临时用地的" "" "依法取得临时用地手续"
theorem rule_f22cbfba19cb_23 (f : Key → Fact) :
    evaluate check_f22cbfba19cb_23 f = .opposed ↔ Opposed check_f22cbfba19cb_23 f :=
  opposed_iff _ _
example : probes check_f22cbfba19cb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十六条（节选）　天然气开发造成生态环境破坏的，开发单位应当依法承担生态环境治理修复和损害赔偿责任。
条件义务
-/
def check_f22cbfba19cb_26 : Clause := .duty "天然气开发造成生态环境破坏的" "开发单位" "依法承担生态环境治理修复和损害赔偿责任"
theorem rule_f22cbfba19cb_26 (f : Key → Fact) :
    evaluate check_f22cbfba19cb_26 f = .opposed ↔ Opposed check_f22cbfba19cb_26 f :=
  opposed_iff _ _
example : probes check_f22cbfba19cb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第六条（节选）　有关单位应当及时调查核实，并依法处理。
并列义务
-/
def check_15495d608bd7_6 : Clause := .both "有关单位" "及时调查核实" "依法处理"
theorem rule_15495d608bd7_6 (f : Key → Fact) :
    evaluate check_15495d608bd7_6 f = .opposed ↔ Opposed check_15495d608bd7_6 f :=
  opposed_iff _ _
example : probes check_15495d608bd7_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十九条（节选）　农村牧区设有生产生活供水管网的，应当按照规定设置室外公共消火栓或者消防水鹤。
条件义务
-/
def check_15495d608bd7_19 : Clause := .duty "农村牧区设有生产生活供水管网的" "" "按照规定设置室外公共消火栓或者消防水鹤"
theorem rule_15495d608bd7_19 (f : Key → Fact) :
    evaluate check_15495d608bd7_19 f = .opposed ↔ Opposed check_15495d608bd7_19 f :=
  opposed_iff _ _
example : probes check_15495d608bd7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十六条（节选）　不具备自主进行建筑消防设施维护保养和检测条件的，应当聘请具备法定条件的消防技术服务机构对建筑消防设施定期进行维护保养和检测。
条件义务
-/
def check_15495d608bd7_26 : Clause := .duty "不具备自主进行建筑消防设施维护保养和检测条件的" "" "聘请具备法定条件的消防技术服务机构对建筑消防设施定期进行维护保养和检测"
theorem rule_15495d608bd7_26 (f : Key → Fact) :
    evaluate check_15495d608bd7_26 f = .opposed ↔ Opposed check_15495d608bd7_26 f :=
  opposed_iff _ _
example : probes check_15495d608bd7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十七条（节选）　设计用途为厨房、卫生间、阳台、地下储藏室等非居住空间的，不得出租供人员居住。
条件禁止
-/
def check_15495d608bd7_27 : Clause := .ban "设计用途为厨房、卫生间、阳台、地下储藏室等非居住空间的" "" "出租供人员居住"
theorem rule_15495d608bd7_27 (f : Key → Fact) :
    evaluate check_15495d608bd7_27 f = .opposed ↔ Opposed check_15495d608bd7_27 f :=
  opposed_iff _ _
example : probes check_15495d608bd7_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第九条（节选）　办事指南信息发生变化的，应当及时更新。
条件义务
-/
def check_6e673c210492_9 : Clause := .duty "办事指南信息发生变化的" "" "及时更新"
theorem rule_6e673c210492_9 (f : Key → Fact) :
    evaluate check_6e673c210492_9 f = .opposed ↔ Opposed check_6e673c210492_9 f :=
  opposed_iff _ _
example : probes check_6e673c210492_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十条（节选）　通过网上政务服务平台已经提交电子申请材料的，政务服务部门不得要求申请人另行提交内容相同的纸质申请材料。
条件禁止
-/
def check_6e673c210492_30 : Clause := .ban "通过网上政务服务平台已经提交电子申请材料的" "政务服务部门" "要求申请人另行提交内容相同的纸质申请材料"
theorem rule_6e673c210492_30 (f : Key → Fact) :
    evaluate check_6e673c210492_30 f = .opposed ↔ Opposed check_6e673c210492_30 f :=
  opposed_iff _ _
example : probes check_6e673c210492_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十三条（节选）　智能网联汽车以及功能型无人车开展应用活动发生道路交通安全违法行为的，公安机关交通管理部门应当按照道路交通安全法律、法规进行处理。
条件义务
-/
def check_f34818534d4b_43 : Clause := .duty "智能网联汽车以及功能型无人车开展应用活动发生道路交通安全违法行为的" "公安机关交通管理部门" "按照道路交通安全法律、法规进行处理"
theorem rule_f34818534d4b_43 (f : Key → Fact) :
    evaluate check_f34818534d4b_43 f = .opposed ↔ Opposed check_f34818534d4b_43 f :=
  opposed_iff _ _
example : probes check_f34818534d4b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十二条（节选）　规划水资源论证报告审查未通过的，规划审批机关不得批准该规划。
条件禁止
-/
def check_50b22565abb8_12 : Clause := .ban "规划水资源论证报告审查未通过的" "规划审批机关" "批准该规划"
theorem rule_50b22565abb8_12 (f : Key → Fact) :
    evaluate check_50b22565abb8_12 f = .opposed ↔ Opposed check_50b22565abb8_12 f :=
  opposed_iff _ _
example : probes check_50b22565abb8_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十三条（节选）　水资源论证未通过审查的，取水审批机关不得批准。
条件禁止
-/
def check_50b22565abb8_23 : Clause := .ban "水资源论证未通过审查的" "取水审批机关" "批准"
theorem rule_50b22565abb8_23 (f : Key → Fact) :
    evaluate check_50b22565abb8_23 f = .opposed ↔ Opposed check_50b22565abb8_23 f :=
  opposed_iff _ _
example : probes check_50b22565abb8_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十九条（节选）　单位或者个人申请新装用电设施或者增容用电用于取用水进行农牧业灌溉的，应当申请取水。
条件义务
-/
def check_50b22565abb8_29 : Clause := .duty "单位或者个人申请新装用电设施或者增容用电用于取用水进行农牧业灌溉的" "" "申请取水"
theorem rule_50b22565abb8_29 (f : Key → Fact) :
    evaluate check_50b22565abb8_29 f = .opposed ↔ Opposed check_50b22565abb8_29 f :=
  opposed_iff _ _
example : probes check_50b22565abb8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十四条（节选）　建设项目新增取水未论证非常规水利用的，不得批准其新增取水许可。
条件禁止
-/
def check_50b22565abb8_34 : Clause := .ban "建设项目新增取水未论证非常规水利用的" "" "批准其新增取水许可"
theorem rule_50b22565abb8_34 (f : Key → Fact) :
    evaluate check_50b22565abb8_34 f = .opposed ↔ Opposed check_50b22565abb8_34 f :=
  opposed_iff _ _
example : probes check_50b22565abb8_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十五条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3c3d3079b2da_15 : Clause := .ban "海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_3c3d3079b2da_15 (f : Key → Fact) :
    evaluate check_3c3d3079b2da_15 f = .opposed ↔ Opposed check_3c3d3079b2da_15 f :=
  opposed_iff _ _
example : probes check_3c3d3079b2da_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第九条（节选）　确需变更或者调整的，应当按照法定程序报批。
条件义务
-/
def check_acf0f3999ed2_9 : Clause := .duty "确需变更或者调整的" "" "按照法定程序报批"
theorem rule_acf0f3999ed2_9 (f : Key → Fact) :
    evaluate check_acf0f3999ed2_9 f = .opposed ↔ Opposed check_acf0f3999ed2_9 f :=
  opposed_iff _ _
example : probes check_acf0f3999ed2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十三条（节选）　市、旗区人民政府市场监督管理部门应当加强对电梯生产、经营、使用、维护保养和检验、检测单位的监督检查，并对学校、幼儿园、医院、车站、机场、商场、体育场馆、展览馆、公园等公众聚集场所以及故障频率高且投诉多的电梯实施重点监督检查。
并列义务
-/
def check_7071c553e9c2_33 : Clause := .both "市、旗区人民政府市场监督管理部门" "加强对电梯生产、经营、使用、维护保养和检验、检测单位的监督检查" "对学校、幼儿园、医院、车站、机场、商场、体育场馆、展览馆、公园等公众聚集场所以及故障频率高且投诉多的电梯实施重点监督检查"
theorem rule_7071c553e9c2_33 (f : Key → Fact) :
    evaluate check_7071c553e9c2_33 f = .opposed ↔ Opposed check_7071c553e9c2_33 f :=
  opposed_iff _ _
example : probes check_7071c553e9c2_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第十一条（节选）　新建、改扩建井工煤矿在环境敏感地区、生态脆弱地区、井下强含水层、地下水严重渗漏区域适宜采用充填开采、保水开采的，应当采用充填开采、保水开采。
条件义务
-/
def check_4a2dd4f781f3_11 : Clause := .duty "新建、改扩建井工煤矿在环境敏感地区、生态脆弱地区、井下强含水层、地下水严重渗漏区域适宜采用充填开采、保水开采的" "" "采用充填开采、保水开采"
theorem rule_4a2dd4f781f3_11 (f : Key → Fact) :
    evaluate check_4a2dd4f781f3_11 f = .opposed ↔ Opposed check_4a2dd4f781f3_11 f :=
  opposed_iff _ _
example : probes check_4a2dd4f781f3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第十二条（节选）　矿井水确需排放的，应当达到国家、自治区规定的排放标准。
条件义务
-/
def check_4a2dd4f781f3_12 : Clause := .duty "矿井水确需排放的" "" "达到国家、自治区规定的排放标准"
theorem rule_4a2dd4f781f3_12 (f : Key → Fact) :
    evaluate check_4a2dd4f781f3_12 f = .opposed ↔ Opposed check_4a2dd4f781f3_12 f :=
  opposed_iff _ _
example : probes check_4a2dd4f781f3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十一条（节选）　市、有关旗区人民政府农牧主管部门应当按照有关标准确定阿尔巴斯绒山羊重点保种养殖场（户），并给予种羊购买、饲草料储备、饲养技术服务、疫病防控、畜产品销售等方面的支持。
并列义务
-/
def check_64b1d751ff19_11 : Clause := .both "市、有关旗区人民政府农牧主管部门" "按照有关标准确定阿尔巴斯绒山羊重点保种养殖场（户）" "给予种羊购买、饲草料储备、饲养技术服务、疫病防控、畜产品销售等方面的支持"
theorem rule_64b1d751ff19_11 (f : Key → Fact) :
    evaluate check_64b1d751ff19_11 f = .opposed ↔ Opposed check_64b1d751ff19_11 f :=
  opposed_iff _ _
example : probes check_64b1d751ff19_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十九条（节选）　阿尔巴斯绒山羊生产经营者应当依法做好免疫、消毒、检测、净化、无害化处理等动物防疫工作，并接受动物防疫部门的监督检查。
并列义务
-/
def check_64b1d751ff19_19 : Clause := .both "阿尔巴斯绒山羊生产经营者" "依法做好免疫、消毒、检测、净化、无害化处理等动物防疫工作" "接受动物防疫部门的监督检查"
theorem rule_64b1d751ff19_19 (f : Key → Fact) :
    evaluate check_64b1d751ff19_19 f = .opposed ↔ Opposed check_64b1d751ff19_19 f :=
  opposed_iff _ _
example : probes check_64b1d751ff19_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第七条（节选）　各级人民政府以及负有监督管理职责的相关部门应当受理污染集中式饮用水水源和破坏集中式饮用水水源保护设施行为的举报，并及时处理。
并列义务
-/
def check_97982fe04933_7 : Clause := .both "各级人民政府以及负有监督管理职责的相关部门" "受理污染集中式饮用水水源和破坏集中式饮用水水源保护设施行为的举报" "及时处理"
theorem rule_97982fe04933_7 (f : Key → Fact) :
    evaluate check_97982fe04933_7 f = .opposed ↔ Opposed check_97982fe04933_7 f :=
  opposed_iff _ _
example : probes check_97982fe04933_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十一条（节选）　现有的集中式饮用水水源不符合国家有关标准要求、不能保障供水安全的，有关旗区人民政府应当限期治理。
条件义务
-/
def check_97982fe04933_11 : Clause := .duty "现有的集中式饮用水水源不符合国家有关标准要求、不能保障供水安全的" "有关旗区人民政府" "限期治理"
theorem rule_97982fe04933_11 (f : Key → Fact) :
    evaluate check_97982fe04933_11 f = .opposed ↔ Opposed check_97982fe04933_11 f :=
  opposed_iff _ _
example : probes check_97982fe04933_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十六条（节选）　经批准的集中式饮用水水源保护区确实需要调整的，应当按照集中式饮用水水源保护区划定的程序办理。
条件义务
-/
def check_97982fe04933_16 : Clause := .duty "经批准的集中式饮用水水源保护区确实需要调整的" "" "按照集中式饮用水水源保护区划定的程序办理"
theorem rule_97982fe04933_16 (f : Key → Fact) :
    evaluate check_97982fe04933_16 f = .opposed ↔ Opposed check_97982fe04933_16 f :=
  opposed_iff _ _
example : probes check_97982fe04933_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十条（节选）　未经有关水行政主管部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_149fc2916d13_10 : Clause := .ban "未经有关水行政主管部门审查同意的" "建设单位" "开工建设"
theorem rule_149fc2916d13_10 (f : Key → Fact) :
    evaluate check_149fc2916d13_10 f = .opposed ↔ Opposed check_149fc2916d13_10 f :=
  opposed_iff _ _
example : probes check_149fc2916d13_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十一条（节选）　未取得规划同意书的，不得开工建设。
条件禁止
-/
def check_149fc2916d13_11 : Clause := .ban "未取得规划同意书的" "" "开工建设"
theorem rule_149fc2916d13_11 (f : Key → Fact) :
    evaluate check_149fc2916d13_11 f = .opposed ↔ Opposed check_149fc2916d13_11 f :=
  opposed_iff _ _
example : probes check_149fc2916d13_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十三条（节选）　汛期影响防洪安全的，应当服从防汛指挥部的紧急处理决定。
条件义务
-/
def check_149fc2916d13_13 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛指挥部的紧急处理决定"
theorem rule_149fc2916d13_13 (f : Key → Fact) :
    evaluate check_149fc2916d13_13 f = .opposed ↔ Opposed check_149fc2916d13_13 f :=
  opposed_iff _ _
example : probes check_149fc2916d13_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十二条（节选）　河长相关信息发生变更的，应当及时更新公示牌。
条件义务
-/
def check_149fc2916d13_32 : Clause := .duty "河长相关信息发生变更的" "" "及时更新公示牌"
theorem rule_149fc2916d13_32 (f : Key → Fact) :
    evaluate check_149fc2916d13_32 f = .opposed ↔ Opposed check_149fc2916d13_32 f :=
  opposed_iff _ _
example : probes check_149fc2916d13_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
