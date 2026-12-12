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

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十条（节选）　法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_33bf3bc0a0e0_20 : Clause := .duty "法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_33bf3bc0a0e0_20 (f : Key → Fact) :
    evaluate check_33bf3bc0a0e0_20 f = .opposed ↔ Opposed check_33bf3bc0a0e0_20 f :=
  opposed_iff _ _
example : probes check_33bf3bc0a0e0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_33bf3bc0a0e0_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_33bf3bc0a0e0_35 (f : Key → Fact) :
    evaluate check_33bf3bc0a0e0_35 f = .opposed ↔ Opposed check_33bf3bc0a0e0_35 f :=
  opposed_iff _ _
example : probes check_33bf3bc0a0e0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十七条（节选）　有关机关在期限内未能作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_33bf3bc0a0e0_47 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向常务委员会说明情况"
theorem rule_33bf3bc0a0e0_47 (f : Key → Fact) :
    evaluate check_33bf3bc0a0e0_47 f = .opposed ↔ Opposed check_33bf3bc0a0e0_47 f :=
  opposed_iff _ _
example : probes check_33bf3bc0a0e0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第十七条（节选）　业主委员会任期届满逾期未进行换届选举的，县（市）物业主管部门、街道办事处或者乡（镇）人民政府应当督促指导换届选举。
条件义务
-/
def check_964f80f2700f_17 : Clause := .duty "业主委员会任期届满逾期未进行换届选举的" "县（市）物业主管部门、街道办事处或者乡（镇）人民政府" "督促指导换届选举"
theorem rule_964f80f2700f_17 (f : Key → Fact) :
    evaluate check_964f80f2700f_17 f = .opposed ↔ Opposed check_964f80f2700f_17 f :=
  opposed_iff _ _
example : probes check_964f80f2700f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第十九条（节选）　业主大会、业主委员会应当配合所在地的街道办事处、乡（镇）人民政府以及居（村）民委员会依法履行职责，并接受其指导和监督。
并列义务
-/
def check_964f80f2700f_19 : Clause := .both "业主大会、业主委员会" "配合所在地的街道办事处、乡（镇）人民政府以及居（村）民委员会依法履行职责" "接受其指导和监督"
theorem rule_964f80f2700f_19 (f : Key → Fact) :
    evaluate check_964f80f2700f_19 f = .opposed ↔ Opposed check_964f80f2700f_19 f :=
  opposed_iff _ _
example : probes check_964f80f2700f_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十条（节选）　物业服务人应当将承接查验的有关文件、资料建立档案，并妥善保管。
并列义务
-/
def check_964f80f2700f_30 : Clause := .both "物业服务人" "将承接查验的有关文件、资料建立档案" "妥善保管"
theorem rule_964f80f2700f_30 (f : Key → Fact) :
    evaluate check_964f80f2700f_30 f = .opposed ↔ Opposed check_964f80f2700f_30 f :=
  opposed_iff _ _
example : probes check_964f80f2700f_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十一条（节选）　物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_964f80f2700f_31 : Clause := .duty "物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_964f80f2700f_31 (f : Key → Fact) :
    evaluate check_964f80f2700f_31 f = .opposed ↔ Opposed check_964f80f2700f_31 f :=
  opposed_iff _ _
example : probes check_964f80f2700f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
