import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十三条（节选）　在高森林草原火险气象等级时段，县（区）气象主管机构应当根据实际情况组织开展人工增雨作业，降低森林草原火险等级。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c23d817f35af_23 : Rule :=
  ⟨"在高森林草原火险气象等级时段", "县（区）气象主管机构", "", "根据实际情况组织开展人工增雨作业，降低森林草原火险等级", .duty⟩
theorem rule_c23d817f35af_23 (e : Evidence) :
    review check_c23d817f35af_23 e = outcome check_c23d817f35af_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c23d817f35af_23.context = .yes ∧ e.party check_c23d817f35af_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c23d817f35af_23.action = .yes ∧ qualification check_c23d817f35af_23 e = .yes :=
  review_iff check_c23d817f35af_23 e
example : tests check_c23d817f35af_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十二条（节选）　森林草原火灾扑灭后，市、县（区）人民政府林业和草原行政主管部门应当会同公安、应急管理等部门及时对森林草原火灾发生原因、肇事者、受害森林草原面积和蓄积、人员伤亡、其他经济损失等情况进行调查和评估，向本级人民政府提出调查报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c23d817f35af_42 : Rule :=
  ⟨"森林草原火灾扑灭后", "市、县（区）人民政府林业和草原行政主管部门", "", "会同公安、应急管理等部门及时对森林草原火灾发生原因、肇事者、受害森林草原面积和蓄积、人员伤亡、其他经济损失等情况进行调查和评估，向本级人民政府提出调查报告", .duty⟩
theorem rule_c23d817f35af_42 (e : Evidence) :
    review check_c23d817f35af_42 e = outcome check_c23d817f35af_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c23d817f35af_42.context = .yes ∧ e.party check_c23d817f35af_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c23d817f35af_42.action = .yes ∧ qualification check_c23d817f35af_42 e = .yes :=
  review_iff check_c23d817f35af_42 e
example : tests check_c23d817f35af_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
