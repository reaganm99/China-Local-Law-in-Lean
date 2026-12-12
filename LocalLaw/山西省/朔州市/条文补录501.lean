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

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十一条（节选）　主办单位答复代表时，应当向代表说明协办单位的处理意见。
阶段义务
-/
def check_880eefcdc7c9_21 : Clause := .duty "主办单位答复代表时" "" "向代表说明协办单位的处理意见"
theorem rule_880eefcdc7c9_21 (f : Key → Fact) :
    evaluate check_880eefcdc7c9_21 f = .opposed ↔ Opposed check_880eefcdc7c9_21 f :=
  opposed_iff _ _
example : probes check_880eefcdc7c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第二十二条（节选）　市人大常委会会议在审议代表议案时，应当邀请提出该议案领衔代表列席会议。
阶段义务
-/
def check_14f0b318237e_22 : Clause := .duty "市人大常委会会议在审议代表议案时" "" "邀请提出该议案领衔代表列席会议"
theorem rule_14f0b318237e_22 (f : Key → Fact) :
    evaluate check_14f0b318237e_22 f = .opposed ↔ Opposed check_14f0b318237e_22 f :=
  opposed_iff _ _
example : probes check_14f0b318237e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十五条（节选）　常务委员会对专门委员会、议案审查委员会的报告审议通过后，应当向下次市人民代表大会会议作出书面报告。
阶段义务
-/
def check_6dfd6f3d15ff_35 : Clause := .duty "常务委员会对专门委员会、议案审查委员会的报告审议通过后" "" "向下次市人民代表大会会议作出书面报告"
theorem rule_6dfd6f3d15ff_35 (f : Key → Fact) :
    evaluate check_6dfd6f3d15ff_35 f = .opposed ↔ Opposed check_6dfd6f3d15ff_35 f :=
  opposed_iff _ _
example : probes check_6dfd6f3d15ff_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十八条（节选）　各代表团审议工作报告时，提出报告的机关应当派负责人到会听取意见。
阶段义务
-/
def check_6dfd6f3d15ff_38 : Clause := .duty "各代表团审议工作报告时" "提出报告的机关" "派负责人到会听取意见"
theorem rule_6dfd6f3d15ff_38 (f : Key → Fact) :
    evaluate check_6dfd6f3d15ff_38 f = .opposed ↔ Opposed check_6dfd6f3d15ff_38 f :=
  opposed_iff _ _
example : probes check_6dfd6f3d15ff_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十八条（节选）　市人民政府规章签署公布后，应当及时在市人民政府公报和本行政区域发行的报纸上刊登。
阶段义务
-/
def check_c616770fb9e7_58 : Clause := .duty "市人民政府规章签署公布后" "" "及时在市人民政府公报和本行政区域发行的报纸上刊登"
theorem rule_c616770fb9e7_58 (f : Key → Fact) :
    evaluate check_c616770fb9e7_58 f = .opposed ↔ Opposed check_c616770fb9e7_58 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十三条（节选）　县（市、区）人民政府林业主管部门在办理审批手续时，应当一并核发采伐许可证。
阶段义务
-/
def check_dc6d3b0dbf17_33 : Clause := .duty "县（市、区）人民政府林业主管部门在办理审批手续时" "" "一并核发采伐许可证"
theorem rule_dc6d3b0dbf17_33 (f : Key → Fact) :
    evaluate check_dc6d3b0dbf17_33 f = .opposed ↔ Opposed check_dc6d3b0dbf17_33 f :=
  opposed_iff _ _
example : probes check_dc6d3b0dbf17_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
