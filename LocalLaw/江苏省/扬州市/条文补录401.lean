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

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十八条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开。
并列义务
-/
def check_e58a39aaac9d_38 : Clause := .both "中介服务机构" "明确办理法定行政审批中介服务的条件、流程、时限、收费标准" "向社会公开"
theorem rule_e58a39aaac9d_38 (f : Key → Fact) :
    evaluate check_e58a39aaac9d_38 f = .opposed ↔ Opposed check_e58a39aaac9d_38 f :=
  opposed_iff _ _
example : probes check_e58a39aaac9d_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十三条（节选）　县（市、区）物业管理主管部门应当建立物业管理区域档案，并抄送街道办事处（乡镇人民政府）。
并列义务
-/
def check_e2d6534afc19_23 : Clause := .both "县（市、区）物业管理主管部门" "建立物业管理区域档案" "抄送街道办事处（乡镇人民政府）"
theorem rule_e2d6534afc19_23 (f : Key → Fact) :
    evaluate check_e2d6534afc19_23 f = .opposed ↔ Opposed check_e2d6534afc19_23 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十一条（节选）　更换项目负责人的，应当符合《江苏省物业管理条例》的有关规定。
条件义务
-/
def check_e2d6534afc19_31 : Clause := .duty "更换项目负责人的" "" "符合《江苏省物业管理条例》的有关规定"
theorem rule_e2d6534afc19_31 (f : Key → Fact) :
    evaluate check_e2d6534afc19_31 f = .opposed ↔ Opposed check_e2d6534afc19_31 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十七条（节选）　建设单位应当在物业管理区域内的显著位置公告汽车车位、车库的平面图，并实时标注出售、附赠、出租等情况。
并列义务
-/
def check_e2d6534afc19_37 : Clause := .both "建设单位" "在物业管理区域内的显著位置公告汽车车位、车库的平面图" "实时标注出售、附赠、出租等情况"
theorem rule_e2d6534afc19_37 (f : Key → Fact) :
    evaluate check_e2d6534afc19_37 f = .opposed ↔ Opposed check_e2d6534afc19_37 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十八条（节选）　合同未作约定的，应当由业主共同决定。
条件义务
-/
def check_e2d6534afc19_38 : Clause := .duty "合同未作约定的" "" "由业主共同决定"
theorem rule_e2d6534afc19_38 (f : Key → Fact) :
    evaluate check_e2d6534afc19_38 f = .opposed ↔ Opposed check_e2d6534afc19_38 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十二条（节选）　住宅专项维修资金余额不足首期应筹集金额百分之三十的，业主应当按照国家和省相关规定以及业主大会决定进行续筹。
条件义务
-/
def check_e2d6534afc19_42 : Clause := .duty "住宅专项维修资金余额不足首期应筹集金额百分之三十的" "业主" "按照国家和省相关规定以及业主大会决定进行续筹"
theorem rule_e2d6534afc19_42 (f : Key → Fact) :
    evaluate check_e2d6534afc19_42 f = .opposed ↔ Opposed check_e2d6534afc19_42 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十八条（节选）　市发展和改革部门应当会同物业管理主管部门每三年对物业服务等级标准以及相应的基准价与浮动幅度进行评估，并根据评估结果适时调整。
并列义务
-/
def check_e2d6534afc19_48 : Clause := .both "市发展和改革部门" "会同物业管理主管部门每三年对物业服务等级标准以及相应的基准价与浮动幅度进行评估" "根据评估结果适时调整"
theorem rule_e2d6534afc19_48 (f : Key → Fact) :
    evaluate check_e2d6534afc19_48 f = .opposed ↔ Opposed check_e2d6534afc19_48 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十九条（节选）　分摊费用已计入物业公共服务费的，不得重复收取。
