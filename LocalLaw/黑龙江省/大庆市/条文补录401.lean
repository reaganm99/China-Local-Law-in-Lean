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

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十八条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会书面说明情况。
条件义务
-/
def check_11d725c005da_18 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会书面说明情况"
theorem rule_11d725c005da_18 (f : Key → Fact) :
    evaluate check_11d725c005da_18 f = .opposed ↔ Opposed check_11d725c005da_18 f :=
  opposed_iff _ _
example : probes check_11d725c005da_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十五条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_11d725c005da_35 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_11d725c005da_35 (f : Key → Fact) :
    evaluate check_11d725c005da_35 f = .opposed ↔ Opposed check_11d725c005da_35 f :=
  opposed_iff _ _
example : probes check_11d725c005da_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_11d725c005da_49 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_11d725c005da_49 (f : Key → Fact) :
    evaluate check_11d725c005da_49 f = .opposed ↔ Opposed check_11d725c005da_49 f :=
  opposed_iff _ _
example : probes check_11d725c005da_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十四条（节选）　对常务委员会组成人员和有关的专门委员会的审议意见没有采纳的，应当予以反馈。
条件义务
-/
def check_11d725c005da_64 : Clause := .duty "对常务委员会组成人员和有关的专门委员会的审议意见没有采纳的" "" "予以反馈"
theorem rule_11d725c005da_64 (f : Key → Fact) :
    evaluate check_11d725c005da_64 f = .opposed ↔ Opposed check_11d725c005da_64 f :=
  opposed_iff _ _
example : probes check_11d725c005da_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十三条（节选）　对实名举报、投诉的，应当将调查处理结果告知举报人、投诉人。
条件义务
-/
def check_f29a83a2fd30_33 : Clause := .duty "对实名举报、投诉的" "" "将调查处理结果告知举报人、投诉人"
theorem rule_f29a83a2fd30_33 (f : Key → Fact) :
    evaluate check_f29a83a2fd30_33 f = .opposed ↔ Opposed check_f29a83a2fd30_33 f :=
  opposed_iff _ _
example : probes check_f29a83a2fd30_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十一条（节选）　数据出境的，应当按照国家有关规定申报数据出境安全评估、订立个人信息出境标准合同、通过个人信息保护认证。
条件义务
-/
def check_b7eb3b047e78_41 : Clause := .duty "数据出境的" "" "按照国家有关规定申报数据出境安全评估、订立个人信息出境标准合同、通过个人信息保护认证"
theorem rule_b7eb3b047e78_41 (f : Key → Fact) :
    evaluate check_b7eb3b047e78_41 f = .opposed ↔ Opposed check_b7eb3b047e78_41 f :=
  opposed_iff _ _
example : probes check_b7eb3b047e78_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十七条（节选）　政府全额投资建设的公共停车场、[施划]{.smallcaps}设置的路内停车泊位用于经营的，应当采取公开招标等公平竞争方式确定经营者。
条件义务
-/
def check_ca3aba27e2bb_27 : Clause := .duty "政府全额投资建设的公共停车场、[施划]{.smallcaps}设置的路内停车泊位用于经营的" "" "采取公开招标等公平竞争方式确定经营者"
theorem rule_ca3aba27e2bb_27 (f : Key → Fact) :
    evaluate check_ca3aba27e2bb_27 f = .opposed ↔ Opposed check_ca3aba27e2bb_27 f :=
  opposed_iff _ _
example : probes check_ca3aba27e2bb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十条（节选）　残疾人参加县级以上人民政府及其有关部门举办的非商业性文化、艺术、体育、技能竞赛等活动的，所在单位应当给予支持。
条件义务
-/
def check_4df25df5a7c3_20 : Clause := .duty "残疾人参加县级以上人民政府及其有关部门举办的非商业性文化、艺术、体育、技能竞赛等活动的" "所在单位" "给予支持"
theorem rule_4df25df5a7c3_20 (f : Key → Fact) :
    evaluate check_4df25df5a7c3_20 f = .opposed ↔ Opposed check_4df25df5a7c3_20 f :=
  opposed_iff _ _
example : probes check_4df25df5a7c3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十六条（节选）　经评估确需更新改造的，市、县人民政府应当组织相关专业经营单位进行更新改造。
条件义务
-/
def check_cbae8a51b995_56 : Clause := .duty "经评估确需更新改造的" "市、县人民政府" "组织相关专业经营单位进行更新改造"
theorem rule_cbae8a51b995_56 (f : Key → Fact) :
    evaluate check_cbae8a51b995_56 f = .opposed ↔ Opposed check_cbae8a51b995_56 f :=
  opposed_iff _ _
example : probes check_cbae8a51b995_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第六十一条（节选）　市、县（区）物业行政主管部门应当及时采集、更新物业服务信用信息，并依法对外公布。
并列义务
-/
def check_cbae8a51b995_61 : Clause := .both "市、县（区）物业行政主管部门" "及时采集、更新物业服务信用信息" "依法对外公布"
theorem rule_cbae8a51b995_61 (f : Key → Fact) :
    evaluate check_cbae8a51b995_61 f = .opposed ↔ Opposed check_cbae8a51b995_61 f :=
  opposed_iff _ _
example : probes check_cbae8a51b995_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
