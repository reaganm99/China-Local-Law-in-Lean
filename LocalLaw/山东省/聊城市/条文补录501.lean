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

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十条（节选）　价格主管部门在制定供热价格时，应当对城镇低收入困难家庭和其他需要特殊照顾的家庭制定价格优惠政策。
阶段义务
-/
def check_4e48627bf47d_20 : Clause := .duty "价格主管部门在制定供热价格时" "" "对城镇低收入困难家庭和其他需要特殊照顾的家庭制定价格优惠政策"
theorem rule_4e48627bf47d_20 (f : Key → Fact) :
    evaluate check_4e48627bf47d_20 f = .opposed ↔ Opposed check_4e48627bf47d_20 f :=
  opposed_iff _ _
example : probes check_4e48627bf47d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十五条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_8cc1596624e5_25 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_8cc1596624e5_25 (f : Key → Fact) :
    evaluate check_8cc1596624e5_25 f = .opposed ↔ Opposed check_8cc1596624e5_25 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第三十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8cc1596624e5_32 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8cc1596624e5_32 (f : Key → Fact) :
    evaluate check_8cc1596624e5_32 f = .opposed ↔ Opposed check_8cc1596624e5_32 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十四条（节选）　生态环境主管部门进行监督抽测时，任何单位和个人不得拒绝、阻挠。
阶段禁止
-/
def check_f51297b3b9c9_34 : Clause := .ban "生态环境主管部门进行监督抽测时" "任何单位和个人" "拒绝、阻挠"
theorem rule_f51297b3b9c9_34 (f : Key → Fact) :
    evaluate check_f51297b3b9c9_34 f = .opposed ↔ Opposed check_f51297b3b9c9_34 f :=
  opposed_iff _ _
example : probes check_f51297b3b9c9_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十二条（节选）　出让期限届满后，应当依法重新组织招标、拍卖。
阶段义务
-/
def check_6686af0e959d_22 : Clause := .duty "出让期限届满后" "" "依法重新组织招标、拍卖"
theorem rule_6686af0e959d_22 (f : Key → Fact) :
    evaluate check_6686af0e959d_22 f = .opposed ↔ Opposed check_6686af0e959d_22 f :=
  opposed_iff _ _
example : probes check_6686af0e959d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第八条（节选）　重污染天气期间，本市行政区域内任何单位和个人不得燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动。
阶段禁止
-/
def check_b47d31019182_8 : Clause := .ban "重污染天气期间" "本市行政区域内任何单位和个人" "燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动"
theorem rule_b47d31019182_8 (f : Key → Fact) :
    evaluate check_b47d31019182_8 f = .opposed ↔ Opposed check_b47d31019182_8 f :=
  opposed_iff _ _
example : probes check_b47d31019182_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十八条（节选）　饮酒、服用国家管制的精神药品或者麻醉药品后，不得驾驶机动车。
阶段禁止
-/
def check_c558358b5288_18 : Clause := .ban "饮酒、服用国家管制的精神药品或者麻醉药品后" "" "驾驶机动车"
theorem rule_c558358b5288_18 (f : Key → Fact) :
    evaluate check_c558358b5288_18 f = .opposed ↔ Opposed check_c558358b5288_18 f :=
  opposed_iff _ _
example : probes check_c558358b5288_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
