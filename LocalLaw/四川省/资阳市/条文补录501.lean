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

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十二条（节选）　山体修复治理责任人完成山体修复治理工作后，应当向自然资源和规划主管部门申请验收。
阶段义务
-/
def check_a770aac2e55d_22 : Clause := .duty "山体修复治理责任人完成山体修复治理工作后" "" "向自然资源和规划主管部门申请验收"
theorem rule_a770aac2e55d_22 (f : Key → Fact) :
    evaluate check_a770aac2e55d_22 f = .opposed ↔ Opposed check_a770aac2e55d_22 f :=
  opposed_iff _ _
example : probes check_a770aac2e55d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十四条（节选）　在山体修复治理过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_a770aac2e55d_24 : Clause := .ban "在山体修复治理过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_a770aac2e55d_24 (f : Key → Fact) :
    evaluate check_a770aac2e55d_24 f = .opposed ↔ Opposed check_a770aac2e55d_24 f :=
  opposed_iff _ _
example : probes check_a770aac2e55d_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十八条（节选）　立法项目库建立后，应当向社会公布。
阶段义务
-/
def check_463c8cd5aa99_18 : Clause := .duty "立法项目库建立后" "" "向社会公布"
theorem rule_463c8cd5aa99_18 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_18 f = .opposed ↔ Opposed check_463c8cd5aa99_18 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关市人民代表大会代表列席会议。
阶段义务
-/
def check_463c8cd5aa99_50 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关市人民代表大会代表列席会议"
theorem rule_463c8cd5aa99_50 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_50 f = .opposed ↔ Opposed check_463c8cd5aa99_50 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_463c8cd5aa99_58 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_463c8cd5aa99_58 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_58 f = .opposed ↔ Opposed check_463c8cd5aa99_58 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第八条（节选）　有关部门接到投诉、举报后，应当及时受理、处理并将处理结果向投诉人、举报人反馈。
阶段义务
-/
def check_7783ed141a44_8 : Clause := .duty "有关部门接到投诉、举报后" "" "及时受理、处理并将处理结果向投诉人、举报人反馈"
theorem rule_7783ed141a44_8 (f : Key → Fact) :
    evaluate check_7783ed141a44_8 f = .opposed ↔ Opposed check_7783ed141a44_8 f :=
  opposed_iff _ _
example : probes check_7783ed141a44_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十一条（节选）　市、县（区）人民政府在实施新城区建设和旧城区改造时，应当将农贸市场一并规划建设。
阶段义务
-/
def check_7783ed141a44_11 : Clause := .duty "市、县（区）人民政府在实施新城区建设和旧城区改造时" "" "将农贸市场一并规划建设"
theorem rule_7783ed141a44_11 (f : Key → Fact) :
    evaluate check_7783ed141a44_11 f = .opposed ↔ Opposed check_7783ed141a44_11 f :=
  opposed_iff _ _
example : probes check_7783ed141a44_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第二十五条（节选）　住宅物业的建设单位在房屋销售前，应当按照国家有关规定通过招投标方式选聘前期物业服务人。
阶段义务
-/
def check_8a1feecfd901_25 : Clause := .duty "住宅物业的建设单位在房屋销售前" "" "按照国家有关规定通过招投标方式选聘前期物业服务人"
theorem rule_8a1feecfd901_25 (f : Key → Fact) :
    evaluate check_8a1feecfd901_25 f = .opposed ↔ Opposed check_8a1feecfd901_25 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三十四条（节选）　当事件发生后，物业服务人应当积极配合有关单位开展调查核实。
阶段义务
-/
def check_8a1feecfd901_34 : Clause := .duty "当事件发生后" "物业服务人" "积极配合有关单位开展调查核实"
theorem rule_8a1feecfd901_34 (f : Key → Fact) :
    evaluate check_8a1feecfd901_34 f = .opposed ↔ Opposed check_8a1feecfd901_34 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三十九条（节选）　物业专有部分出现危害安全、影响外观、妨碍公共利益或者影响其他物业正常使用情形时，业主、物业使用人应当及时维修养护。
阶段义务
-/
def check_8a1feecfd901_39 : Clause := .duty "物业专有部分出现危害安全、影响外观、妨碍公共利益或者影响其他物业正常使用情形时" "业主、物业使用人" "及时维修养护"
theorem rule_8a1feecfd901_39 (f : Key → Fact) :
    evaluate check_8a1feecfd901_39 f = .opposed ↔ Opposed check_8a1feecfd901_39 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
