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

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十六条（节选）　供热期结束后，财政部门应当对供热企业进行补贴。
阶段义务
-/
def check_48a761f06ac4_26 : Clause := .duty "供热期结束后" "财政部门" "对供热企业进行补贴"
theorem rule_48a761f06ac4_26 (f : Key → Fact) :
    evaluate check_48a761f06ac4_26 f = .opposed ↔ Opposed check_48a761f06ac4_26 f :=
  opposed_iff _ _
example : probes check_48a761f06ac4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十九条（节选）　发生传染病疫情时，村民应当执行县级以上人民政府和疾病预防控制机构依法提出的预防、控制措施。
阶段义务
-/
def check_a2182ab675fe_39 : Clause := .duty "发生传染病疫情时" "村民" "执行县级以上人民政府和疾病预防控制机构依法提出的预防、控制措施"
theorem rule_a2182ab675fe_39 (f : Key → Fact) :
    evaluate check_a2182ab675fe_39 f = .opposed ↔ Opposed check_a2182ab675fe_39 f :=
  opposed_iff _ _
example : probes check_a2182ab675fe_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第三十条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a839ff582847_30 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a839ff582847_30 (f : Key → Fact) :
    evaluate check_a839ff582847_30 f = .opposed ↔ Opposed check_a839ff582847_30 f :=
  opposed_iff _ _
example : probes check_a839ff582847_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十条（节选）　镇总体规划在报送审批前，应当先经镇人民代表大会审议。
阶段义务
-/
def check_d85671a16a8c_10 : Clause := .duty "镇总体规划在报送审批前" "" "先经镇人民代表大会审议"
theorem rule_d85671a16a8c_10 (f : Key → Fact) :
    evaluate check_d85671a16a8c_10 f = .opposed ↔ Opposed check_d85671a16a8c_10 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十条（节选）　国有建设用地使用权出让或者划拨前，应当由市、县城乡规划主管部门依据控制性详细规划提出规划条件。
阶段义务
-/
def check_d85671a16a8c_30 : Clause := .duty "国有建设用地使用权出让或者划拨前" "" "由市、县城乡规划主管部门依据控制性详细规划提出规划条件"
theorem rule_d85671a16a8c_30 (f : Key → Fact) :
    evaluate check_d85671a16a8c_30 f = .opposed ↔ Opposed check_d85671a16a8c_30 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十三条（节选）　城市管理主管部门对违法建设项目查处终结前，城乡规划主管部门应当暂停办理该建设项目的规划许可或者许可变更手续。
阶段义务
-/
def check_d85671a16a8c_53 : Clause := .duty "城市管理主管部门对违法建设项目查处终结前" "城乡规划主管部门" "暂停办理该建设项目的规划许可或者许可变更手续"
theorem rule_d85671a16a8c_53 (f : Key → Fact) :
    evaluate check_d85671a16a8c_53 f = .opposed ↔ Opposed check_d85671a16a8c_53 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十条（节选）　机动车驾驶人将车辆停放在城镇道路以及道路两侧的停车泊位时，应当遵守交通标志、标线标明的车辆类型、方向、时间等规定。
阶段义务
-/
def check_0321c164980a_20 : Clause := .duty "机动车驾驶人将车辆停放在城镇道路以及道路两侧的停车泊位时" "" "遵守交通标志、标线标明的车辆类型、方向、时间等规定"
theorem rule_0321c164980a_20 (f : Key → Fact) :
    evaluate check_0321c164980a_20 f = .opposed ↔ Opposed check_0321c164980a_20 f :=
  opposed_iff _ _
example : probes check_0321c164980a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第八条（节选）　重污染天气预警期间，本市行政区域内任何单位和个人不得燃放烟花爆竹。
阶段禁止
-/
def check_6699d9b01e21_8 : Clause := .ban "重污染天气预警期间" "本市行政区域内任何单位和个人" "燃放烟花爆竹"
theorem rule_6699d9b01e21_8 (f : Key → Fact) :
    evaluate check_6699d9b01e21_8 f = .opposed ↔ Opposed check_6699d9b01e21_8 f :=
  opposed_iff _ _
example : probes check_6699d9b01e21_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第九条（节选）　生态环境、水利、文化和旅游、林业等部门在编制专项规划时，应当落实美丽乡村建设规划的有关内容。
阶段义务
-/
def check_43f16a4da418_9 : Clause := .duty "生态环境、水利、文化和旅游、林业等部门在编制专项规划时" "" "落实美丽乡村建设规划的有关内容"
theorem rule_43f16a4da418_9 (f : Key → Fact) :
    evaluate check_43f16a4da418_9 f = .opposed ↔ Opposed check_43f16a4da418_9 f :=
  opposed_iff _ _
example : probes check_43f16a4da418_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
