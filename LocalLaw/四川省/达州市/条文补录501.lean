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

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_3ff67212623f_48 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_3ff67212623f_48 (f : Key → Fact) :
    evaluate check_3ff67212623f_48 f = .opposed ↔ Opposed check_3ff67212623f_48 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第十六条（节选）　传统村落批准公布后，村落所在地县级人民政府住房城乡建设主管部门应当在一年内组织有资质的规划设计单位编制完成与国土空间规划、生态环境保护规划等相衔接的传统村落保护与利用规划。
阶段义务
-/
def check_d2db3588535e_16 : Clause := .duty "传统村落批准公布后" "村落所在地县级人民政府住房城乡建设主管部门" "在一年内组织有资质的规划设计单位编制完成与国土空间规划、生态环境保护规划等相衔接的传统村落保护与利用规划"
theorem rule_d2db3588535e_16 (f : Key → Fact) :
    evaluate check_d2db3588535e_16 f = .opposed ↔ Opposed check_d2db3588535e_16 f :=
  opposed_iff _ _
example : probes check_d2db3588535e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十六条（节选）　传统村落经批准后，市人民政府住房城乡建设主管部门应当会同有关部门对保护状况、保护与利用规划编制及实施情况进行定期检查和跟踪监督。
阶段义务
-/
def check_d2db3588535e_36 : Clause := .duty "传统村落经批准后" "市人民政府住房城乡建设主管部门" "会同有关部门对保护状况、保护与利用规划编制及实施情况进行定期检查和跟踪监督"
theorem rule_d2db3588535e_36 (f : Key → Fact) :
    evaluate check_d2db3588535e_36 f = .opposed ↔ Opposed check_d2db3588535e_36 f :=
  opposed_iff _ _
example : probes check_d2db3588535e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第六条（节选）　市、县级人民政府在组织编制和调整城市总体规划、土地利用总体规划时，应当统筹城市公共汽车客运发展布局和用地配置。
阶段义务
-/
def check_a1349aab887a_6 : Clause := .duty "市、县级人民政府在组织编制和调整城市总体规划、土地利用总体规划时" "" "统筹城市公共汽车客运发展布局和用地配置"
theorem rule_a1349aab887a_6 (f : Key → Fact) :
    evaluate check_a1349aab887a_6 f = .opposed ↔ Opposed check_a1349aab887a_6 f :=
  opposed_iff _ _
example : probes check_a1349aab887a_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十八条（节选）　业主委员会会议讨论研究业主共同决定事项时，应当邀请物业所在地街道办事处（乡镇人民政府）、居（村）民委员会以及监事委员会、业主代表列席。
阶段义务
-/
def check_098003c0081d_18 : Clause := .duty "业主委员会会议讨论研究业主共同决定事项时" "" "邀请物业所在地街道办事处（乡镇人民政府）、居（村）民委员会以及监事委员会、业主代表列席"
theorem rule_098003c0081d_18 (f : Key → Fact) :
    evaluate check_098003c0081d_18 f = .opposed ↔ Opposed check_098003c0081d_18 f :=
  opposed_iff _ _
example : probes check_098003c0081d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十三条（节选）　市、县级人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化体育和旅游等专项规划时，应当体现红色文化遗存保护利用的要求。
阶段义务
-/
def check_79bd50ab3973_13 : Clause := .duty "市、县级人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化体育和旅游等专项规划时" "" "体现红色文化遗存保护利用的要求"
theorem rule_79bd50ab3973_13 (f : Key → Fact) :
    evaluate check_79bd50ab3973_13 f = .opposed ↔ Opposed check_79bd50ab3973_13 f :=
  opposed_iff _ _
example : probes check_79bd50ab3973_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第三十三条（节选）　供水主管部门接到报告后，应当立即向县级人民政府报告并通报生态环境、卫生健康、水行政等部门。
阶段义务
-/
def check_2e4ec1da35e5_33 : Clause := .duty "供水主管部门接到报告后" "" "立即向县级人民政府报告并通报生态环境、卫生健康、水行政等部门"
theorem rule_2e4ec1da35e5_33 (f : Key → Fact) :
    evaluate check_2e4ec1da35e5_33 f = .opposed ↔ Opposed check_2e4ec1da35e5_33 f :=
  opposed_iff _ _
example : probes check_2e4ec1da35e5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
