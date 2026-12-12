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

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十七条（节选）　重大建设活动报送审批前，应当经专家委员会论证、评审。
阶段义务
-/
def check_336cf44b95eb_27 : Clause := .duty "重大建设活动报送审批前" "" "经专家委员会论证、评审"
theorem rule_336cf44b95eb_27 (f : Key → Fact) :
    evaluate check_336cf44b95eb_27 f = .opposed ↔ Opposed check_336cf44b95eb_27 f :=
  opposed_iff _ _
example : probes check_336cf44b95eb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十八条（节选）　在修复治理过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_4fb45ad8b517_18 : Clause := .ban "在修复治理过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_4fb45ad8b517_18 (f : Key → Fact) :
    evaluate check_4fb45ad8b517_18 f = .opposed ↔ Opposed check_4fb45ad8b517_18 f :=
  opposed_iff _ _
example : probes check_4fb45ad8b517_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十九条（节选）　市、县级有关部门在批准涉及井盐历史文化的旅游项目时，应当征求同级文化行政主管部门意见。
阶段义务
-/
def check_15d61d2c412f_29 : Clause := .duty "市、县级有关部门在批准涉及井盐历史文化的旅游项目时" "" "征求同级文化行政主管部门意见"
theorem rule_15d61d2c412f_29 (f : Key → Fact) :
    evaluate check_15d61d2c412f_29 f = .opposed ↔ Opposed check_15d61d2c412f_29 f :=
  opposed_iff _ _
example : probes check_15d61d2c412f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ae10cae5e257_40 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ae10cae5e257_40 (f : Key → Fact) :
    evaluate check_ae10cae5e257_40 f = .opposed ↔ Opposed check_ae10cae5e257_40 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十八条（节选）　志愿服务组织依法开展志愿服务活动时，相关单位、组织应当提供便利并给予必要支持。
阶段义务
-/
def check_268e43b731d9_18 : Clause := .duty "志愿服务组织依法开展志愿服务活动时" "相关单位、组织" "提供便利并给予必要支持"
theorem rule_268e43b731d9_18 (f : Key → Fact) :
    evaluate check_268e43b731d9_18 f = .opposed ↔ Opposed check_268e43b731d9_18 f :=
  opposed_iff _ _
example : probes check_268e43b731d9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十一条（节选）　自然资源部门在核发建设工程规划许可证时，应当对物业服务用房、业主委员会用房的设计指标、位置和面积进行审核。
阶段义务
-/
def check_7e556fc8ed1b_11 : Clause := .duty "自然资源部门在核发建设工程规划许可证时" "" "对物业服务用房、业主委员会用房的设计指标、位置和面积进行审核"
theorem rule_7e556fc8ed1b_11 (f : Key → Fact) :
    evaluate check_7e556fc8ed1b_11 f = .opposed ↔ Opposed check_7e556fc8ed1b_11 f :=
  opposed_iff _ _
example : probes check_7e556fc8ed1b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十七条（节选）　建设单位在销售房屋时，应当将车位车库规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人。
阶段义务
-/
def check_7e556fc8ed1b_37 : Clause := .duty "建设单位在销售房屋时" "" "将车位车库规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人"
theorem rule_7e556fc8ed1b_37 (f : Key → Fact) :
    evaluate check_7e556fc8ed1b_37 f = .opposed ↔ Opposed check_7e556fc8ed1b_37 f :=
  opposed_iff _ _
example : probes check_7e556fc8ed1b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
