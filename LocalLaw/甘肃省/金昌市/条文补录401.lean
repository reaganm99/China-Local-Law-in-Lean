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

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十五条（节选）　法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_a7ab5fc4ae73_15 : Clause := .duty "法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_a7ab5fc4ae73_15 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_15 f = .opposed ↔ Opposed check_a7ab5fc4ae73_15 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十六条（节选）　采取修正、修订方式修改地方性法规的，应当提交修改前后对照文本。
条件义务
-/
def check_a7ab5fc4ae73_16 : Clause := .duty "采取修正、修订方式修改地方性法规的" "" "提交修改前后对照文本"
theorem rule_a7ab5fc4ae73_16 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_16 f = .opposed ↔ Opposed check_a7ab5fc4ae73_16 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_a7ab5fc4ae73_22 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_a7ab5fc4ae73_22 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_22 f = .opposed ↔ Opposed check_a7ab5fc4ae73_22 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十八条（节选）　在临街建（构）筑物外墙上安装空调外机、遮阳棚的，应当保持其安全、整洁、完好。
条件义务
-/
def check_70b5883bd33c_18 : Clause := .duty "在临街建（构）筑物外墙上安装空调外机、遮阳棚的" "" "保持其安全、整洁、完好"
theorem rule_70b5883bd33c_18 (f : Key → Fact) :
    evaluate check_70b5883bd33c_18 f = .opposed ↔ Opposed check_70b5883bd33c_18 f :=
  opposed_iff _ _
example : probes check_70b5883bd33c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十三条（节选）　景观照明的图案、文字、灯光显示不全的，应当及时修复、更换。
条件义务
-/
def check_70b5883bd33c_23 : Clause := .duty "景观照明的图案、文字、灯光显示不全的" "" "及时修复、更换"
theorem rule_70b5883bd33c_23 (f : Key → Fact) :
    evaluate check_70b5883bd33c_23 f = .opposed ↔ Opposed check_70b5883bd33c_23 f :=
  opposed_iff _ _
example : probes check_70b5883bd33c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十一条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类要求的，应当予以改造。
条件义务
-/
def check_640436e9e365_11 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类要求的" "" "予以改造"
theorem rule_640436e9e365_11 (f : Key → Fact) :
    evaluate check_640436e9e365_11 f = .opposed ↔ Opposed check_640436e9e365_11 f :=
  opposed_iff _ _
example : probes check_640436e9e365_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立生活垃圾源头减量和分类工作综合考核制度，并纳入政府目标管理考核。
并列义务
-/
def check_640436e9e365_31 : Clause := .both "市、县（区）人民政府" "建立生活垃圾源头减量和分类工作综合考核制度" "纳入政府目标管理考核"
theorem rule_640436e9e365_31 (f : Key → Fact) :
    evaluate check_640436e9e365_31 f = .opposed ↔ Opposed check_640436e9e365_31 f :=
  opposed_iff _ _
example : probes check_640436e9e365_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十七条（节选）　占用期满需要延期的，应当在占用期限届满10日前提出申请。
条件义务
-/
def check_cf855e6c3864_17 : Clause := .duty "占用期满需要延期的" "" "在占用期限届满10日前提出申请"
theorem rule_cf855e6c3864_17 (f : Key → Fact) :
    evaluate check_cf855e6c3864_17 f = .opposed ↔ Opposed check_cf855e6c3864_17 f :=
  opposed_iff _ _
example : probes check_cf855e6c3864_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十八条（节选）　需要移动挖掘位置、扩大挖掘面积、延长挖掘时间的，应当提前办理变更审批手续。
条件义务
-/
def check_cf855e6c3864_18 : Clause := .duty "需要移动挖掘位置、扩大挖掘面积、延长挖掘时间的" "" "提前办理变更审批手续"
theorem rule_cf855e6c3864_18 (f : Key → Fact) :
    evaluate check_cf855e6c3864_18 f = .opposed ↔ Opposed check_cf855e6c3864_18 f :=
  opposed_iff _ _
