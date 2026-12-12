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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第八条（节选）　开封古城保护相关规划需要报送省人民政府批准的，应当首先提请市人民代表大会常务委员会审议。
条件义务
-/
def check_fdace2a45291_8 : Clause := .duty "开封古城保护相关规划需要报送省人民政府批准的" "" "首先提请市人民代表大会常务委员会审议"
theorem rule_fdace2a45291_8 (f : Key → Fact) :
    evaluate check_fdace2a45291_8 f = .opposed ↔ Opposed check_fdace2a45291_8 f :=
  opposed_iff _ _
example : probes check_fdace2a45291_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十四条（节选）　受条件限制需要采用架空或者沿墙敷设方式的，应当进行隐蔽和美化处理。
条件义务
-/
def check_fdace2a45291_34 : Clause := .duty "受条件限制需要采用架空或者沿墙敷设方式的" "" "进行隐蔽和美化处理"
theorem rule_fdace2a45291_34 (f : Key → Fact) :
    evaluate check_fdace2a45291_34 f = .opposed ↔ Opposed check_fdace2a45291_34 f :=
  opposed_iff _ _
example : probes check_fdace2a45291_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十七条（节选）　捐赠财产、出资建设和无偿移交中小学校、幼儿园的，应当依法给予优惠、奖励、表彰。
条件义务
-/
def check_07ae270b0e0c_17 : Clause := .duty "捐赠财产、出资建设和无偿移交中小学校、幼儿园的" "" "依法给予优惠、奖励、表彰"
theorem rule_07ae270b0e0c_17 (f : Key → Fact) :
    evaluate check_07ae270b0e0c_17 f = .opposed ↔ Opposed check_07ae270b0e0c_17 f :=
  opposed_iff _ _
example : probes check_07ae270b0e0c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十七条（节选）　配建中小学校、幼儿园不符合相关标准和规范要求的，建设单位应当及时整改。
条件义务
-/
def check_07ae270b0e0c_27 : Clause := .duty "配建中小学校、幼儿园不符合相关标准和规范要求的" "建设单位" "及时整改"
theorem rule_07ae270b0e0c_27 (f : Key → Fact) :
    evaluate check_07ae270b0e0c_27 f = .opposed ↔ Opposed check_07ae270b0e0c_27 f :=
  opposed_iff _ _
example : probes check_07ae270b0e0c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十四条（节选）　依据法律政策或者现实条件无法解决的，应当及时告知经营主体并说明情况。
条件义务
-/
def check_d65569935e14_34 : Clause := .duty "依据法律政策或者现实条件无法解决的" "" "及时告知经营主体并说明情况"
theorem rule_d65569935e14_34 (f : Key → Fact) :
    evaluate check_d65569935e14_34 f = .opposed ↔ Opposed check_d65569935e14_34 f :=
  opposed_iff _ _
example : probes check_d65569935e14_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十二条（节选）　出现损坏的，应当在规定时间内修复。
条件义务
-/
def check_9c5f62fb3172_12 : Clause := .duty "出现损坏的" "" "在规定时间内修复"
theorem rule_9c5f62fb3172_12 (f : Key → Fact) :
    evaluate check_9c5f62fb3172_12 f = .opposed ↔ Opposed check_9c5f62fb3172_12 f :=
  opposed_iff _ _
example : probes check_9c5f62fb3172_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十六条（节选）　绿地、绿化带损坏或者行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_9c5f62fb3172_16 : Clause := .duty "绿地、绿化带损坏或者行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_9c5f62fb3172_16 (f : Key → Fact) :
    evaluate check_9c5f62fb3172_16 f = .opposed ↔ Opposed check_9c5f62fb3172_16 f :=
  opposed_iff _ _
example : probes check_9c5f62fb3172_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十条（节选）　出现污损、破损、残缺的，应当及时清洗、维修、更换或者拆除。
条件义务
-/
def check_9c5f62fb3172_20 : Clause := .duty "出现污损、破损、残缺的" "" "及时清洗、维修、更换或者拆除"
theorem rule_9c5f62fb3172_20 (f : Key → Fact) :
    evaluate check_9c5f62fb3172_20 f = .opposed ↔ Opposed check_9c5f62fb3172_20 f :=
  opposed_iff _ _
example : probes check_9c5f62fb3172_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第二十七条（节选）　设置管线对树木生长有影响的，建设单位应当采取保护措施。
条件义务
-/
def check_025ff1eca78b_27 : Clause := .duty "设置管线对树木生长有影响的" "建设单位" "采取保护措施"
theorem rule_025ff1eca78b_27 (f : Key → Fact) :
    evaluate check_025ff1eca78b_27 f = .opposed ↔ Opposed check_025ff1eca78b_27 f :=
  opposed_iff _ _
example : probes check_025ff1eca78b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十三条（节选）　影响安全的，应当设立围栏等安全设施。
条件义务
-/
def check_025ff1eca78b_33 : Clause := .duty "影响安全的" "" "设立围栏等安全设施"
theorem rule_025ff1eca78b_33 (f : Key → Fact) :
    evaluate check_025ff1eca78b_33 f = .opposed ↔ Opposed check_025ff1eca78b_33 f :=
  opposed_iff _ _
example : probes check_025ff1eca78b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第二十四条（节选）　对河湖沿岸水工程设施造成损害或者造成河湖淤积的，建设单位应当负责修复、清淤或者承担维修费用。
条件义务
-/
def check_f8defeea56dd_24 : Clause := .duty "对河湖沿岸水工程设施造成损害或者造成河湖淤积的" "建设单位" "负责修复、清淤或者承担维修费用"
theorem rule_f8defeea56dd_24 (f : Key → Fact) :
    evaluate check_f8defeea56dd_24 f = .opposed ↔ Opposed check_f8defeea56dd_24 f :=
  opposed_iff _ _
example : probes check_f8defeea56dd_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十七条（节选）　建设项目的海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_572b128e372c_17 : Clause := .ban "建设项目的海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_572b128e372c_17 (f : Key → Fact) :
    evaluate check_572b128e372c_17 f = .opposed ↔ Opposed check_572b128e372c_17 f :=
  opposed_iff _ _
example : probes check_572b128e372c_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十二条（节选）　对沿岸水工程设施造成损害或者造成河湖淤积的，建设单位应当负责修复、清淤或者承担维修费用。
条件义务
-/
def check_f66a9407ccef_22 : Clause := .duty "对沿岸水工程设施造成损害或者造成河湖淤积的" "建设单位" "负责修复、清淤或者承担维修费用"
theorem rule_f66a9407ccef_22 (f : Key → Fact) :
    evaluate check_f66a9407ccef_22 f = .opposed ↔ Opposed check_f66a9407ccef_22 f :=
  opposed_iff _ _
example : probes check_f66a9407ccef_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
