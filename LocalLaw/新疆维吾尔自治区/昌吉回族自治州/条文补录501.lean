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

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十三条（节选）　常务委员会会议审议法规案时，应当邀请有关的自治州人民代表大会代表列席会议。
阶段义务
-/
def check_5618bb46c001_33 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的自治州人民代表大会代表列席会议"
theorem rule_5618bb46c001_33 (f : Key → Fact) :
    evaluate check_5618bb46c001_33 f = .opposed ↔ Opposed check_5618bb46c001_33 f :=
  opposed_iff _ _
example : probes check_5618bb46c001_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十四条（节选）　财政经济委员会进行初步审查时，应当邀请有关代表和专业人员列席会议、发表意见。
阶段义务
-/
def check_6c7a4130b23d_44 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请有关代表和专业人员列席会议、发表意见"
theorem rule_6c7a4130b23d_44 (f : Key → Fact) :
    evaluate check_6c7a4130b23d_44 f = .opposed ↔ Opposed check_6c7a4130b23d_44 f :=
  opposed_iff _ _
example : probes check_6c7a4130b23d_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十五条（节选）　自治州人民代表大会举行会议时，自治州人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告。
阶段义务
-/
def check_6c7a4130b23d_45 : Clause := .duty "自治州人民代表大会举行会议时" "自治州人民政府" "向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告"
theorem rule_6c7a4130b23d_45 (f : Key → Fact) :
    evaluate check_6c7a4130b23d_45 f = .opposed ↔ Opposed check_6c7a4130b23d_45 f :=
  opposed_iff _ _
example : probes check_6c7a4130b23d_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十四条（节选）　建设单位在签订国有土地使用权出让合同后，应当及时向城乡规划主管部门领取建设用地规划许可证。
阶段义务
-/
def check_da8b8b846083_24 : Clause := .duty "建设单位在签订国有土地使用权出让合同后" "" "及时向城乡规划主管部门领取建设用地规划许可证"
theorem rule_da8b8b846083_24 (f : Key → Fact) :
    evaluate check_da8b8b846083_24 f = .opposed ↔ Opposed check_da8b8b846083_24 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十四条（节选）　建设工程在定位放线或者基坑清理完毕后，建设单位应当在5个工作日内申请县（市）人民政府城乡规划主管部门验线。
阶段义务
-/
def check_da8b8b846083_34 : Clause := .duty "建设工程在定位放线或者基坑清理完毕后" "建设单位" "在5个工作日内申请县（市）人民政府城乡规划主管部门验线"
theorem rule_da8b8b846083_34 (f : Key → Fact) :
    evaluate check_da8b8b846083_34 f = .opposed ↔ Opposed check_da8b8b846083_34 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十九条（节选）　地下管线工程竣工验收前，建设单位应当委托具有相应资质的工程测量单位进行竣工测绘。
阶段义务
-/
def check_da8b8b846083_39 : Clause := .duty "地下管线工程竣工验收前" "建设单位" "委托具有相应资质的工程测量单位进行竣工测绘"
theorem rule_da8b8b846083_39 (f : Key → Fact) :
    evaluate check_da8b8b846083_39 f = .opposed ↔ Opposed check_da8b8b846083_39 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