example : probes check_cf855e6c3864_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第二十二条（节选）　因树木自然生长影响市政道路照明设施安全和照明功能的，设施管理单位应当通知园林绿化管理部门及时组织剪修。
条件义务
-/
def check_cf855e6c3864_22 : Clause := .duty "因树木自然生长影响市政道路照明设施安全和照明功能的" "设施管理单位" "通知园林绿化管理部门及时组织剪修"
theorem rule_cf855e6c3864_22 (f : Key → Fact) :
    evaluate check_cf855e6c3864_22 f = .opposed ↔ Opposed check_cf855e6c3864_22 f :=
  opposed_iff _ _
example : probes check_cf855e6c3864_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第三十二条（节选）　建设单位应当在物业销售前将临时管理规约向物业买受人明示，并予以说明。
并列义务
-/
def check_376494846322_32 : Clause := .both "建设单位" "在物业销售前将临时管理规约向物业买受人明示" "予以说明"
theorem rule_376494846322_32 (f : Key → Fact) :
    evaluate check_376494846322_32 f = .opposed ↔ Opposed check_376494846322_32 f :=
  opposed_iff _ _
example : probes check_376494846322_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第四十二条（节选）　市住房和城乡建设主管部门应当会同有关部门、行业协会制定物业服务合同示范文本，并向社会公布。
并列义务
-/
def check_376494846322_42 : Clause := .both "市住房和城乡建设主管部门" "会同有关部门、行业协会制定物业服务合同示范文本" "向社会公布"
theorem rule_376494846322_42 (f : Key → Fact) :
    evaluate check_376494846322_42 f = .opposed ↔ Opposed check_376494846322_42 f :=
  opposed_iff _ _
example : probes check_376494846322_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第四十四条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_376494846322_44 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_376494846322_44 (f : Key → Fact) :
    evaluate check_376494846322_44 f = .opposed ↔ Opposed check_376494846322_44 f :=
  opposed_iff _ _
example : probes check_376494846322_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十条（节选）　业主大会共同决定更换物业服务人的，物业服务人应当按照业主大会规定的期限退出物业管理区域。
条件义务
-/
def check_376494846322_50 : Clause := .duty "业主大会共同决定更换物业服务人的" "物业服务人" "按照业主大会规定的期限退出物业管理区域"
theorem rule_376494846322_50 (f : Key → Fact) :
    evaluate check_376494846322_50 f = .opposed ↔ Opposed check_376494846322_50 f :=
  opposed_iff _ _
example : probes check_376494846322_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十二条（节选）　业主大会决定自行管理本物业管理区域的，应当在县（区）住房和城乡建设主管部门指导下制定自行管理方案。
条件义务
-/
def check_376494846322_52 : Clause := .duty "业主大会决定自行管理本物业管理区域的" "" "在县（区）住房和城乡建设主管部门指导下制定自行管理方案"
theorem rule_376494846322_52 (f : Key → Fact) :
    evaluate check_376494846322_52 f = .opposed ↔ Opposed check_376494846322_52 f :=
  opposed_iff _ _
example : probes check_376494846322_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第六十五条（节选）　属于第六十四条规定情形的，应当通知物业服务人、业主委员会或者物业管理委员会及相关业主按照应急使用建筑物及其附属设施的维修资金程序组织维修。
条件义务
-/
def check_376494846322_65 : Clause := .duty "属于第六十四条规定情形的" "" "通知物业服务人、业主委员会或者物业管理委员会及相关业主按照应急使用建筑物及其附属设施的维修资金程序组织维修"
theorem rule_376494846322_65 (f : Key → Fact) :
    evaluate check_376494846322_65 f = .opposed ↔ Opposed check_376494846322_65 f :=
  opposed_iff _ _
example : probes check_376494846322_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
