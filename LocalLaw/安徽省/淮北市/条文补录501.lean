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

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第三十五条（节选）　建设工程开工前，建设单位或者个人应当委托具有相应测绘资质的单位依据建设工程规划许可证进行放线。
阶段义务
-/
def check_8f1c9dab5d9a_35 : Clause := .duty "建设工程开工前" "建设单位或者个人" "委托具有相应测绘资质的单位依据建设工程规划许可证进行放线"
theorem rule_8f1c9dab5d9a_35 (f : Key → Fact) :
    evaluate check_8f1c9dab5d9a_35 f = .opposed ↔ Opposed check_8f1c9dab5d9a_35 f :=
  opposed_iff _ _
example : probes check_8f1c9dab5d9a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第四十三条（节选）　建设单位或者个人申请施工用水、用电时，供水、供电单位应当要求申请人出示建设工程规划许可证、乡村建设规划许可证或者临时建设工程规划许可证。
阶段义务
-/
def check_8f1c9dab5d9a_43 : Clause := .duty "建设单位或者个人申请施工用水、用电时" "供水、供电单位" "要求申请人出示建设工程规划许可证、乡村建设规划许可证或者临时建设工程规划许可证"
theorem rule_8f1c9dab5d9a_43 (f : Key → Fact) :
    evaluate check_8f1c9dab5d9a_43 f = .opposed ↔ Opposed check_8f1c9dab5d9a_43 f :=
  opposed_iff _ _
example : probes check_8f1c9dab5d9a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第八条（节选）　自然资源和规划、住房城乡建设等部门在审查建设项目设计方案、初步设计文件时，应当征求民政部门的意见。
阶段义务
-/
def check_3ac151d1dd43_8 : Clause := .duty "自然资源和规划、住房城乡建设等部门在审查建设项目设计方案、初步设计文件时" "" "征求民政部门的意见"
theorem rule_3ac151d1dd43_8 (f : Key → Fact) :
    evaluate check_3ac151d1dd43_8 f = .opposed ↔ Opposed check_3ac151d1dd43_8 f :=
  opposed_iff _ _
example : probes check_3ac151d1dd43_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十一条（节选）　配套建设的养老服务设施经验收合格后，建设单位应当按照土地出让合同等约定及时移交。
阶段义务
-/
def check_3ac151d1dd43_11 : Clause := .duty "配套建设的养老服务设施经验收合格后" "建设单位" "按照土地出让合同等约定及时移交"
theorem rule_3ac151d1dd43_11 (f : Key → Fact) :
    evaluate check_3ac151d1dd43_11 f = .opposed ↔ Opposed check_3ac151d1dd43_11 f :=
  opposed_iff _ _
example : probes check_3ac151d1dd43_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十五条（节选）　城镇绿化工程和建设工程项目配套绿化工程完成后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_846c0842bf23_25 : Clause := .duty "城镇绿化工程和建设工程项目配套绿化工程完成后" "建设单位" "依法组织竣工验收"
theorem rule_846c0842bf23_25 (f : Key → Fact) :
    evaluate check_846c0842bf23_25 f = .opposed ↔ Opposed check_846c0842bf23_25 f :=
  opposed_iff _ _
example : probes check_846c0842bf23_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十六条（节选）　施工单位在绿化工程养护期满竣工验收后，应当及时向建设单位移交。
阶段义务
-/
def check_846c0842bf23_26 : Clause := .duty "施工单位在绿化工程养护期满竣工验收后" "" "及时向建设单位移交"
theorem rule_846c0842bf23_26 (f : Key → Fact) :
    evaluate check_846c0842bf23_26 f = .opposed ↔ Opposed check_846c0842bf23_26 f :=
  opposed_iff _ _
example : probes check_846c0842bf23_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
