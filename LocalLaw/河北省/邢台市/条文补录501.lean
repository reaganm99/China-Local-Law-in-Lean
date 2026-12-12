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

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十一条（节选）　收到有关申请或者推荐后，相关行业主管部门应当进行初审。
阶段义务
-/
def check_30d470be526d_11 : Clause := .duty "收到有关申请或者推荐后" "相关行业主管部门" "进行初审"
theorem rule_30d470be526d_11 (f : Key → Fact) :
    evaluate check_30d470be526d_11 f = .opposed ↔ Opposed check_30d470be526d_11 f :=
  opposed_iff _ _
example : probes check_30d470be526d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十四条（节选）　历史文化名城批准公布后，市人民政府应当依法组织编制历史文化名城保护规划。
阶段义务
-/
def check_30d470be526d_14 : Clause := .duty "历史文化名城批准公布后" "市人民政府" "依法组织编制历史文化名城保护规划"
theorem rule_30d470be526d_14 (f : Key → Fact) :
    evaluate check_30d470be526d_14 f = .opposed ↔ Opposed check_30d470be526d_14 f :=
  opposed_iff _ _
example : probes check_30d470be526d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十条（节选）　市、县级人民政府古树名木主管部门收到相关信息后，应当及时组织调查。
阶段义务
-/
def check_5a1d8e80f35b_10 : Clause := .duty "市、县级人民政府古树名木主管部门收到相关信息后" "" "及时组织调查"
theorem rule_5a1d8e80f35b_10 (f : Key → Fact) :
    evaluate check_5a1d8e80f35b_10 f = .opposed ↔ Opposed check_5a1d8e80f35b_10 f :=
  opposed_iff _ _
example : probes check_5a1d8e80f35b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六条（节选）　立法计划确定后，应当报省人民代表大会常务委员会。
阶段义务
-/
def check_fa1053320658_6 : Clause := .duty "立法计划确定后" "" "报省人民代表大会常务委员会"
theorem rule_fa1053320658_6 (f : Key → Fact) :
    evaluate check_fa1053320658_6 f = .opposed ↔ Opposed check_fa1053320658_6 f :=
  opposed_iff _ _
example : probes check_fa1053320658_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fa1053320658_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fa1053320658_35 (f : Key → Fact) :
    evaluate check_fa1053320658_35 f = .opposed ↔ Opposed check_fa1053320658_35 f :=
  opposed_iff _ _
example : probes check_fa1053320658_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第三十条（节选）　任何单位和个人发现供热安全事故或者安全隐患后，应当立即向供热单位或者供热行政主管部门报告。
阶段义务
-/
def check_80c65d310abd_30 : Clause := .duty "任何单位和个人发现供热安全事故或者安全隐患后" "" "立即向供热单位或者供热行政主管部门报告"
theorem rule_80c65d310abd_30 (f : Key → Fact) :
    evaluate check_80c65d310abd_30 f = .opposed ↔ Opposed check_80c65d310abd_30 f :=
  opposed_iff _ _
example : probes check_80c65d310abd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三十七条（节选）　新建、既有二次供水设施工程建设、改造竣工后，应当邀请城镇供水主管部门、卫生健康部门和城镇公共供水单位参与验收。
阶段义务
-/
def check_70730fdfe497_37 : Clause := .duty "新建、既有二次供水设施工程建设、改造竣工后" "" "邀请城镇供水主管部门、卫生健康部门和城镇公共供水单位参与验收"
theorem rule_70730fdfe497_37 (f : Key → Fact) :
    evaluate check_70730fdfe497_37 f = .opposed ↔ Opposed check_70730fdfe497_37 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十一条（节选）　任何单位和个人发现供水安全事故或者安全隐患后，应当立即向供水单位或者城镇供水、卫生健康等主管部门报告。
阶段义务
-/
def check_70730fdfe497_41 : Clause := .duty "任何单位和个人发现供水安全事故或者安全隐患后" "" "立即向供水单位或者城镇供水、卫生健康等主管部门报告"
theorem rule_70730fdfe497_41 (f : Key → Fact) :
    evaluate check_70730fdfe497_41 f = .opposed ↔ Opposed check_70730fdfe497_41 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十四条（节选）　采取应急供水措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_70730fdfe497_44 : Clause := .duty "采取应急供水措施时" "" "优先保障居民生活用水"
