import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十七条（节选）　利用传统村落资源从事经营活动的，应当尊重村民意愿，并依法对权益分配等事项作出约定。
条件下的两项义务
-/
def check_7902e4e621f0_27 : Branch := ⟨.dd, "利用传统村落资源从事经营活动的", "", "尊重村民意愿", "依法对权益分配等事项作出约定"⟩
theorem rule_7902e4e621f0_27 (e) :
    evaluate check_7902e4e621f0_27 e = .opposed ↔ Violated check_7902e4e621f0_27 e :=
  conflict_iff _ _
example : tests check_7902e4e621f0_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_e412f7978218_33 : Branch := ⟨.d, "常务委员会会议审议地方性法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_e412f7978218_33 (e) :
    evaluate check_e412f7978218_33 e = .opposed ↔ Violated check_e412f7978218_33 e :=
  conflict_iff _ _
example : tests check_e412f7978218_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三十四条（节选）　任何单位和个人应当尊重市容环境卫生作业人员及其劳动，不得妨碍、阻挠其履行职责。
义务与禁止
-/
def check_a584eab4605a_34 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容环境卫生作业人员及其劳动", "妨碍、阻挠其履行职责"⟩
theorem rule_a584eab4605a_34 (e) :
    evaluate check_a584eab4605a_34 e = .opposed ↔ Violated check_a584eab4605a_34 e :=
  conflict_iff _ _
example : tests check_a584eab4605a_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十五条（节选）　任何单位和个人不得擅自改变居家养老服务用房的用途，不得挪用、侵占、损害或者擅自拆除。
两项禁止
-/
def check_30d928cca349_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变居家养老服务用房的用途", "挪用、侵占、损害或者擅自拆除"⟩
theorem rule_30d928cca349_15 (e) :
    evaluate check_30d928cca349_15 e = .opposed ↔ Violated check_30d928cca349_15 e :=
  conflict_iff _ _
example : tests check_30d928cca349_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十七条（节选）　居家养老服务机构及其从业人员应当维护老年人隐私和尊严，不得侵害老年人合法权益。
义务与禁止
-/
def check_30d928cca349_37 : Branch := ⟨.db, "", "居家养老服务机构及其从业人员", "维护老年人隐私和尊严", "侵害老年人合法权益"⟩
theorem rule_30d928cca349_37 (e) :
    evaluate check_30d928cca349_37 e = .opposed ↔ Violated check_30d928cca349_37 e :=
  conflict_iff _ _
example : tests check_30d928cca349_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第二十条（节选）　属于违法行为的，应当及时告知有关行政执法部门。
分句条件义务
-/
def check_7526da03158f_20 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关行政执法部门", ""⟩
theorem rule_7526da03158f_20 (e) :
    evaluate check_7526da03158f_20 e = .opposed ↔ Violated check_7526da03158f_20 e :=
  conflict_iff _ _
example : tests check_7526da03158f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第十七条（节选）　采用书面征求意见形式的，应当将征求意见书送达每一位业主；
分句条件义务
-/
def check_515ba591fc22_17 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书送达每一位业主", ""⟩
theorem rule_515ba591fc22_17 (e) :
    evaluate check_515ba591fc22_17 e = .opposed ↔ Violated check_515ba591fc22_17 e :=
  conflict_iff _ _
example : tests check_515ba591fc22_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十三条（节选）　业主委员会未及时组织修缮的，街道办事处、乡（镇）人民政府应当通知业主大会或者业主委员会限期组织修缮；
分句条件义务
-/
def check_515ba591fc22_53 : Branch := ⟨.d, "业主委员会未及时组织修缮的", "街道办事处、乡（镇）人民政府", "通知业主大会或者业主委员会限期组织修缮", ""⟩
theorem rule_515ba591fc22_53 (e) :
    evaluate check_515ba591fc22_53 e = .opposed ↔ Violated check_515ba591fc22_53 e :=
  conflict_iff _ _
example : tests check_515ba591fc22_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
