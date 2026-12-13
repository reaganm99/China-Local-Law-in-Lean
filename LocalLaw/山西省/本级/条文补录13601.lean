import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十五条（节选）　省人民代表大会会议期间，大会设立议案审查委员会，在主席团领导下负责对代表议案进行审查，并提出审查报告。
活动期间的办理记录
-/
def check_fdab52b8d9b8_15 : Rule :=
  ⟨"省人民代表大会会议", "大会设立议案审查委员会，在主席团领导下负责对代表议案进行审查，并提出审查报告", .within⟩
theorem rule_fdab52b8d9b8_15 (e : Evidence) :
    recordedInPhase check_fdab52b8d9b8_15 e = true ↔ e.sameCase = true ∧
    e.context check_fdab52b8d9b8_15.anchor = .yes ∧ e.occurrence check_fdab52b8d9b8_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fdab52b8d9b8_15.mode e = true :=
  timing_iff check_fdab52b8d9b8_15 e
example : tests check_fdab52b8d9b8_15 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第五条（节选）　在省人民代表大会闭会期间，常务委员会根据主任会议的提名，任免专门委员会个别副主任委员和部分委员。
活动期间的办理记录
-/
def check_8e9e37f1adf5_5 : Rule :=
  ⟨"在省人民代表大会闭会", "常务委员会根据主任会议的提名，任免专门委员会个别副主任委员和部分委员", .within⟩
theorem rule_8e9e37f1adf5_5 (e : Evidence) :
    recordedInPhase check_8e9e37f1adf5_5 e = true ↔ e.sameCase = true ∧
    e.context check_8e9e37f1adf5_5.anchor = .yes ∧ e.occurrence check_8e9e37f1adf5_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8e9e37f1adf5_5.mode e = true :=
  timing_iff check_8e9e37f1adf5_5 e
example : tests check_8e9e37f1adf5_5 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第六条（节选）　在省人民代表大会闭会期间，常务委员会根据省长或者主任会议的提名，决定任免个别副省长。
活动期间的办理记录
-/
def check_8e9e37f1adf5_6 : Rule :=
  ⟨"在省人民代表大会闭会", "常务委员会根据省长或者主任会议的提名，决定任免个别副省长", .within⟩
theorem rule_8e9e37f1adf5_6 (e : Evidence) :
    recordedInPhase check_8e9e37f1adf5_6 e = true ↔ e.sameCase = true ∧
    e.context check_8e9e37f1adf5_6.anchor = .yes ∧ e.occurrence check_8e9e37f1adf5_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8e9e37f1adf5_6.mode e = true :=
  timing_iff check_8e9e37f1adf5_6 e
example : tests check_8e9e37f1adf5_6 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第二十四条（节选）　协商达成一致意见后，由双方共同或者委托一方起草工资集体合同草案，并在职工（代表）大会召开的七日前将工资集体合同草案提交职工代表或者全体职工。
指定事件之后的办理记录
-/
def check_fa111cf5f5b2_24 : Rule :=
  ⟨"协商达成一致意见", "由双方共同或者委托一方起草工资集体合同草案，并在职工（代表）大会召开的七日前将工资集体合同草案提交职工代表或者全体职工", .after⟩
theorem rule_fa111cf5f5b2_24 (e : Evidence) :
    recordedInPhase check_fa111cf5f5b2_24 e = true ↔ e.sameCase = true ∧
    e.context check_fa111cf5f5b2_24.anchor = .yes ∧ e.occurrence check_fa111cf5f5b2_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fa111cf5f5b2_24.mode e = true :=
  timing_iff check_fa111cf5f5b2_24 e
example : tests check_fa111cf5f5b2_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第十三条（节选）　城市供水单位依法登记注册后，方可从事经营活动。
指定事件之后的办理记录
-/
def check_30a492a1f802_13 : Rule :=
  ⟨"城市供水单位依法登记注册", "方可从事经营活动", .after⟩
theorem rule_30a492a1f802_13 (e : Evidence) :
    recordedInPhase check_30a492a1f802_13 e = true ↔ e.sameCase = true ∧
    e.context check_30a492a1f802_13.anchor = .yes ∧ e.occurrence check_30a492a1f802_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_30a492a1f802_13.mode e = true :=
  timing_iff check_30a492a1f802_13 e
example : tests check_30a492a1f802_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第九条（节选）　试用期满后，根据考核结果决定是否聘任。
指定事件之后的办理记录
-/
def check_5f6d882f3b18_9 : Rule :=
  ⟨"试用期满", "根据考核结果决定是否聘任", .after⟩
theorem rule_5f6d882f3b18_9 (e : Evidence) :
    recordedInPhase check_5f6d882f3b18_9 e = true ↔ e.sameCase = true ∧
    e.context check_5f6d882f3b18_9.anchor = .yes ∧ e.occurrence check_5f6d882f3b18_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5f6d882f3b18_9.mode e = true :=
  timing_iff check_5f6d882f3b18_9 e
example : tests check_5f6d882f3b18_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
