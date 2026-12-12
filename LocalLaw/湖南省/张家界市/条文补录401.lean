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

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_97552dd6ac9a_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_97552dd6ac9a_18 (f : Key → Fact) :
    evaluate check_97552dd6ac9a_18 f = .opposed ↔ Opposed check_97552dd6ac9a_18 f :=
  opposed_iff _ _
example : probes check_97552dd6ac9a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_97552dd6ac9a_25 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_97552dd6ac9a_25 (f : Key → Fact) :
    evaluate check_97552dd6ac9a_25 f = .opposed ↔ Opposed check_97552dd6ac9a_25 f :=
  opposed_iff _ _
example : probes check_97552dd6ac9a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十八条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_97552dd6ac9a_48 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_97552dd6ac9a_48 (f : Key → Fact) :
    evaluate check_97552dd6ac9a_48 f = .opposed ↔ Opposed check_97552dd6ac9a_48 f :=
  opposed_iff _ _
example : probes check_97552dd6ac9a_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十三条（节选）　全域旅游发展规划需要修改的，应当报请原批准机关批准。
条件义务
-/
def check_3511dabcf897_13 : Clause := .duty "全域旅游发展规划需要修改的" "" "报请原批准机关批准"
theorem rule_3511dabcf897_13 (f : Key → Fact) :
    evaluate check_3511dabcf897_13 f = .opposed ↔ Opposed check_3511dabcf897_13 f :=
  opposed_iff _ _
example : probes check_3511dabcf897_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十三条（节选）　公共资源交易机构应当依法支持利用集体资源开发建设的旅游项目进入交易平台，并无偿发布相关项目信息。
并列义务
-/
def check_3511dabcf897_33 : Clause := .both "公共资源交易机构" "依法支持利用集体资源开发建设的旅游项目进入交易平台" "无偿发布相关项目信息"
theorem rule_3511dabcf897_33 (f : Key → Fact) :
    evaluate check_3511dabcf897_33 f = .opposed ↔ Opposed check_3511dabcf897_33 f :=
  opposed_iff _ _
example : probes check_3511dabcf897_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第六条（节选）　经依法批准占用永久基本农田以外耕地的，应当按照有关规定通过开垦荒地或复垦宅基地等措施落实耕地占补平衡。
条件义务
-/
def check_0116f0dbdeb8_6 : Clause := .duty "经依法批准占用永久基本农田以外耕地的" "" "按照有关规定通过开垦荒地或复垦宅基地等措施落实耕地占补平衡"
theorem rule_0116f0dbdeb8_6 (f : Key → Fact) :
    evaluate check_0116f0dbdeb8_6 f = .opposed ↔ Opposed check_0116f0dbdeb8_6 f :=
  opposed_iff _ _
example : probes check_0116f0dbdeb8_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十一条（节选）　建房户易地新建住房的，应当在新房竣工或者入住后及时拆除原有住房。
条件义务
-/
def check_0116f0dbdeb8_11 : Clause := .duty "建房户易地新建住房的" "" "在新房竣工或者入住后及时拆除原有住房"
theorem rule_0116f0dbdeb8_11 (f : Key → Fact) :
    evaluate check_0116f0dbdeb8_11 f = .opposed ↔ Opposed check_0116f0dbdeb8_11 f :=
  opposed_iff _ _
example : probes check_0116f0dbdeb8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十七条（节选）　农村村民选择集中建房点建设住房的，村（组）集体经济组织应当为其协调置换宅基地。
条件义务
-/
def check_0116f0dbdeb8_17 : Clause := .duty "农村村民选择集中建房点建设住房的" "村（组）集体经济组织" "为其协调置换宅基地"
theorem rule_0116f0dbdeb8_17 (f : Key → Fact) :
    evaluate check_0116f0dbdeb8_17 f = .opposed ↔ Opposed check_0116f0dbdeb8_17 f :=
  opposed_iff _ _
example : probes check_0116f0dbdeb8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十八条（节选）　建设工程影响古树名木生长的，建设单位应当采取避让和保护措施。
条件义务
-/
def check_2a9fef91f002_18 : Clause := .duty "建设工程影响古树名木生长的" "建设单位" "采取避让和保护措施"
theorem rule_2a9fef91f002_18 (f : Key → Fact) :
    evaluate check_2a9fef91f002_18 f = .opposed ↔ Opposed check_2a9fef91f002_18 f :=
  opposed_iff _ _
example : probes check_2a9fef91f002_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第二十条（节选）　古树名木死亡的，养护责任单位或者责任人应当及时向市、县（区）林业主管部门报告。
条件义务
-/
def check_2a9fef91f002_20 : Clause := .duty "古树名木死亡的" "养护责任单位或者责任人" "及时向市、县（区）林业主管部门报告"
theorem rule_2a9fef91f002_20 (f : Key → Fact) :
    evaluate check_2a9fef91f002_20 f = .opposed ↔ Opposed check_2a9fef91f002_20 f :=
  opposed_iff _ _