条件禁止
-/
def check_e2d6534afc19_49 : Clause := .ban "分摊费用已计入物业公共服务费的" "" "重复收取"
theorem rule_e2d6534afc19_49 (f : Key → Fact) :
    evaluate check_e2d6534afc19_49 f = .opposed ↔ Opposed check_e2d6534afc19_49 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_49 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十八条（节选）　市、县（市、区）物业管理主管部门应当会同市场监督管理部门依法建立物业服务企业服务质量标准体系，并向社会公开。
并列义务
-/
def check_e2d6534afc19_58 : Clause := .both "市、县（市、区）物业管理主管部门" "会同市场监督管理部门依法建立物业服务企业服务质量标准体系" "向社会公开"
theorem rule_e2d6534afc19_58 (f : Key → Fact) :
    evaluate check_e2d6534afc19_58 f = .opposed ↔ Opposed check_e2d6534afc19_58 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十条（节选）　确因公益性项目建设需要开发公园地下空间的，应当依法审批。
条件义务
-/
def check_8f2a63b7cb35_10 : Clause := .duty "确因公益性项目建设需要开发公园地下空间的" "" "依法审批"
theorem rule_8f2a63b7cb35_10 (f : Key → Fact) :
    evaluate check_8f2a63b7cb35_10 f = .opposed ↔ Opposed check_8f2a63b7cb35_10 f :=
  opposed_iff _ _
example : probes check_8f2a63b7cb35_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第二十八条（节选）　公园内绿化养护、保洁、安保等项目委托相关专业单位实施的，应当按照公开、公平、公正的原则依法确定实施单位。
条件义务
-/
def check_8f2a63b7cb35_28 : Clause := .duty "公园内绿化养护、保洁、安保等项目委托相关专业单位实施的" "" "按照公开、公平、公正的原则依法确定实施单位"
theorem rule_8f2a63b7cb35_28 (f : Key → Fact) :
    evaluate check_8f2a63b7cb35_28 f = .opposed ↔ Opposed check_8f2a63b7cb35_28 f :=
  opposed_iff _ _
example : probes check_8f2a63b7cb35_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十八条（节选）　需要设置的，应当依法审批。
条件义务
-/
def check_8f2a63b7cb35_38 : Clause := .duty "需要设置的" "" "依法审批"
theorem rule_8f2a63b7cb35_38 (f : Key → Fact) :
    evaluate check_8f2a63b7cb35_38 f = .opposed ↔ Opposed check_8f2a63b7cb35_38 f :=
  opposed_iff _ _
example : probes check_8f2a63b7cb35_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十五条（节选）　作出调整的，应当及时书面报送省人民代表大会常务委员会。
条件义务
-/
def check_3416fc61315e_15 : Clause := .duty "作出调整的" "" "及时书面报送省人民代表大会常务委员会"
theorem rule_3416fc61315e_15 (f : Key → Fact) :
    evaluate check_3416fc61315e_15 f = .opposed ↔ Opposed check_3416fc61315e_15 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十六条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3416fc61315e_36 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_3416fc61315e_36 (f : Key → Fact) :
    evaluate check_3416fc61315e_36 f = .opposed ↔ Opposed check_3416fc61315e_36 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十五条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_3416fc61315e_45 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_3416fc61315e_45 (f : Key → Fact) :
    evaluate check_3416fc61315e_45 f = .opposed ↔ Opposed check_3416fc61315e_45 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_3416fc61315e_69 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_3416fc61315e_69 (f : Key → Fact) :
    evaluate check_3416fc61315e_69 f = .opposed ↔ Opposed check_3416fc61315e_69 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第八条（节选）　市、县（市、区）文化广电和旅游（文物）部门应当公布举报电话，并建立举报奖励机制。
并列义务
-/
def check_cf5176a3d232_8 : Clause := .both "市、县（市、区）文化广电和旅游（文物）部门" "公布举报电话" "建立举报奖励机制"
theorem rule_cf5176a3d232_8 (f : Key → Fact) :
    evaluate check_cf5176a3d232_8 f = .opposed ↔ Opposed check_cf5176a3d232_8 f :=
  opposed_iff _ _
