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

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十六条（节选）　在报请市人民政府常务会议审议前，起草责任单位应当将法规草案及其说明送市人民代表大会有关的专门委员会、常务委员会法制工作机构征询意见。
阶段义务
-/
def check_d463517bf8b4_26 : Clause := .duty "在报请市人民政府常务会议审议前" "起草责任单位" "将法规草案及其说明送市人民代表大会有关的专门委员会、常务委员会法制工作机构征询意见"
theorem rule_d463517bf8b4_26 (f : Key → Fact) :
    evaluate check_d463517bf8b4_26 f = .opposed ↔ Opposed check_d463517bf8b4_26 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议。
阶段义务
-/
def check_d463517bf8b4_50 : Clause := .duty "专门委员会审议地方性法规案时" "" "召开全体会议审议"
theorem rule_d463517bf8b4_50 (f : Key → Fact) :
    evaluate check_d463517bf8b4_50 f = .opposed ↔ Opposed check_d463517bf8b4_50 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d463517bf8b4_51 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d463517bf8b4_51 (f : Key → Fact) :
    evaluate check_d463517bf8b4_51 f = .opposed ↔ Opposed check_d463517bf8b4_51 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十七条（节选）　城市绿化工程和建设项目附属绿化工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_76e0923632b9_17 : Clause := .duty "城市绿化工程和建设项目附属绿化工程竣工后" "建设单位" "依法组织验收"
theorem rule_76e0923632b9_17 (f : Key → Fact) :
    evaluate check_76e0923632b9_17 f = .opposed ↔ Opposed check_76e0923632b9_17 f :=
  opposed_iff _ _
example : probes check_76e0923632b9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十九条（节选）　居住区附属绿化工程竣工验收合格后，建设单位应当在该项目的显著位置公示绿地平面图。
阶段义务
-/
def check_76e0923632b9_19 : Clause := .duty "居住区附属绿化工程竣工验收合格后" "建设单位" "在该项目的显著位置公示绿地平面图"
theorem rule_76e0923632b9_19 (f : Key → Fact) :
    evaluate check_76e0923632b9_19 f = .opposed ↔ Opposed check_76e0923632b9_19 f :=
  opposed_iff _ _
example : probes check_76e0923632b9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十条（节选）　山体修复治理责任人在山体修复治理过程中，不得对修复治理区域周边的景观风貌和生态环境造成新的破坏。
阶段禁止
-/
def check_cff42ec3936d_30 : Clause := .ban "山体修复治理责任人在山体修复治理过程中" "" "对修复治理区域周边的景观风貌和生态环境造成新的破坏"
theorem rule_cff42ec3936d_30 (f : Key → Fact) :
    evaluate check_cff42ec3936d_30 f = .opposed ↔ Opposed check_cff42ec3936d_30 f :=
  opposed_iff _ _
example : probes check_cff42ec3936d_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十三条（节选）　在城市绿地修复过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_cff42ec3936d_43 : Clause := .ban "在城市绿地修复过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_cff42ec3936d_43 (f : Key → Fact) :
    evaluate check_cff42ec3936d_43 f = .opposed ↔ Opposed check_cff42ec3936d_43 f :=
  opposed_iff _ _
example : probes check_cff42ec3936d_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十八条（节选）　警务辅助人员开展工作时，应当统一着装、携带证件、佩戴统一的标识。
阶段义务
-/
def check_6e3f3fc1d996_28 : Clause := .duty "警务辅助人员开展工作时" "" "统一着装、携带证件、佩戴统一的标识"
theorem rule_6e3f3fc1d996_28 (f : Key → Fact) :
    evaluate check_6e3f3fc1d996_28 f = .opposed ↔ Opposed check_6e3f3fc1d996_28 f :=
  opposed_iff _ _
example : probes check_6e3f3fc1d996_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十九条（节选）　隐蔽工程在隐蔽前，施工单位应当通知建设单位和建设工程质量监督机构。
阶段义务
-/
def check_5e3af66f11c0_19 : Clause := .duty "隐蔽工程在隐蔽前" "施工单位" "通知建设单位和建设工程质量监督机构"
theorem rule_5e3af66f11c0_19 (f : Key → Fact) :
    evaluate check_5e3af66f11c0_19 f = .opposed ↔ Opposed check_5e3af66f11c0_19 f :=
  opposed_iff _ _
example : probes check_5e3af66f11c0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
