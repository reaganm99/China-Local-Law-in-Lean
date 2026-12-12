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

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第七条（节选）　供水、供电、供气、供热、通信、有线电视等专业运营单位应当依法对住宅小区内由其管理的设施设备消防安全负责，并定期进行检查和维护。
并列义务
-/
def check_7ea45063f623_7 : Clause := .both "供水、供电、供气、供热、通信、有线电视等专业运营单位" "依法对住宅小区内由其管理的设施设备消防安全负责" "定期进行检查和维护"
theorem rule_7ea45063f623_7 (f : Key → Fact) :
    evaluate check_7ea45063f623_7 f = .opposed ↔ Opposed check_7ea45063f623_7 f :=
  opposed_iff _ _
example : probes check_7ea45063f623_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十六条（节选）　历史文化名城、名镇、名村、街区保护规划涉及空间布局的，应当将其相关空间管控要求纳入同级国土空间规划。
条件义务
-/
def check_30d470be526d_16 : Clause := .duty "历史文化名城、名镇、名村、街区保护规划涉及空间布局的" "" "将其相关空间管控要求纳入同级国土空间规划"
theorem rule_30d470be526d_16 (f : Key → Fact) :
    evaluate check_30d470be526d_16 f = .opposed ↔ Opposed check_30d470be526d_16 f :=
  opposed_iff _ _
example : probes check_30d470be526d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十四条（节选）　发现古树名木疑似死亡的，日常养护责任人应当及时报告县级人民政府古树名木主管部门。
条件义务
-/
def check_5a1d8e80f35b_24 : Clause := .duty "发现古树名木疑似死亡的" "日常养护责任人" "及时报告县级人民政府古树名木主管部门"
theorem rule_5a1d8e80f35b_24 (f : Key → Fact) :
    evaluate check_5a1d8e80f35b_24 f = .opposed ↔ Opposed check_5a1d8e80f35b_24 f :=
  opposed_iff _ _
example : probes check_5a1d8e80f35b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_fa1053320658_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_fa1053320658_29 (f : Key → Fact) :
    evaluate check_fa1053320658_29 f = .opposed ↔ Opposed check_fa1053320658_29 f :=
  opposed_iff _ _
example : probes check_fa1053320658_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十四条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_fa1053320658_34 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_fa1053320658_34 (f : Key → Fact) :
    evaluate check_fa1053320658_34 f = .opposed ↔ Opposed check_fa1053320658_34 f :=
  opposed_iff _ _
example : probes check_fa1053320658_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_fa1053320658_67 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_fa1053320658_67 (f : Key → Fact) :
    evaluate check_fa1053320658_67 f = .opposed ↔ Opposed check_fa1053320658_67 f :=
  opposed_iff _ _
example : probes check_fa1053320658_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十一条（节选）　食品加工、餐饮服务、集体供餐等产生餐厨废弃物的单位和个人应当按照规定单独收集、存放餐厨废弃物，并委托依法取得相关许可的单位运至指定场所集中处置。
并列义务
-/
def check_46c7c08395e7_11 : Clause := .both "食品加工、餐饮服务、集体供餐等产生餐厨废弃物的单位和个人" "按照规定单独收集、存放餐厨废弃物" "委托依法取得相关许可的单位运至指定场所集中处置"
theorem rule_46c7c08395e7_11 (f : Key → Fact) :
    evaluate check_46c7c08395e7_11 f = .opposed ↔ Opposed check_46c7c08395e7_11 f :=
  opposed_iff _ _
example : probes check_46c7c08395e7_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十九条（节选）　因特殊情况确需变更的，应当依法按照有关规定和程序报原审批机关批准。
条件义务
-/
def check_46c7c08395e7_19 : Clause := .duty "因特殊情况确需变更的" "" "依法按照有关规定和程序报原审批机关批准"
theorem rule_46c7c08395e7_19 (f : Key → Fact) :
    evaluate check_46c7c08395e7_19 f = .opposed ↔ Opposed check_46c7c08395e7_19 f :=
  opposed_iff _ _
