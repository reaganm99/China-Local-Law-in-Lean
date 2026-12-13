import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十六条（节选）　工会发现用人单位违章指挥、强令工人冒险作业，有权提出立即停止作业的建议；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f8df0f15a1_16 : Rule :=
  ⟨"工会发现用人单位违章指挥、强令工人冒险作业，", "本分句依上下文确定的适用主体", "", "提出立即停止作业的建议", .right⟩
theorem rule_48f8df0f15a1_16 (e : Evidence) :
    review check_48f8df0f15a1_16 e = outcome check_48f8df0f15a1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f8df0f15a1_16.context = .yes ∧ e.party check_48f8df0f15a1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f8df0f15a1_16.action = .yes ∧ qualification check_48f8df0f15a1_16 e = .yes :=
  review_iff check_48f8df0f15a1_16 e
example : tests check_48f8df0f15a1_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十七条（节选）　工会依法参加有关行政部门对伤亡事故和其他严重危害职工安全、健康问题的调查处理，提出意见，并有权要求追究有关责任人和直接主管人员的法律责任。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f8df0f15a1_17 : Rule :=
  ⟨"工会依法参加有关行政部门对伤亡事故和其他严重危害职工安全、健康问题的调查处理，提出意见，并", "本分句依上下文确定的适用主体", "", "要求追究有关责任人和直接主管人员的法律责任", .right⟩
theorem rule_48f8df0f15a1_17 (e : Evidence) :
    review check_48f8df0f15a1_17 e = outcome check_48f8df0f15a1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f8df0f15a1_17.context = .yes ∧ e.party check_48f8df0f15a1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f8df0f15a1_17.action = .yes ∧ qualification check_48f8df0f15a1_17 e = .yes :=
  review_iff check_48f8df0f15a1_17 e
example : tests check_48f8df0f15a1_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十八条（节选）　工会对违反劳动法律、法规，侵犯劳动者合法权益的行为，可以通过新闻媒体进行披露。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f8df0f15a1_18 : Rule :=
  ⟨"工会对违反劳动法律、法规，侵犯劳动者合法权益的行为，", "本分句依上下文确定的适用主体", "", "通过新闻媒体进行披露", .choice⟩
theorem rule_48f8df0f15a1_18 (e : Evidence) :
    review check_48f8df0f15a1_18 e = outcome check_48f8df0f15a1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f8df0f15a1_18.context = .yes ∧ e.party check_48f8df0f15a1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f8df0f15a1_18.action = .yes ∧ qualification check_48f8df0f15a1_18 e = .yes :=
  review_iff check_48f8df0f15a1_18 e
example : tests check_48f8df0f15a1_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第三十一条（节选）　在直径六百毫米以上的排水管道、污水输送干线管道、泵站、污水处理设施保护范围内从事前款可能影响设施安全施工作业的，在作业前应当向排水行政主管部门报送设施保护方案。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5a38bfea25f_31 : Rule :=
  ⟨"在直径六百毫米以上的排水管道、污水输送干线管道、泵站、污水处理设施保护范围内从事前款可能影响设施安全施工作业的，在作业前", "本分句依上下文确定的适用主体", "", "向排水行政主管部门报送设施保护方案", .duty⟩
theorem rule_a5a38bfea25f_31 (e : Evidence) :
    review check_a5a38bfea25f_31 e = outcome check_a5a38bfea25f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5a38bfea25f_31.context = .yes ∧ e.party check_a5a38bfea25f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5a38bfea25f_31.action = .yes ∧ qualification check_a5a38bfea25f_31 e = .yes :=
  review_iff check_a5a38bfea25f_31 e
example : tests check_a5a38bfea25f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第七条（节选）　个人、组织开展数据处理活动、行使相关数据权益，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bbd1aecc70a7_7 : Rule :=
  ⟨"个人、组织开展数据处理活动、行使相关数据权益，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德", .duty⟩
theorem rule_bbd1aecc70a7_7 (e : Evidence) :
    review check_bbd1aecc70a7_7 e = outcome check_bbd1aecc70a7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbd1aecc70a7_7.context = .yes ∧ e.party check_bbd1aecc70a7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbd1aecc70a7_7.action = .yes ∧ qualification check_bbd1aecc70a7_7 e = .yes :=
  review_iff check_bbd1aecc70a7_7 e
example : tests check_bbd1aecc70a7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十八条（节选）　公民应当文明上网，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff3fe3fcde9a_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明上网", .duty⟩
theorem rule_ff3fe3fcde9a_18 (e : Evidence) :
    review check_ff3fe3fcde9a_18 e = outcome check_ff3fe3fcde9a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3fe3fcde9a_18.context = .yes ∧ e.party check_ff3fe3fcde9a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3fe3fcde9a_18.action = .yes ∧ qualification check_ff3fe3fcde9a_18 e = .yes :=
  review_iff check_ff3fe3fcde9a_18 e
example : tests check_ff3fe3fcde9a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十九条（节选）　前款规定设施的管理单位应当加强日常检查，保证设施完好、整洁有序、使用正常。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff3fe3fcde9a_29 : Rule :=
  ⟨"本条适用范围与共同条件", "前款规定设施的管理单位", "", "加强日常检查，保证设施完好、整洁有序、使用正常", .duty⟩
theorem rule_ff3fe3fcde9a_29 (e : Evidence) :
    review check_ff3fe3fcde9a_29 e = outcome check_ff3fe3fcde9a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3fe3fcde9a_29.context = .yes ∧ e.party check_ff3fe3fcde9a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3fe3fcde9a_29.action = .yes ∧ qualification check_ff3fe3fcde9a_29 e = .yes :=
  review_iff check_ff3fe3fcde9a_29 e
example : tests check_ff3fe3fcde9a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十三条（节选）　旅行社不得将旅游客运业务交给不符合前款要求的车辆和船舶承担旅游运输。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd78f67ece92_43 : Rule :=
  ⟨"旅行社", "本分句依上下文确定的适用主体", "", "将旅游客运业务交给不符合前款要求的车辆和船舶承担旅游运输", .ban⟩
theorem rule_fd78f67ece92_43 (e : Evidence) :
    review check_fd78f67ece92_43 e = outcome check_fd78f67ece92_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd78f67ece92_43.context = .yes ∧ e.party check_fd78f67ece92_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd78f67ece92_43.action = .yes ∧ qualification check_fd78f67ece92_43 e = .yes :=
  review_iff check_fd78f67ece92_43 e
example : tests check_fd78f67ece92_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
