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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十二条（节选）　常委会第一次审议地方性法规案后，应当及时向省人民代表大会常务委员会法制工作机构报告情况。
阶段义务
-/
def check_e95efa563557_42 : Clause := .duty "常委会第一次审议地方性法规案后" "" "及时向省人民代表大会常务委员会法制工作机构报告情况"
theorem rule_e95efa563557_42 (f : Key → Fact) :
    evaluate check_e95efa563557_42 f = .opposed ↔ Opposed check_e95efa563557_42 f :=
  opposed_iff _ _
example : probes check_e95efa563557_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十一条（节选）　报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。
阶段义务
-/
def check_e95efa563557_51 : Clause := .duty "报请批准时" "" "按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料"
theorem rule_e95efa563557_51 (f : Key → Fact) :
    evaluate check_e95efa563557_51 f = .opposed ↔ Opposed check_e95efa563557_51 f :=
  opposed_iff _ _
example : probes check_e95efa563557_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十一条（节选）　新建和改造城市二次供水设施工程完工后，建设单位应当依法组织验收。
阶段义务
-/
def check_8bd34c755d81_11 : Clause := .duty "新建和改造城市二次供水设施工程完工后" "建设单位" "依法组织验收"
theorem rule_8bd34c755d81_11 (f : Key → Fact) :
    evaluate check_8bd34c755d81_11 f = .opposed ↔ Opposed check_8bd34c755d81_11 f :=
  opposed_iff _ _
example : probes check_8bd34c755d81_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十五条（节选）　未经市、县（市）城市管理行政主管部门许可，任何单位和个人不得从事城市生活垃圾的收集、运输、处置等经营性活动。
批准或同意等前提
-/
def check_d944cdefc289_35 : Clause := .ban "未经市、县（市）城市管理行政主管部门许可" "任何单位和个人" "从事城市生活垃圾的收集、运输、处置等经营性活动"
theorem rule_d944cdefc289_35 (f : Key → Fact) :
    evaluate check_d944cdefc289_35 f = .opposed ↔ Opposed check_d944cdefc289_35 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第十三条（节选）　市、县（市）区人民政府接到雷电灾情报告后，应当根据灾情程度组织有关部门迅速启动雷电灾害应急救援预案。
阶段义务
-/
def check_b8e60fc5a8aa_13 : Clause := .duty "市、县（市）区人民政府接到雷电灾情报告后" "" "根据灾情程度组织有关部门迅速启动雷电灾害应急救援预案"
theorem rule_b8e60fc5a8aa_13 (f : Key → Fact) :
    evaluate check_b8e60fc5a8aa_13 f = .opposed ↔ Opposed check_b8e60fc5a8aa_13 f :=
  opposed_iff _ _
example : probes check_b8e60fc5a8aa_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