example : probes check_46c7c08395e7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十五条（节选）　市、县级人民政府跨区域处置生活垃圾的，应当向生活垃圾接纳地县级人民政府缴纳生活垃圾异地处置补偿费用。
条件义务
-/
def check_46c7c08395e7_25 : Clause := .duty "市、县级人民政府跨区域处置生活垃圾的" "" "向生活垃圾接纳地县级人民政府缴纳生活垃圾异地处置补偿费用"
theorem rule_46c7c08395e7_25 (f : Key → Fact) :
    evaluate check_46c7c08395e7_25 f = .opposed ↔ Opposed check_46c7c08395e7_25 f :=
  opposed_iff _ _
example : probes check_46c7c08395e7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第七条（节选）　城市市容和环境卫生行政主管部门应当设立举报电话、举报网络平台，并向社会公布。
并列义务
-/
def check_b29cbe1416e3_7 : Clause := .both "城市市容和环境卫生行政主管部门" "设立举报电话、举报网络平台" "向社会公布"
theorem rule_b29cbe1416e3_7 (f : Key → Fact) :
    evaluate check_b29cbe1416e3_7 f = .opposed ↔ Opposed check_b29cbe1416e3_7 f :=
  opposed_iff _ _
example : probes check_b29cbe1416e3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十四条（节选）　确需改变建筑物、构筑物的形式、色彩、材质等的，应当重新申请办理建设工程规划许可。
条件义务
-/
def check_b29cbe1416e3_14 : Clause := .duty "确需改变建筑物、构筑物的形式、色彩、材质等的" "" "重新申请办理建设工程规划许可"
theorem rule_b29cbe1416e3_14 (f : Key → Fact) :
    evaluate check_b29cbe1416e3_14 f = .opposed ↔ Opposed check_b29cbe1416e3_14 f :=
  opposed_iff _ _
example : probes check_b29cbe1416e3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十二条（节选）　确需临时堆放物料或搭建非永久性建筑物、构筑物及其他设施的，应当按照有关规定办理审批手续。
条件义务
-/
def check_b29cbe1416e3_22 : Clause := .duty "确需临时堆放物料或搭建非永久性建筑物、构筑物及其他设施的" "" "按照有关规定办理审批手续"
theorem rule_b29cbe1416e3_22 (f : Key → Fact) :
    evaluate check_b29cbe1416e3_22 f = .opposed ↔ Opposed check_b29cbe1416e3_22 f :=
  opposed_iff _ _
example : probes check_b29cbe1416e3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十一条（节选）　因特殊情况确需变更的，应当按照有关规定和程序报经原批准机关批准。
条件义务
-/
def check_b29cbe1416e3_31 : Clause := .duty "因特殊情况确需变更的" "" "按照有关规定和程序报经原批准机关批准"
theorem rule_b29cbe1416e3_31 (f : Key → Fact) :
    evaluate check_b29cbe1416e3_31 f = .opposed ↔ Opposed check_b29cbe1416e3_31 f :=
  opposed_iff _ _
example : probes check_b29cbe1416e3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_70730fdfe497_17 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_70730fdfe497_17 (f : Key → Fact) :
    evaluate check_70730fdfe497_17 f = .opposed ↔ Opposed check_70730fdfe497_17 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十八条（节选）　因工程建设需要临时使用城镇供水的，建设单位应当与供水单位签订临时供水合同。
条件义务
-/
def check_70730fdfe497_28 : Clause := .duty "因工程建设需要临时使用城镇供水的" "建设单位" "与供水单位签订临时供水合同"
theorem rule_70730fdfe497_28 (f : Key → Fact) :
    evaluate check_70730fdfe497_28 f = .opposed ↔ Opposed check_70730fdfe497_28 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三十五条（节选）　新建、改建、扩建建筑物对水压要求超过国家公共供水管网水压标准的，应当配套建设二次供水设施。
