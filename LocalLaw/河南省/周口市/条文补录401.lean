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

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第四条（节选）　市、县（市）、区人民政府应当将公园事业发展纳入国民经济和社会发展规划，并将政府投资建设和管理的公园所需经费列入本级财政预算。
并列义务
-/
def check_e469d20e0ef2_4 : Clause := .both "市、县（市）、区人民政府" "将公园事业发展纳入国民经济和社会发展规划" "将政府投资建设和管理的公园所需经费列入本级财政预算"
theorem rule_e469d20e0ef2_4 (f : Key → Fact) :
    evaluate check_e469d20e0ef2_4 f = .opposed ↔ Opposed check_e469d20e0ef2_4 f :=
  opposed_iff _ _
example : probes check_e469d20e0ef2_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十五条（节选）　出现损坏或者缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_36b59f62c8a6_25 : Clause := .duty "出现损坏或者缺株、枯死的" "" "及时补植、更换"
theorem rule_36b59f62c8a6_25 (f : Key → Fact) :
    evaluate check_36b59f62c8a6_25 f = .opposed ↔ Opposed check_36b59f62c8a6_25 f :=
  opposed_iff _ _
example : probes check_36b59f62c8a6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十五条（节选）　携犬出户的，应当束犬链牵引。
条件义务
-/
def check_36b59f62c8a6_35 : Clause := .duty "携犬出户的" "" "束犬链牵引"
theorem rule_36b59f62c8a6_35 (f : Key → Fact) :
    evaluate check_36b59f62c8a6_35 f = .opposed ↔ Opposed check_36b59f62c8a6_35 f :=
  opposed_iff _ _
example : probes check_36b59f62c8a6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第九条（节选）　确需改变的，应当按照原批准程序审批和备案。
条件义务
-/
def check_c638dae2c9b7_9 : Clause := .duty "确需改变的" "" "按照原批准程序审批和备案"
theorem rule_c638dae2c9b7_9 (f : Key → Fact) :
    evaluate check_c638dae2c9b7_9 f = .opposed ↔ Opposed check_c638dae2c9b7_9 f :=
  opposed_iff _ _
example : probes check_c638dae2c9b7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十七条（节选）　因季节原因不能同步建设和验收的，应当在主体工程竣工后六个月内完成。
条件义务
-/
def check_c638dae2c9b7_17 : Clause := .duty "因季节原因不能同步建设和验收的" "" "在主体工程竣工后六个月内完成"
theorem rule_c638dae2c9b7_17 (f : Key → Fact) :
    evaluate check_c638dae2c9b7_17 f = .opposed ↔ Opposed check_c638dae2c9b7_17 f :=
  opposed_iff _ _
example : probes check_c638dae2c9b7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十四条（节选）　已经种植的，应当逐步改良或者更替。
条件义务
-/
def check_c638dae2c9b7_24 : Clause := .duty "已经种植的" "" "逐步改良或者更替"
theorem rule_c638dae2c9b7_24 (f : Key → Fact) :
    evaluate check_c638dae2c9b7_24 f = .opposed ↔ Opposed check_c638dae2c9b7_24 f :=
  opposed_iff _ _
example : probes check_c638dae2c9b7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十四条（节选）　市、县（市、区）人民政府应当每年向同级人民代表大会常务委员会报告大气污染防治工作情况，并向社会公开。
并列义务
-/
def check_d287388a737c_14 : Clause := .both "市、县（市、区）人民政府" "每年向同级人民代表大会常务委员会报告大气污染防治工作情况" "向社会公开"
theorem rule_d287388a737c_14 (f : Key → Fact) :
    evaluate check_d287388a737c_14 f = .opposed ↔ Opposed check_d287388a737c_14 f :=
  opposed_iff _ _
example : probes check_d287388a737c_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_d287388a737c_20 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_d287388a737c_20 (f : Key → Fact) :
    evaluate check_d287388a737c_20 f = .opposed ↔ Opposed check_d287388a737c_20 f :=
  opposed_iff _ _
