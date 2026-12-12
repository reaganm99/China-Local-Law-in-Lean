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

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第七条（节选）　接到检举、控告的有关部门和管理机构应当及时处理，并依法保护检举人、控告人的合法权益。
并列义务
-/
def check_b63c04058019_7 : Clause := .both "接到检举、控告的有关部门和管理机构" "及时处理" "依法保护检举人、控告人的合法权益"
theorem rule_b63c04058019_7 (f : Key → Fact) :
    evaluate check_b63c04058019_7 f = .opposed ↔ Opposed check_b63c04058019_7 f :=
  opposed_iff _ _
example : probes check_b63c04058019_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十四条（节选）　在噪声敏感建筑物集中区域施工作业的，应当优先使用低噪声施工工艺和设备。
条件义务
-/
def check_c131f019448e_14 : Clause := .duty "在噪声敏感建筑物集中区域施工作业的" "" "优先使用低噪声施工工艺和设备"
theorem rule_c131f019448e_14 (f : Key → Fact) :
    evaluate check_c131f019448e_14 f = .opposed ↔ Opposed check_c131f019448e_14 f :=
  opposed_iff _ _
example : probes check_c131f019448e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十七条（节选）　新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的，应当依法举行听证。
条件义务
-/
def check_9f0735402250_17 : Clause := .duty "新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的" "" "依法举行听证"
theorem rule_9f0735402250_17 (f : Key → Fact) :
    evaluate check_9f0735402250_17 f = .opposed ↔ Opposed check_9f0735402250_17 f :=
  opposed_iff _ _
example : probes check_9f0735402250_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十九条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_9f0735402250_19 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_9f0735402250_19 (f : Key → Fact) :
    evaluate check_9f0735402250_19 f = .opposed ↔ Opposed check_9f0735402250_19 f :=
  opposed_iff _ _
example : probes check_9f0735402250_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_9f0735402250_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_9f0735402250_29 (f : Key → Fact) :
    evaluate check_9f0735402250_29 f = .opposed ↔ Opposed check_9f0735402250_29 f :=
  opposed_iff _ _
example : probes check_9f0735402250_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十七条（节选）　对有关专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_9f0735402250_37 : Clause := .duty "对有关专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_9f0735402250_37 (f : Key → Fact) :
    evaluate check_9f0735402250_37 f = .opposed ↔ Opposed check_9f0735402250_37 f :=
  opposed_iff _ _
example : probes check_9f0735402250_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第四十七条（节选）　地方性法规被修改的，应当同时公布新的地方性法规文本。
条件义务
-/
def check_9f0735402250_47 : Clause := .duty "地方性法规被修改的" "" "同时公布新的地方性法规文本"
theorem rule_9f0735402250_47 (f : Key → Fact) :
    evaluate check_9f0735402250_47 f = .opposed ↔ Opposed check_9f0735402250_47 f :=
  opposed_iff _ _
example : probes check_9f0735402250_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十二条（节选）　设施出现污渍、腐蚀、陈旧、破损的，设置单位应当及时清洗、修复、拆除或者更换。
条件义务
-/
def check_f6dbdcda5567_12 : Clause := .duty "设施出现污渍、腐蚀、陈旧、破损的" "设置单位" "及时清洗、修复、拆除或者更换"
theorem rule_f6dbdcda5567_12 (f : Key → Fact) :
    evaluate check_f6dbdcda5567_12 f = .opposed ↔ Opposed check_f6dbdcda5567_12 f :=
  opposed_iff _ _
example : probes check_f6dbdcda5567_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第九条（节选）　因城市建设确需调整的，应当按照原批准程序办理。
条件义务
-/
def check_7d6264079e64_9 : Clause := .duty "因城市建设确需调整的" "" "按照原批准程序办理"
theorem rule_7d6264079e64_9 (f : Key → Fact) :
    evaluate check_7d6264079e64_9 f = .opposed ↔ Opposed check_7d6264079e64_9 f :=
  opposed_iff _ _
example : probes check_7d6264079e64_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第十五条（节选）　新建公共建筑及新建高架桥、人行天桥、大型市政设施和挡墙、棚架、边坡、围栏等具备立体绿化条件的，应当按照相关标准和技术规范实施立体绿化。
条件义务
-/
def check_7d6264079e64_15 : Clause := .duty "新建公共建筑及新建高架桥、人行天桥、大型市政设施和挡墙、棚架、边坡、围栏等具备立体绿化条件的" "" "按照相关标准和技术规范实施立体绿化"
theorem rule_7d6264079e64_15 (f : Key → Fact) :
    evaluate check_7d6264079e64_15 f = .opposed ↔ Opposed check_7d6264079e64_15 f :=
  opposed_iff _ _
example : probes check_7d6264079e64_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十三条（节选）　对不符合国土空间用途管制要求的，安宁河流域县级以上地方人民政府自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_bfeb50896226_13 : Clause := .ban "对不符合国土空间用途管制要求的" "安宁河流域县级以上地方人民政府自然资源主管部门" "办理规划许可"
theorem rule_bfeb50896226_13 (f : Key → Fact) :
    evaluate check_bfeb50896226_13 f = .opposed ↔ Opposed check_bfeb50896226_13 f :=
  opposed_iff _ _
example : probes check_bfeb50896226_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十五条（节选）　确需砍伐林木的，应当依法报县级以上地方人民政府林业和草原行政主管部门批准。
条件义务
-/
def check_c23d817f35af_15 : Clause := .duty "确需砍伐林木的" "" "依法报县级以上地方人民政府林业和草原行政主管部门批准"
theorem rule_c23d817f35af_15 (f : Key → Fact) :
    evaluate check_c23d817f35af_15 f = .opposed ↔ Opposed check_c23d817f35af_15 f :=
  opposed_iff _ _
example : probes check_c23d817f35af_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
