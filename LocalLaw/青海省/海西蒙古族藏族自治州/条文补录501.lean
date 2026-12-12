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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的州人民代表大会代表列席会议。
阶段义务
-/
def check_8d757626c2e2_32 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的州人民代表大会代表列席会议"
theorem rule_8d757626c2e2_32 (f : Key → Fact) :
    evaluate check_8d757626c2e2_32 f = .opposed ↔ Opposed check_8d757626c2e2_32 f :=
  opposed_iff _ _
example : probes check_8d757626c2e2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十三条（节选）　发展和改革、财政、工业和信息化、住房和城乡建设、自然资源、生态环境、交通运输、农业农村等部门在产业扶持及资金安排时，应当对生态旅游融合发展项目给予重点支持。
阶段义务
-/
def check_4c63a627c2ee_23 : Clause := .duty "发展和改革、财政、工业和信息化、住房和城乡建设、自然资源、生态环境、交通运输、农业农村等部门在产业扶持及资金安排时" "" "对生态旅游融合发展项目给予重点支持"
theorem rule_4c63a627c2ee_23 (f : Key → Fact) :
    evaluate check_4c63a627c2ee_23 f = .opposed ↔ Opposed check_4c63a627c2ee_23 f :=
  opposed_iff _ _
example : probes check_4c63a627c2ee_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第五条（节选）　婚姻登记机关在办理结婚登记时，应当对结婚当事人进行移风易俗政策宣传。
阶段义务
-/
def check_23e49bfa13ee_5 : Clause := .duty "婚姻登记机关在办理结婚登记时" "" "对结婚当事人进行移风易俗政策宣传"
theorem rule_23e49bfa13ee_5 (f : Key → Fact) :
    evaluate check_23e49bfa13ee_5 f = .opposed ↔ Opposed check_23e49bfa13ee_5 f :=
  opposed_iff _ _
example : probes check_23e49bfa13ee_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