example : probes check_2a9fef91f002_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十六条（节选）　村民建房自行设计的，应当符合村庄规划、村庄设计以及技术导则中关于建筑风貌管理的要求。
条件义务
-/
def check_bad13381ab3a_16 : Clause := .duty "村民建房自行设计的" "" "符合村庄规划、村庄设计以及技术导则中关于建筑风貌管理的要求"
theorem rule_bad13381ab3a_16 (f : Key → Fact) :
    evaluate check_bad13381ab3a_16 f = .opposed ↔ Opposed check_bad13381ab3a_16 f :=
  opposed_iff _ _
example : probes check_bad13381ab3a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第十二条（节选）　城镇绿化主管部门应当参加审查城镇建设项目附属绿化工程等的设计方案，并提出审查意见。
并列义务
-/
def check_2a96f01a021d_12 : Clause := .both "城镇绿化主管部门" "参加审查城镇建设项目附属绿化工程等的设计方案" "提出审查意见"
theorem rule_2a96f01a021d_12 (f : Key → Fact) :
    evaluate check_2a96f01a021d_12 f = .opposed ↔ Opposed check_2a96f01a021d_12 f :=
  opposed_iff _ _
example : probes check_2a96f01a021d_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第二十七条（节选）　利用城乡公共设施、公共交通工具及其设施发布户外广告的，应当增加公益广告的宣传内容。
条件义务
-/
def check_e14654e20914_27 : Clause := .duty "利用城乡公共设施、公共交通工具及其设施发布户外广告的" "" "增加公益广告的宣传内容"
theorem rule_e14654e20914_27 (f : Key → Fact) :
    evaluate check_e14654e20914_27 f = .opposed ↔ Opposed check_e14654e20914_27 f :=
  opposed_iff _ _
example : probes check_e14654e20914_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第七条（节选）　旅游行业协会应当加强对旅游佣金给付比例实行分类指导和监督，并自觉接受职能部门监管。
并列义务
-/
def check_a99f6600d799_7 : Clause := .both "旅游行业协会" "加强对旅游佣金给付比例实行分类指导和监督" "自觉接受职能部门监管"
theorem rule_a99f6600d799_7 (f : Key → Fact) :
    evaluate check_a99f6600d799_7 f = .opposed ↔ Opposed check_a99f6600d799_7 f :=
  opposed_iff _ _
example : probes check_a99f6600d799_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第八条（节选）　建设项目适用停车设施配建标准不能满足停车需求的，应当根据实际停车需求配建停车泊位。
条件义务
-/
def check_ccf69c6c2aaf_8 : Clause := .duty "建设项目适用停车设施配建标准不能满足停车需求的" "" "根据实际停车需求配建停车泊位"
theorem rule_ccf69c6c2aaf_8 (f : Key → Fact) :
    evaluate check_ccf69c6c2aaf_8 f = .opposed ↔ Opposed check_ccf69c6c2aaf_8 f :=
  opposed_iff _ _
example : probes check_ccf69c6c2aaf_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第二十三条（节选）　机动车在道路上临时停车的，应当遵守相关规定。
条件义务
-/
def check_ccf69c6c2aaf_23 : Clause := .duty "机动车在道路上临时停车的" "" "遵守相关规定"
theorem rule_ccf69c6c2aaf_23 (f : Key → Fact) :
    evaluate check_ccf69c6c2aaf_23 f = .opposed ↔ Opposed check_ccf69c6c2aaf_23 f :=
  opposed_iff _ _
example : probes check_ccf69c6c2aaf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第四条（节选）　对土壤和地下水造成污染的，排污单位或者个人应当依法承担损害修复和赔偿责任。
条件义务
-/
def check_a98499dcb083_4 : Clause := .duty "对土壤和地下水造成污染的" "排污单位或者个人" "依法承担损害修复和赔偿责任"
theorem rule_a98499dcb083_4 (f : Key → Fact) :
    evaluate check_a98499dcb083_4 f = .opposed ↔ Opposed check_a98499dcb083_4 f :=
  opposed_iff _ _
example : probes check_a98499dcb083_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十八条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
条件义务
-/
def check_ee65727510aa_18 : Clause := .duty "对难以判明是否已成年的" "" "要求其出示身份证件"
theorem rule_ee65727510aa_18 (f : Key → Fact) :
    evaluate check_ee65727510aa_18 f = .opposed ↔ Opposed check_ee65727510aa_18 f :=
  opposed_iff _ _
example : probes check_ee65727510aa_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
