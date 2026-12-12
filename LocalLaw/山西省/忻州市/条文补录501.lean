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

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十一条（节选）　五台山风景名胜区内的建设项目在施工过程中，建设单位、施工单位应当采取有效措施保护好施工现场周围的景物、水体、林草植被、野生动物资源和地形地貌。
阶段义务
-/
def check_0862ef7bf1b2_21 : Clause := .duty "五台山风景名胜区内的建设项目在施工过程中" "建设单位、施工单位" "采取有效措施保护好施工现场周围的景物、水体、林草植被、野生动物资源和地形地貌"
theorem rule_0862ef7bf1b2_21 (f : Key → Fact) :
    evaluate check_0862ef7bf1b2_21 f = .opposed ↔ Opposed check_0862ef7bf1b2_21 f :=
  opposed_iff _ _
example : probes check_0862ef7bf1b2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十二条（节选）　代表大会举行会议时，常务委员会、市人民政府、市中级人民法院、市人民检察院应当分别向会议提出工作报告。
阶段义务
-/
def check_7984eee300de_32 : Clause := .duty "代表大会举行会议时" "常务委员会、市人民政府、市中级人民法院、市人民检察院" "分别向会议提出工作报告"
theorem rule_7984eee300de_32 (f : Key → Fact) :
    evaluate check_7984eee300de_32 f = .opposed ↔ Opposed check_7984eee300de_32 f :=
  opposed_iff _ _
example : probes check_7984eee300de_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十四条（节选）　代表大会审议工作报告时，提出报告的机关应当派负责人到会听取意见。
阶段义务
-/
def check_7984eee300de_34 : Clause := .duty "代表大会审议工作报告时" "提出报告的机关" "派负责人到会听取意见"
theorem rule_7984eee300de_34 (f : Key → Fact) :
    evaluate check_7984eee300de_34 f = .opposed ↔ Opposed check_7984eee300de_34 f :=
  opposed_iff _ _
example : probes check_7984eee300de_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十八条（节选）　法规案在提请市人民代表大会或者其常务委员会第一次审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_d7404f1a78c8_18 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会第一次审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_d7404f1a78c8_18 (f : Key → Fact) :
    evaluate check_d7404f1a78c8_18 f = .opposed ↔ Opposed check_d7404f1a78c8_18 f :=
  opposed_iff _ _
example : probes check_d7404f1a78c8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