example : probes check_cf5176a3d232_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十七条（节选）　发现有文物遗存的，应当依法采取措施进行保护和处理。
条件义务
-/
def check_cf5176a3d232_17 : Clause := .duty "发现有文物遗存的" "" "依法采取措施进行保护和处理"
theorem rule_cf5176a3d232_17 (f : Key → Fact) :
    evaluate check_cf5176a3d232_17 f = .opposed ↔ Opposed check_cf5176a3d232_17 f :=
  opposed_iff _ _
example : probes check_cf5176a3d232_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十四条（节选）　大运河非物质文化遗产代表性项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利和著作权登记的，文化广电和旅游（文物）部门以及其他有关部门应当提供支持、指导、奖励。
条件义务
-/
def check_cf5176a3d232_24 : Clause := .duty "大运河非物质文化遗产代表性项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利和著作权登记的" "文化广电和旅游（文物）部门以及其他有关部门" "提供支持、指导、奖励"
theorem rule_cf5176a3d232_24 (f : Key → Fact) :
    evaluate check_cf5176a3d232_24 f = .opposed ↔ Opposed check_cf5176a3d232_24 f :=
  opposed_iff _ _
example : probes check_cf5176a3d232_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十八条（节选）　相关设施或者房屋调整用于居家养老服务的，应当按照规定办理相关手续。
条件义务
-/
def check_4c8ef561e37f_28 : Clause := .duty "相关设施或者房屋调整用于居家养老服务的" "" "按照规定办理相关手续"
theorem rule_4c8ef561e37f_28 (f : Key → Fact) :
    evaluate check_4c8ef561e37f_28 f = .opposed ↔ Opposed check_4c8ef561e37f_28 f :=
  opposed_iff _ _
example : probes check_4c8ef561e37f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十三条（节选）　赡养人、扶养人不履行赡养、扶养义务的，村（居）民委员会、老年人组织或者赡养人、扶养人所在单位应当督促其履行。
条件义务
-/
def check_4c8ef561e37f_33 : Clause := .duty "赡养人、扶养人不履行赡养、扶养义务的" "村（居）民委员会、老年人组织或者赡养人、扶养人所在单位" "督促其履行"
theorem rule_4c8ef561e37f_33 (f : Key → Fact) :
    evaluate check_4c8ef561e37f_33 f = .opposed ↔ Opposed check_4c8ef561e37f_33 f :=
  opposed_iff _ _
example : probes check_4c8ef561e37f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十七条（节选）　需要办理相关手续的，应当依法办理。
条件义务
-/
def check_0512061ac914_17 : Clause := .duty "需要办理相关手续的" "" "依法办理"
theorem rule_0512061ac914_17 (f : Key → Fact) :
    evaluate check_0512061ac914_17 f = .opposed ↔ Opposed check_0512061ac914_17 f :=
  opposed_iff _ _
example : probes check_0512061ac914_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十八条（节选）　需要办理相关手续的，应当依法办理。
条件义务
-/
def check_0512061ac914_18 : Clause := .duty "需要办理相关手续的" "" "依法办理"
theorem rule_0512061ac914_18 (f : Key → Fact) :
    evaluate check_0512061ac914_18 f = .opposed ↔ Opposed check_0512061ac914_18 f :=
  opposed_iff _ _
example : probes check_0512061ac914_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三十条（节选）　设置时段性机动车停放区域和机动车临停快走区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围、违法停放处理等内容。
条件义务
-/
def check_0512061ac914_30 : Clause := .duty "设置时段性机动车停放区域和机动车临停快走区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围、违法停放处理等内容"
theorem rule_0512061ac914_30 (f : Key → Fact) :
    evaluate check_0512061ac914_30 f = .opposed ↔ Opposed check_0512061ac914_30 f :=
  opposed_iff _ _