条件义务
-/
def check_70730fdfe497_35 : Clause := .duty "新建、改建、扩建建筑物对水压要求超过国家公共供水管网水压标准的" "" "配套建设二次供水设施"
theorem rule_70730fdfe497_35 (f : Key → Fact) :
    evaluate check_70730fdfe497_35 f = .opposed ↔ Opposed check_70730fdfe497_35 f :=
  opposed_iff _ _
example : probes check_70730fdfe497_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第十七条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_f05aa59b9a07_17 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_f05aa59b9a07_17 (f : Key → Fact) :
    evaluate check_f05aa59b9a07_17 f = .opposed ↔ Opposed check_f05aa59b9a07_17 f :=
  opposed_iff _ _
example : probes check_f05aa59b9a07_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第十二条（节选）　市人民政府工业和信息化行政主管部门应当会同国有资产、文化广电和旅游行政主管部门联合制定全市范围内工业遗产普查的具体办法，并组织实施。
并列义务
-/
def check_fe9b8ebaac3c_12 : Clause := .both "市人民政府工业和信息化行政主管部门" "会同国有资产、文化广电和旅游行政主管部门联合制定全市范围内工业遗产普查的具体办法" "组织实施"
theorem rule_fe9b8ebaac3c_12 (f : Key → Fact) :
    evaluate check_fe9b8ebaac3c_12 f = .opposed ↔ Opposed check_fe9b8ebaac3c_12 f :=
  opposed_iff _ _
example : probes check_fe9b8ebaac3c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第五条（节选）　市邮政管理部门应当对受委托组织实施行政处罚的行为进行监督，并对该行为的后果承担法律责任。
并列义务
-/
def check_34e1cbc683f0_5 : Clause := .both "市邮政管理部门" "对受委托组织实施行政处罚的行为进行监督" "对该行为的后果承担法律责任"
theorem rule_34e1cbc683f0_5 (f : Key → Fact) :
    evaluate check_34e1cbc683f0_5 f = .opposed ↔ Opposed check_34e1cbc683f0_5 f :=
  opposed_iff _ _
example : probes check_34e1cbc683f0_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十四条（节选）　集中许可政务服务机构与行业主管部门对职责划分有争议、无法达成一致意见的，应当报请同级人民政府决定。
条件义务
-/
def check_f181d0377f91_24 : Clause := .duty "集中许可政务服务机构与行业主管部门对职责划分有争议、无法达成一致意见的" "" "报请同级人民政府决定"
theorem rule_f181d0377f91_24 (f : Key → Fact) :
    evaluate check_f181d0377f91_24 f = .opposed ↔ Opposed check_f181d0377f91_24 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十九条（节选）　超过办理时间的，办理单位应当公开说明理由。
条件义务
-/
def check_f181d0377f91_39 : Clause := .duty "超过办理时间的" "办理单位" "公开说明理由"
theorem rule_f181d0377f91_39 (f : Key → Fact) :
    evaluate check_f181d0377f91_39 f = .opposed ↔ Opposed check_f181d0377f91_39 f :=
  opposed_iff _ _
example : probes check_f181d0377f91_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三十二条（节选）　未按要求封闭取水井的，市和有关县级人民政府水行政主管部门应当采取措施有序关闭。
条件义务
-/
def check_256c269c871b_32 : Clause := .duty "未按要求封闭取水井的" "市和有关县级人民政府水行政主管部门" "采取措施有序关闭"
theorem rule_256c269c871b_32 (f : Key → Fact) :
    evaluate check_256c269c871b_32 f = .opposed ↔ Opposed check_256c269c871b_32 f :=
  opposed_iff _ _
example : probes check_256c269c871b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第九条（节选）　公安机关准予许可的，应当将许可内容向社会公告。
条件义务
-/
def check_2e91f1077eee_9 : Clause := .duty "公安机关准予许可的" "" "将许可内容向社会公告"
theorem rule_2e91f1077eee_9 (f : Key → Fact) :
    evaluate check_2e91f1077eee_9 f = .opposed ↔ Opposed check_2e91f1077eee_9 f :=
  opposed_iff _ _
example : probes check_2e91f1077eee_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
