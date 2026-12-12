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

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第十条（节选）　编制绿美地图时，应当征求村民意见。
阶段义务
-/
def check_2e46446fe4ad_10 : Clause := .duty "编制绿美地图时" "" "征求村民意见"
theorem rule_2e46446fe4ad_10 (f : Key → Fact) :
    evaluate check_2e46446fe4ad_10 f = .opposed ↔ Opposed check_2e46446fe4ad_10 f :=
  opposed_iff _ _
example : probes check_2e46446fe4ad_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十九条（节选）　在政府采购、招标投标活动中，采购人、招标人应当查询供应商、投标人的信用记录。
阶段义务
-/
def check_80f3ed62bca2_19 : Clause := .duty "在政府采购、招标投标活动中" "采购人、招标人" "查询供应商、投标人的信用记录"
theorem rule_80f3ed62bca2_19 (f : Key → Fact) :
    evaluate check_80f3ed62bca2_19 f = .opposed ↔ Opposed check_80f3ed62bca2_19 f :=
  opposed_iff _ _
example : probes check_80f3ed62bca2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十五条（节选）　立法建议项目列入常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_689b32c685c6_15 : Clause := .duty "立法建议项目列入常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_689b32c685c6_15 (f : Key → Fact) :
    evaluate check_689b32c685c6_15 f = .opposed ↔ Opposed check_689b32c685c6_15 f :=
  opposed_iff _ _
example : probes check_689b32c685c6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十七条（节选）　市容和环境卫生主管部门或者镇人民政府、街道办事处接到报告后，应当及时依法处理。
阶段义务
-/
def check_6bcbf1f710e4_27 : Clause := .duty "市容和环境卫生主管部门或者镇人民政府、街道办事处接到报告后" "" "及时依法处理"
theorem rule_6bcbf1f710e4_27 (f : Key → Fact) :
    evaluate check_6bcbf1f710e4_27 f = .opposed ↔ Opposed check_6bcbf1f710e4_27 f :=
  opposed_iff _ _
example : probes check_6bcbf1f710e4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第十一条（节选）　自然资源、住房城乡建设主管部门审批老旧小区改造设计方案、初步设计时，应当将建设三线的有关规划设计和预留安装条件作为审查的重要内容。
阶段义务
-/
def check_7ff37d4643af_11 : Clause := .duty "自然资源、住房城乡建设主管部门审批老旧小区改造设计方案、初步设计时" "" "将建设三线的有关规划设计和预留安装条件作为审查的重要内容"
theorem rule_7ff37d4643af_11 (f : Key → Fact) :
    evaluate check_7ff37d4643af_11 f = .opposed ↔ Opposed check_7ff37d4643af_11 f :=
  opposed_iff _ _
example : probes check_7ff37d4643af_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第十五条（节选）　任务完成后，应当及时拆除。
阶段义务
-/
def check_7ff37d4643af_15 : Clause := .duty "任务完成后" "" "及时拆除"
theorem rule_7ff37d4643af_15 (f : Key → Fact) :
    evaluate check_7ff37d4643af_15 f = .opposed ↔ Opposed check_7ff37d4643af_15 f :=
  opposed_iff _ _
example : probes check_7ff37d4643af_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十八条（节选）　主要节假日、重大活动期间，文化和旅游主管部门应当会同发展改革、市场监督管理等有关部门按日发布餐饮、住宿、交通、景区门票等文化旅游价格相关信息。
阶段义务
-/
def check_fb670b6773b9_38 : Clause := .duty "主要节假日、重大活动期间" "文化和旅游主管部门" "会同发展改革、市场监督管理等有关部门按日发布餐饮、住宿、交通、景区门票等文化旅游价格相关信息"
theorem rule_fb670b6773b9_38 (f : Key → Fact) :
    evaluate check_fb670b6773b9_38 f = .opposed ↔ Opposed check_fb670b6773b9_38 f :=
  opposed_iff _ _
example : probes check_fb670b6773b9_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十二条（节选）　有关部门在制定有关政策时，应当将文明行为记录作为优惠、奖励的重要参考。
阶段义务
-/
def check_91b5f1221b2f_32 : Clause := .duty "有关部门在制定有关政策时" "" "将文明行为记录作为优惠、奖励的重要参考"
theorem rule_91b5f1221b2f_32 (f : Key → Fact) :
    evaluate check_91b5f1221b2f_32 f = .opposed ↔ Opposed check_91b5f1221b2f_32 f :=
  opposed_iff _ _
example : probes check_91b5f1221b2f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十五条（节选）　在编制保护规划、划定保护范围时，应当征求所有人、其他利害关系人和社会公众的意见。
阶段义务
-/
def check_af3e5da15d36_15 : Clause := .duty "在编制保护规划、划定保护范围时" "" "征求所有人、其他利害关系人和社会公众的意见"
theorem rule_af3e5da15d36_15 (f : Key → Fact) :
    evaluate check_af3e5da15d36_15 f = .opposed ↔ Opposed check_af3e5da15d36_15 f :=
  opposed_iff _ _
example : probes check_af3e5da15d36_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十九条（节选）　民政、自然资源、交通运输、旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时，应当包含红色资源相关内容。
阶段义务
-/
def check_af3e5da15d36_29 : Clause := .duty "民政、自然资源、交通运输、旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时" "" "包含红色资源相关内容"
theorem rule_af3e5da15d36_29 (f : Key → Fact) :
    evaluate check_af3e5da15d36_29 f = .opposed ↔ Opposed check_af3e5da15d36_29 f :=
  opposed_iff _ _
example : probes check_af3e5da15d36_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