example : probes check_0512061ac914_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第三十条（节选）　有关部门、单位应当依法支持扬尘污染公益诉讼，并提供便利。
并列义务
-/
def check_6a78c034ec17_30 : Clause := .both "有关部门、单位" "依法支持扬尘污染公益诉讼" "提供便利"
theorem rule_6a78c034ec17_30 (f : Key → Fact) :
    evaluate check_6a78c034ec17_30 f = .opposed ↔ Opposed check_6a78c034ec17_30 f :=
  opposed_iff _ _
example : probes check_6a78c034ec17_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为宣传和引导，并协助做好文明行为促进工作。
并列义务
-/
def check_8833c3937c2f_6 : Clause := .both "村民委员会、居民委员会" "加强文明行为宣传和引导" "协助做好文明行为促进工作"
theorem rule_8833c3937c2f_6 (f : Key → Fact) :
    evaluate check_8833c3937c2f_6 f = .opposed ↔ Opposed check_8833c3937c2f_6 f :=
  opposed_iff _ _
example : probes check_8833c3937c2f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十六条（节选）　具备条件的，应当开设旅游专线。
条件义务
-/
def check_b96a6069c042_36 : Clause := .duty "具备条件的" "" "开设旅游专线"
theorem rule_b96a6069c042_36 (f : Key → Fact) :
    evaluate check_b96a6069c042_36 f = .opposed ↔ Opposed check_b96a6069c042_36 f :=
  opposed_iff _ _
example : probes check_b96a6069c042_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十六条（节选）　建设项目的海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_1085ac98ba93_16 : Clause := .ban "建设项目的海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_1085ac98ba93_16 (f : Key → Fact) :
    evaluate check_1085ac98ba93_16 f = .opposed ↔ Opposed check_1085ac98ba93_16 f :=
  opposed_iff _ _
example : probes check_1085ac98ba93_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十二条（节选）　其他建筑内设置合用场所的，应当符合相关消防安全技术要求。
条件义务
-/
def check_7479e7864e22_12 : Clause := .duty "其他建筑内设置合用场所的" "" "符合相关消防安全技术要求"
theorem rule_7479e7864e22_12 (f : Key → Fact) :
    evaluate check_7479e7864e22_12 f = .opposed ↔ Opposed check_7479e7864e22_12 f :=
  opposed_iff _ _
example : probes check_7479e7864e22_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十六条（节选）　机关、团体、企业、事业等单位应当结合场所特点编制、更新灭火和应急疏散预案，并每年至少组织一次有针对性的消防演练。
并列义务
-/
def check_7479e7864e22_36 : Clause := .both "机关、团体、企业、事业等单位" "结合场所特点编制、更新灭火和应急疏散预案" "每年至少组织一次有针对性的消防演练"
theorem rule_7479e7864e22_36 (f : Key → Fact) :
    evaluate check_7479e7864e22_36 f = .opposed ↔ Opposed check_7479e7864e22_36 f :=
  opposed_iff _ _
example : probes check_7479e7864e22_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十四条（节选）　生活垃圾收集、运输、处置单位需要停止作业的，应当按照有关约定履行。
条件义务
-/
def check_de53272b50a8_34 : Clause := .duty "生活垃圾收集、运输、处置单位需要停止作业的" "" "按照有关约定履行"
theorem rule_de53272b50a8_34 (f : Key → Fact) :
    evaluate check_de53272b50a8_34 f = .opposed ↔ Opposed check_de53272b50a8_34 f :=
  opposed_iff _ _
example : probes check_de53272b50a8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第十四条（节选）　文化生态保护区涉及村镇、街区或者特定区域空间规划的，应当由批准地人民政府规划主管部门依法制定专项保护规划。
条件义务
-/
def check_c75f1b44cabf_14 : Clause := .duty "文化生态保护区涉及村镇、街区或者特定区域空间规划的" "" "由批准地人民政府规划主管部门依法制定专项保护规划"
theorem rule_c75f1b44cabf_14 (f : Key → Fact) :
    evaluate check_c75f1b44cabf_14 f = .opposed ↔ Opposed check_c75f1b44cabf_14 f :=
  opposed_iff _ _
example : probes check_c75f1b44cabf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
