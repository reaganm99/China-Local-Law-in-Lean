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

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十五条（节选）　未经许可，任何单位和个人不得取用地热水。
批准或同意等前提
-/
def check_399ec06182be_15 : Clause := .ban "未经许可" "任何单位和个人" "取用地热水"
theorem rule_399ec06182be_15 (f : Key → Fact) :
    evaluate check_399ec06182be_15 f = .opposed ↔ Opposed check_399ec06182be_15 f :=
  opposed_iff _ _
example : probes check_399ec06182be_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十三条（节选）　住房城乡建设部门在编制给水、排水专项规划时，应当同步安排再生水、雨水利用设施建设。
阶段义务
-/
def check_399ec06182be_23 : Clause := .duty "住房城乡建设部门在编制给水、排水专项规划时" "" "同步安排再生水、雨水利用设施建设"
theorem rule_399ec06182be_23 (f : Key → Fact) :
    evaluate check_399ec06182be_23 f = .opposed ↔ Opposed check_399ec06182be_23 f :=
  opposed_iff _ _
example : probes check_399ec06182be_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十六条（节选）　粪便外溢时，责任人应当及时进行处理。
阶段义务
-/
def check_9747cfaed074_36 : Clause := .duty "粪便外溢时" "责任人" "及时进行处理"
theorem rule_9747cfaed074_36 (f : Key → Fact) :
    evaluate check_9747cfaed074_36 f = .opposed ↔ Opposed check_9747cfaed074_36 f :=
  opposed_iff _ _
example : probes check_9747cfaed074_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十五条（节选）　城乡规划主管部门核发建设工程规划许可证前，应当就建设项目排水设计方案是否符合排水与污水处理规划和相关标准征求排水主管部门意见。
阶段义务
-/
def check_7cad9ed62e72_15 : Clause := .duty "城乡规划主管部门核发建设工程规划许可证前" "" "就建设项目排水设计方案是否符合排水与污水处理规划和相关标准征求排水主管部门意见"
theorem rule_7cad9ed62e72_15 (f : Key → Fact) :
    evaluate check_7cad9ed62e72_15 f = .opposed ↔ Opposed check_7cad9ed62e72_15 f :=
  opposed_iff _ _
example : probes check_7cad9ed62e72_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十一条（节选）　建设单位在新建、扩建城市道路、居住区时，应当安排相应的绿化建设费用。
阶段义务
-/
def check_a46551985046_11 : Clause := .duty "建设单位在新建、扩建城市道路、居住区时" "" "安排相应的绿化建设费用"
theorem rule_a46551985046_11 (f : Key → Fact) :
    evaluate check_a46551985046_11 f = .opposed ↔ Opposed check_a46551985046_11 f :=
  opposed_iff _ _
example : probes check_a46551985046_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十三条（节选）　建设工程项目的配套绿化设计方案按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
阶段义务
-/
def check_a46551985046_23 : Clause := .duty "建设工程项目的配套绿化设计方案按照基本建设程序审批时" "" "有城市绿化行政主管部门参加审查"
theorem rule_a46551985046_23 (f : Key → Fact) :
    evaluate check_a46551985046_23 f = .opposed ↔ Opposed check_a46551985046_23 f :=
  opposed_iff _ _
example : probes check_a46551985046_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十五条（节选）　居住区建设工程项目配套绿化工程竣工验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_a46551985046_25 : Clause := .duty "居住区建设工程项目配套绿化工程竣工验收合格后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_a46551985046_25 (f : Key → Fact) :
    evaluate check_a46551985046_25 f = .opposed ↔ Opposed check_a46551985046_25 f :=
  opposed_iff _ _
example : probes check_a46551985046_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十六条（节选）　用户交付所欠燃气费和违约金后，管道燃气经营企业应当立即恢复供气。
阶段义务
-/
def check_20b1da958355_26 : Clause := .duty "用户交付所欠燃气费和违约金后" "管道燃气经营企业" "立即恢复供气"
theorem rule_20b1da958355_26 (f : Key → Fact) :
    evaluate check_20b1da958355_26 f = .opposed ↔ Opposed check_20b1da958355_26 f :=
  opposed_iff _ _
example : probes check_20b1da958355_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十一条（节选）　市人民政府组织编制城乡规划年度实施计划、年度投资计划、年度土地供应计划时，应当统筹安排生活垃圾收集、处置设施的建设。
阶段义务
-/
def check_3e9bab3be2d2_11 : Clause := .duty "市人民政府组织编制城乡规划年度实施计划、年度投资计划、年度土地供应计划时" "" "统筹安排生活垃圾收集、处置设施的建设"
theorem rule_3e9bab3be2d2_11 (f : Key → Fact) :
    evaluate check_3e9bab3be2d2_11 f = .opposed ↔ Opposed check_3e9bab3be2d2_11 f :=
  opposed_iff _ _
example : probes check_3e9bab3be2d2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
