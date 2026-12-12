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

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第十一条（节选）　利用古城、古镇、传统村落等资源开发旅游项目的，应当保护其传统格局、历史风貌和文化特色。
条件义务
-/
def check_285f6b16bec4_11 : Clause := .duty "利用古城、古镇、传统村落等资源开发旅游项目的" "" "保护其传统格局、历史风貌和文化特色"
theorem rule_285f6b16bec4_11 (f : Key → Fact) :
    evaluate check_285f6b16bec4_11 f = .opposed ↔ Opposed check_285f6b16bec4_11 f :=
  opposed_iff _ _
example : probes check_285f6b16bec4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第二十三条（节选）　对不符合无障碍设施工程建设标准的，应当进行无障碍设施改造。
条件义务
-/
def check_285f6b16bec4_23 : Clause := .duty "对不符合无障碍设施工程建设标准的" "" "进行无障碍设施改造"
theorem rule_285f6b16bec4_23 (f : Key → Fact) :
    evaluate check_285f6b16bec4_23 f = .opposed ↔ Opposed check_285f6b16bec4_23 f :=
  opposed_iff _ _
example : probes check_285f6b16bec4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十九条（节选）　利用亚鲁王非物质文化遗产资源拍摄影视作品或者举办非营业性大型演艺活动的，应当报县级以上人民政府非物质文化遗产主管部门备案。
条件义务
-/
def check_4ffdf117a502_29 : Clause := .duty "利用亚鲁王非物质文化遗产资源拍摄影视作品或者举办非营业性大型演艺活动的" "" "报县级以上人民政府非物质文化遗产主管部门备案"
theorem rule_4ffdf117a502_29 (f : Key → Fact) :
    evaluate check_4ffdf117a502_29 f = .opposed ↔ Opposed check_4ffdf117a502_29 f :=
  opposed_iff _ _
example : probes check_4ffdf117a502_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f014f29b09b3_28 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f014f29b09b3_28 (f : Key → Fact) :
    evaluate check_f014f29b09b3_28 f = .opposed ↔ Opposed check_f014f29b09b3_28 f :=
  opposed_iff _ _
example : probes check_f014f29b09b3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十二条（节选）　专门委员会之间对法规草案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_f014f29b09b3_32 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_f014f29b09b3_32 (f : Key → Fact) :
    evaluate check_f014f29b09b3_32 f = .opposed ↔ Opposed check_f014f29b09b3_32 f :=
  opposed_iff _ _
example : probes check_f014f29b09b3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_f014f29b09b3_49 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_f014f29b09b3_49 (f : Key → Fact) :
    evaluate check_f014f29b09b3_49 f = .opposed ↔ Opposed check_f014f29b09b3_49 f :=
  opposed_iff _ _
example : probes check_f014f29b09b3_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十七条（节选）　因树木生长影响管线安全需要修剪的，养护管理责任人应当配合管线权属单位进行修剪。
条件义务
-/
def check_f5f96acfdd47_27 : Clause := .duty "因树木生长影响管线安全需要修剪的" "养护管理责任人" "配合管线权属单位进行修剪"
theorem rule_f5f96acfdd47_27 (f : Key → Fact) :
    evaluate check_f5f96acfdd47_27 f = .opposed ↔ Opposed check_f5f96acfdd47_27 f :=
  opposed_iff _ _
example : probes check_f5f96acfdd47_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第三十六条（节选）　因国家和省重大公用设施和城镇绿地建设需要开发的，人民政府应当按重大事项行政决策程序依法进行决策后实施。
条件义务
-/
def check_f5f96acfdd47_36 : Clause := .duty "因国家和省重大公用设施和城镇绿地建设需要开发的" "人民政府" "按重大事项行政决策程序依法进行决策后实施"
theorem rule_f5f96acfdd47_36 (f : Key → Fact) :
    evaluate check_f5f96acfdd47_36 f = .opposed ↔ Opposed check_f5f96acfdd47_36 f :=
  opposed_iff _ _
example : probes check_f5f96acfdd47_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十条（节选）　确需修改的，应当按照原编制审批程序报批。
条件义务
-/
def check_e20c5a812fd7_10 : Clause := .duty "确需修改的" "" "按照原编制审批程序报批"
theorem rule_e20c5a812fd7_10 (f : Key → Fact) :
    evaluate check_e20c5a812fd7_10 f = .opposed ↔ Opposed check_e20c5a812fd7_10 f :=
  opposed_iff _ _
example : probes check_e20c5a812fd7_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十三条（节选）　涉及农用地转为建设用地的，应当先行办理农用地转用审批手续。
条件义务
-/
def check_e20c5a812fd7_13 : Clause := .duty "涉及农用地转为建设用地的" "" "先行办理农用地转用审批手续"
theorem rule_e20c5a812fd7_13 (f : Key → Fact) :
    evaluate check_e20c5a812fd7_13 f = .opposed ↔ Opposed check_e20c5a812fd7_13 f :=
  opposed_iff _ _
example : probes check_e20c5a812fd7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第十七条（节选）　审查不符合海绵城市建设技术标准的，不得出具施工图审查合格证书。
条件禁止
-/
def check_71817b51683f_17 : Clause := .ban "审查不符合海绵城市建设技术标准的" "" "出具施工图审查合格证书"
theorem rule_71817b51683f_17 (f : Key → Fact) :
    evaluate check_71817b51683f_17 f = .opposed ↔ Opposed check_71817b51683f_17 f :=
  opposed_iff _ _
example : probes check_71817b51683f_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第二十六条（节选）　景区经营者应当利用数字技术引导旅游者方便快捷进入景区，并依法保护旅游者个人信息安全。
并列义务
-/
def check_e8b59fe22a8a_26 : Clause := .both "景区经营者" "利用数字技术引导旅游者方便快捷进入景区" "依法保护旅游者个人信息安全"
theorem rule_e8b59fe22a8a_26 (f : Key → Fact) :
    evaluate check_e8b59fe22a8a_26 f = .opposed ↔ Opposed check_e8b59fe22a8a_26 f :=
  opposed_iff _ _
example : probes check_e8b59fe22a8a_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