theorem rule_70730fdfe497_44 (f : Key → Fact) :
    evaluate check_70730fdfe497_44 f = .opposed ↔ Opposed check_70730fdfe497_44 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十一条（节选）　医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时，应当对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导。
阶段义务
-/
def check_bae0cf870a55_41 : Clause := .duty "医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时" "" "对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导"
theorem rule_bae0cf870a55_41 (f : Key → Fact) :
    evaluate check_bae0cf870a55_41 f = .opposed ↔ Opposed check_bae0cf870a55_41 f :=
  opposed_iff _ _
example : probes check_bae0cf870a55_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第十三条（节选）　在本市具有重要历史价值的企业实施搬迁改造、破产清算前，市、县级人民政府应当对其原有工业遗存的价值进行调查和评估。
阶段义务
-/
def check_fe9b8ebaac3c_13 : Clause := .duty "在本市具有重要历史价值的企业实施搬迁改造、破产清算前" "市、县级人民政府" "对其原有工业遗存的价值进行调查和评估"
theorem rule_fe9b8ebaac3c_13 (f : Key → Fact) :
    evaluate check_fe9b8ebaac3c_13 f = .opposed ↔ Opposed check_fe9b8ebaac3c_13 f :=
  opposed_iff _ _
example : probes check_fe9b8ebaac3c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十九条（节选）　在发生危及工业遗产安全的突发事件、自然灾害等情况时，市、县级人民政府和工业遗产保护责任人应当及时采取相应处置措施。
阶段义务
-/
def check_fe9b8ebaac3c_29 : Clause := .duty "在发生危及工业遗产安全的突发事件、自然灾害等情况时" "市、县级人民政府和工业遗产保护责任人" "及时采取相应处置措施"
theorem rule_fe9b8ebaac3c_29 (f : Key → Fact) :
    evaluate check_fe9b8ebaac3c_29 f = .opposed ↔ Opposed check_fe9b8ebaac3c_29 f :=
  opposed_iff _ _
example : probes check_fe9b8ebaac3c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十七条（节选）　申请人在线下办理业务时，不得强制要求其先到线上预约或者在线提交申请材料。
阶段禁止
-/
def check_f181d0377f91_17 : Clause := .ban "申请人在线下办理业务时" "" "强制要求其先到线上预约或者在线提交申请材料"
theorem rule_f181d0377f91_17 (f : Key → Fact) :
    evaluate check_f181d0377f91_17 f = .opposed ↔ Opposed check_f181d0377f91_17 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十五条（节选）　集中许可政务服务机构行使行政许可职权时，应当统一使用行政审批专用印章（含电子印章）。
阶段义务
-/
def check_f181d0377f91_25 : Clause := .duty "集中许可政务服务机构行使行政许可职权时" "" "统一使用行政审批专用印章（含电子印章）"
theorem rule_f181d0377f91_25 (f : Key → Fact) :
    evaluate check_f181d0377f91_25 f = .opposed ↔ Opposed check_f181d0377f91_25 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十八条（节选）　行业主管部门接收到行政许可信息后，应当依法履行事中事后监管责任。
阶段义务
-/
def check_f181d0377f91_28 : Clause := .duty "行业主管部门接收到行政许可信息后" "" "依法履行事中事后监管责任"
theorem rule_f181d0377f91_28 (f : Key → Fact) :
    evaluate check_f181d0377f91_28 f = .opposed ↔ Opposed check_f181d0377f91_28 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十九条（节选）　行业主管部门在事中事后监督管理过程中，应当将与行政许可有关的行政检查、行政处罚等监管信息与集中许可政务服务机构同步共享。
阶段义务
-/
def check_f181d0377f91_29 : Clause := .duty "行业主管部门在事中事后监督管理过程中" "" "将与行政许可有关的行政检查、行政处罚等监管信息与集中许可政务服务机构同步共享"
theorem rule_f181d0377f91_29 (f : Key → Fact) :
    evaluate check_f181d0377f91_29 f = .opposed ↔ Opposed check_f181d0377f91_29 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第十二条（节选）　经批准的规划需要修改时，必须按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_256c269c871b_12 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_256c269c871b_12 (f : Key → Fact) :
    evaluate check_256c269c871b_12 f = .opposed ↔ Opposed check_256c269c871b_12 f :=
  opposed_iff _ _
example : probes check_256c269c871b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
