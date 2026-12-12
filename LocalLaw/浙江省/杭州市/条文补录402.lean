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

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第八条（节选）　杭州市人民政府应当组织有关部门定期对风景区的保护和管理情况进行检查，并向市人大常委会报告。
并列义务
-/
def check_c7039608f55f_8 : Clause := .both "杭州市人民政府" "组织有关部门定期对风景区的保护和管理情况进行检查" "向市人大常委会报告"
theorem rule_c7039608f55f_8 (f : Key → Fact) :
    evaluate check_c7039608f55f_8 f = .opposed ↔ Opposed check_c7039608f55f_8 f :=
  opposed_iff _ _
example : probes check_c7039608f55f_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十三条（节选）　确需对风景区规划的内容进行调整或变更的，应当按原审批程序重新报批。
条件义务
-/
def check_c7039608f55f_13 : Clause := .duty "确需对风景区规划的内容进行调整或变更的" "" "按原审批程序重新报批"
theorem rule_c7039608f55f_13 (f : Key → Fact) :
    evaluate check_c7039608f55f_13 f = .opposed ↔ Opposed check_c7039608f55f_13 f :=
  opposed_iff _ _
example : probes check_c7039608f55f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十一条（节选）　因必要的林相改造、抚育更新及景点建设等确需砍伐、移植、修剪树木的，应当经风景区管委会批准。
条件义务
-/
def check_c7039608f55f_21 : Clause := .duty "因必要的林相改造、抚育更新及景点建设等确需砍伐、移植、修剪树木的" "" "经风景区管委会批准"
theorem rule_c7039608f55f_21 (f : Key → Fact) :
    evaluate check_c7039608f55f_21 f = .opposed ↔ Opposed check_c7039608f55f_21 f :=
  opposed_iff _ _
example : probes check_c7039608f55f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十四条（节选）　建设项目占地总面积或者建筑总面积超过三千平方米的，市人民政府应当提请市人民代表大会常务委员会审议决定。
条件义务
-/
def check_4a4ad3f009f2_14 : Clause := .duty "建设项目占地总面积或者建筑总面积超过三千平方米的" "市人民政府" "提请市人民代表大会常务委员会审议决定"
theorem rule_4a4ad3f009f2_14 (f : Key → Fact) :
    evaluate check_4a4ad3f009f2_14 f = .opposed ↔ Opposed check_4a4ad3f009f2_14 f :=
  opposed_iff _ _
example : probes check_4a4ad3f009f2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十六条（节选）　确需在湿地公园内采集植物、植物繁殖材料和其他林副产品的，应当遵守湿地公园的管理规定。
条件义务
-/
def check_4a4ad3f009f2_26 : Clause := .duty "确需在湿地公园内采集植物、植物繁殖材料和其他林副产品的" "" "遵守湿地公园的管理规定"
theorem rule_4a4ad3f009f2_26 (f : Key → Fact) :
    evaluate check_4a4ad3f009f2_26 f = .opposed ↔ Opposed check_4a4ad3f009f2_26 f :=
  opposed_iff _ _
example : probes check_4a4ad3f009f2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第三十七条（节选）　在湿地公园内开展科学调查、研究观测、科普教育等教学科研活动的，应当遵守湿地公园的管理规定。
条件义务
-/
def check_4a4ad3f009f2_37 : Clause := .duty "在湿地公园内开展科学调查、研究观测、科普教育等教学科研活动的" "" "遵守湿地公园的管理规定"
theorem rule_4a4ad3f009f2_37 (f : Key → Fact) :
    evaluate check_4a4ad3f009f2_37 f = .opposed ↔ Opposed check_4a4ad3f009f2_37 f :=
  opposed_iff _ _
example : probes check_4a4ad3f009f2_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第五条（节选）　钱塘新区管委会和萧山区等相关区、县（市）人民政府应当建立沟通、协调工作机制，并就相关重大事项向市人民政府报告。
并列义务
-/
def check_00a0a3d1088b_5 : Clause := .both "钱塘新区管委会和萧山区等相关区、县（市）人民政府" "建立沟通、协调工作机制" "就相关重大事项向市人民政府报告"
theorem rule_00a0a3d1088b_5 (f : Key → Fact) :
    evaluate check_00a0a3d1088b_5 f = .opposed ↔ Opposed check_00a0a3d1088b_5 f :=
  opposed_iff _ _
example : probes check_00a0a3d1088b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第八条（节选）　市和区、县（市）人民政府应当对依法赋予高新区管委会行使的市级、县级经济管理权限的具体项目实行清单管理、动态调整，并向社会公布。
并列义务
-/
def check_d85438399aa2_8 : Clause := .both "市和区、县（市）人民政府" "对依法赋予高新区管委会行使的市级、县级经济管理权限的具体项目实行清单管理、动态调整" "向社会公布"
theorem rule_d85438399aa2_8 (f : Key → Fact) :
    evaluate check_d85438399aa2_8 f = .opposed ↔ Opposed check_d85438399aa2_8 f :=
  opposed_iff _ _
example : probes check_d85438399aa2_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
