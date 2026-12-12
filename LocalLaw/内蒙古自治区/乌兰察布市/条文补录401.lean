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

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十四条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_0250b44c6cf1_34 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_0250b44c6cf1_34 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_34 f = .opposed ↔ Opposed check_0250b44c6cf1_34 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第四十五条（节选）　该地方性法规案终止审议或者延期审议的，应当通知提案人。
条件义务
-/
def check_0250b44c6cf1_45 : Clause := .duty "该地方性法规案终止审议或者延期审议的" "" "通知提案人"
theorem rule_0250b44c6cf1_45 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_45 f = .opposed ↔ Opposed check_0250b44c6cf1_45 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_0250b44c6cf1_62 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_0250b44c6cf1_62 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_62 f = .opposed ↔ Opposed check_0250b44c6cf1_62 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十二条（节选）　未依法取得建设项目选址意见书或者建设项目选址意见书过期的，有关部门不得批准或者核准建设项目。
条件禁止
-/
def check_4e29d5ce8ad7_22 : Clause := .ban "未依法取得建设项目选址意见书或者建设项目选址意见书过期的" "有关部门" "批准或者核准建设项目"
theorem rule_4e29d5ce8ad7_22 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_22 f = .opposed ↔ Opposed check_4e29d5ce8ad7_22 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十二条（节选）　临时建设影响近期建设或者控制性详细规划的实施以及交通、市容、安全等的，不得批准。
条件禁止
-/
def check_4e29d5ce8ad7_32 : Clause := .ban "临时建设影响近期建设或者控制性详细规划的实施以及交通、市容、安全等的" "" "批准"
theorem rule_4e29d5ce8ad7_32 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_32 f = .opposed ↔ Opposed check_4e29d5ce8ad7_32 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十七条（节选）　控制性详细规划修改涉及城市总体规划、镇总体规划的强制性内容的，应当先修改总体规划。
条件义务
-/
def check_4e29d5ce8ad7_37 : Clause := .duty "控制性详细规划修改涉及城市总体规划、镇总体规划的强制性内容的" "" "先修改总体规划"
theorem rule_4e29d5ce8ad7_37 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_37 f = .opposed ↔ Opposed check_4e29d5ce8ad7_37 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十五条（节选）　因撤销行政许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_4e29d5ce8ad7_45 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_4e29d5ce8ad7_45 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_45 f = .opposed ↔ Opposed check_4e29d5ce8ad7_45 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十二条（节选）　园林绿地率不达标的，不得办理建设工程项目相关手续。
条件禁止
-/
def check_3b4c1bf9b062_12 : Clause := .ban "园林绿地率不达标的" "" "办理建设工程项目相关手续"
theorem rule_3b4c1bf9b062_12 (f : Key → Fact) :
    evaluate check_3b4c1bf9b062_12 f = .opposed ↔ Opposed check_3b4c1bf9b062_12 f :=
  opposed_iff _ _
example : probes check_3b4c1bf9b062_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十五条（节选）　管线和树木有冲突的，应当按照后建让先种、后种让先建的原则处理。
条件义务
-/
def check_3b4c1bf9b062_25 : Clause := .duty "管线和树木有冲突的" "" "按照后建让先种、后种让先建的原则处理"
theorem rule_3b4c1bf9b062_25 (f : Key → Fact) :
    evaluate check_3b4c1bf9b062_25 f = .opposed ↔ Opposed check_3b4c1bf9b062_25 f :=
  opposed_iff _ _
example : probes check_3b4c1bf9b062_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十二条（节选）　已有的生活垃圾分类收集设施和场所不符合生活垃圾分类标准的，应当升级改造。
条件义务
-/
def check_233a3a071395_12 : Clause := .duty "已有的生活垃圾分类收集设施和场所不符合生活垃圾分类标准的" "" "升级改造"
theorem rule_233a3a071395_12 (f : Key → Fact) :
    evaluate check_233a3a071395_12 f = .opposed ↔ Opposed check_233a3a071395_12 f :=
  opposed_iff _ _
example : probes check_233a3a071395_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十八条（节选）　分类收集、运输、处理单位应当制定突发情况应急预案，并向生活垃圾主管部门备案。
并列义务
-/
def check_233a3a071395_28 : Clause := .both "分类收集、运输、处理单位" "制定突发情况应急预案" "向生活垃圾主管部门备案"
theorem rule_233a3a071395_28 (f : Key → Fact) :
    evaluate check_233a3a071395_28 f = .opposed ↔ Opposed check_233a3a071395_28 f :=
  opposed_iff _ _
example : probes check_233a3a071395_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十一条（节选）　在两湖流域进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的，应当严格遵守两湖流域生态保护红线、环境质量底线、资源利用上线和生态环境准入清单。
条件义务
-/
def check_2eef9ef52d6b_11 : Clause := .duty "在两湖流域进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的" "" "严格遵守两湖流域生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"
theorem rule_2eef9ef52d6b_11 (f : Key → Fact) :
    evaluate check_2eef9ef52d6b_11 f = .opposed ↔ Opposed check_2eef9ef52d6b_11 f :=
  opposed_iff _ _
example : probes check_2eef9ef52d6b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十六条（节选）　业主对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_2220f4bfd8f0_26 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_2220f4bfd8f0_26 (f : Key → Fact) :
    evaluate check_2220f4bfd8f0_26 f = .opposed ↔ Opposed check_2220f4bfd8f0_26 f :=
  opposed_iff _ _
example : probes check_2220f4bfd8f0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十五条（节选）　对事迹特别突出的，应当向上级见义勇为工作主管部门推荐。
条件义务
-/
def check_9905b1f4c055_15 : Clause := .duty "对事迹特别突出的" "" "向上级见义勇为工作主管部门推荐"
theorem rule_9905b1f4c055_15 (f : Key → Fact) :
    evaluate check_9905b1f4c055_15 f = .opposed ↔ Opposed check_9905b1f4c055_15 f :=
  opposed_iff _ _
example : probes check_9905b1f4c055_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十七条（节选）　因见义勇为受伤的，医疗机构应当安排绿色专用通道及时进行抢救治疗。
条件义务
-/
def check_9905b1f4c055_17 : Clause := .duty "因见义勇为受伤的" "医疗机构" "安排绿色专用通道及时进行抢救治疗"
theorem rule_9905b1f4c055_17 (f : Key → Fact) :
    evaluate check_9905b1f4c055_17 f = .opposed ↔ Opposed check_9905b1f4c055_17 f :=
  opposed_iff _ _
example : probes check_9905b1f4c055_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十一条（节选）　见义勇为人员及其家属因见义勇为产生民事纠纷请求法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_9905b1f4c055_21 : Clause := .duty "见义勇为人员及其家属因见义勇为产生民事纠纷请求法律援助的" "法律援助机构" "及时提供援助"
theorem rule_9905b1f4c055_21 (f : Key → Fact) :
    evaluate check_9905b1f4c055_21 f = .opposed ↔ Opposed check_9905b1f4c055_21 f :=
  opposed_iff _ _
example : probes check_9905b1f4c055_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