example : probes check_d287388a737c_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十二条（节选）　超标排放且经维修或者采用污染控制技术后仍不达标的，应当强制报废。
条件义务
-/
def check_d287388a737c_22 : Clause := .duty "超标排放且经维修或者采用污染控制技术后仍不达标的" "" "强制报废"
theorem rule_d287388a737c_22 (f : Key → Fact) :
    evaluate check_d287388a737c_22 f = .opposed ↔ Opposed check_d287388a737c_22 f :=
  opposed_iff _ _
example : probes check_d287388a737c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十一条（节选）　因保护和管理确需调整或者变更规划的，应当按照原审批程序审批。
条件义务
-/
def check_9205a9b4e796_11 : Clause := .duty "因保护和管理确需调整或者变更规划的" "" "按照原审批程序审批"
theorem rule_9205a9b4e796_11 (f : Key → Fact) :
    evaluate check_9205a9b4e796_11 f = .opposed ↔ Opposed check_9205a9b4e796_11 f :=
  opposed_iff _ _
example : probes check_9205a9b4e796_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十条（节选）　确需采集植物物种、标本、植物繁殖材料和其他副产品的，应当依法按照批准的种类、数量、地点、期限、范围采集。
条件义务
-/
def check_9205a9b4e796_20 : Clause := .duty "确需采集植物物种、标本、植物繁殖材料和其他副产品的" "" "依法按照批准的种类、数量、地点、期限、范围采集"
theorem rule_9205a9b4e796_20 (f : Key → Fact) :
    evaluate check_9205a9b4e796_20 f = .opposed ↔ Opposed check_9205a9b4e796_20 f :=
  opposed_iff _ _
example : probes check_9205a9b4e796_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十九条（节选）　新建、改建、扩建跨越、穿越航道的桥梁、隧道、管道、缆线等建筑物、构筑物的，应当符合航道发展规划技术等级对通航净高、净宽、埋设深度等航道通航条件的要求。
条件义务
-/
def check_d8893af754f2_19 : Clause := .duty "新建、改建、扩建跨越、穿越航道的桥梁、隧道、管道、缆线等建筑物、构筑物的" "" "符合航道发展规划技术等级对通航净高、净宽、埋设深度等航道通航条件的要求"
theorem rule_d8893af754f2_19 (f : Key → Fact) :
    evaluate check_d8893af754f2_19 f = .opposed ↔ Opposed check_d8893af754f2_19 f :=
  opposed_iff _ _
example : probes check_d8893af754f2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第二十一条（节选）　因工程建设或者其他施工活动损坏航道设施或者其他设施的，建设单位应当及时予以修复或者依法赔偿。
条件义务
-/
def check_d8893af754f2_21 : Clause := .duty "因工程建设或者其他施工活动损坏航道设施或者其他设施的" "建设单位" "及时予以修复或者依法赔偿"
theorem rule_d8893af754f2_21 (f : Key → Fact) :
    evaluate check_d8893af754f2_21 f = .opposed ↔ Opposed check_d8893af754f2_21 f :=
  opposed_iff _ _
example : probes check_d8893af754f2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立渡口、渡船、渡运安全检查制度，并组织落实。
并列义务
-/
def check_d8893af754f2_41 : Clause := .both "市、县（市、区）人民政府" "建立渡口、渡船、渡运安全检查制度" "组织落实"
theorem rule_d8893af754f2_41 (f : Key → Fact) :
    evaluate check_d8893af754f2_41 f = .opposed ↔ Opposed check_d8893af754f2_41 f :=
  opposed_iff _ _
example : probes check_d8893af754f2_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第八条（节选）　确需调整或者终止的，应当按照规定报批、备案。
条件义务
-/
def check_04415d1bb956_8 : Clause := .duty "确需调整或者终止的" "" "按照规定报批、备案"
theorem rule_04415d1bb956_8 (f : Key → Fact) :
    evaluate check_04415d1bb956_8 f = .opposed ↔ Opposed check_04415d1bb956_8 f :=
  opposed_iff _ _
example : probes check_04415d1bb956_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
