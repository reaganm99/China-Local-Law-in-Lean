import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十七条（节选）　专项工作评议结束后，对严格执法、政绩突出、整改落实好的单位，自治区人民代表大会常务委员会或自治区人民政府可给予表彰。
指定事件之后的办理记录
-/
def check_015693da6be6_17 : Rule :=
  ⟨"专项工作评议结束", "对严格执法、政绩突出、整改落实好的单位，自治区人民代表大会常务委员会或自治区人民政府可给予表彰", .after⟩
theorem rule_015693da6be6_17 (e : Evidence) :
    recordedInPhase check_015693da6be6_17 e = true ↔ e.sameCase = true ∧
    e.context check_015693da6be6_17.anchor = .yes ∧ e.occurrence check_015693da6be6_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_015693da6be6_17.mode e = true :=
  timing_iff check_015693da6be6_17 e
example : tests check_015693da6be6_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十八条（节选）　自治区人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告后，再由主任会议提请常务委员会会议审议。
指定事件之后的办理记录
-/
def check_fa0928595963_18 : Rule :=
  ⟨"自治区人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告", "再由主任会议提请常务委员会会议审议", .after⟩
theorem rule_fa0928595963_18 (e : Evidence) :
    recordedInPhase check_fa0928595963_18 e = true ↔ e.sameCase = true ∧
    e.context check_fa0928595963_18.anchor = .yes ∧ e.occurrence check_fa0928595963_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fa0928595963_18.mode e = true :=
  timing_iff check_fa0928595963_18 e
example : tests check_fa0928595963_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十四条（节选）　经主席团决定不列入本次会议议程的议案，交有关的专门委员会在自治区人民代表大会闭会后审议并提出审议结果报告，经自治区人民代表大会常务委员会审议通过后，以适当形式向代表反馈，并印发自治区人民代表大会下次会议。
指定事件之后的办理记录
-/
def check_e0f536742ce6_34 : Rule :=
  ⟨"经主席团决定不列入本次会议议程的议案，交有关的专门委员会在自治区人民代表大会闭会后审议并提出审议结果报告，经自治区人民代表大会常务委员会审议通过", "以适当形式向代表反馈，并印发自治区人民代表大会下次会议", .after⟩
theorem rule_e0f536742ce6_34 (e : Evidence) :
    recordedInPhase check_e0f536742ce6_34 e = true ↔ e.sameCase = true ∧
    e.context check_e0f536742ce6_34.anchor = .yes ∧ e.occurrence check_e0f536742ce6_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e0f536742ce6_34.mode e = true :=
  timing_iff check_e0f536742ce6_34 e
example : tests check_e0f536742ce6_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十九条（节选）　投票结束后，由选民或者代表推荐的监票人、计票人和选举委员会或者人民代表大会主席团的人员，将投票人数和票数加以核对，作出记录，并由选举大会主持人、监票人、计票人签字。
指定事件之后的办理记录
-/
def check_758e72528b0c_49 : Rule :=
  ⟨"投票结束", "由选民或者代表推荐的监票人、计票人和选举委员会或者人民代表大会主席团的人员，将投票人数和票数加以核对，作出记录，并由选举大会主持人、监票人、计票人签字", .after⟩
theorem rule_758e72528b0c_49 (e : Evidence) :
    recordedInPhase check_758e72528b0c_49 e = true ↔ e.sameCase = true ∧
    e.context check_758e72528b0c_49.anchor = .yes ∧ e.occurrence check_758e72528b0c_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_758e72528b0c_49.mode e = true :=
  timing_iff check_758e72528b0c_49 e
example : tests check_758e72528b0c_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十七条（节选）　经国家或者自治区审定通过的农作物、林木和草品种，由国务院或者自治区人民政府农业农村、林业和草原主管部门公告后，方可在适宜生态区域内推广。
指定事件之后的办理记录
-/
def check_ff32757226c4_17 : Rule :=
  ⟨"经国家或者自治区审定通过的农作物、林木和草品种，由国务院或者自治区人民政府农业农村、林业和草原主管部门公告", "方可在适宜生态区域内推广", .after⟩
theorem rule_ff32757226c4_17 (e : Evidence) :
    recordedInPhase check_ff32757226c4_17 e = true ↔ e.sameCase = true ∧
    e.context check_ff32757226c4_17.anchor = .yes ∧ e.occurrence check_ff32757226c4_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ff32757226c4_17.mode e = true :=
  timing_iff check_ff32757226c4_17 e
example : tests check_ff32757226c4_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十九条（节选）　投票结束后，由唱票人、监票人、计票人将所有票箱集中到选举大会会场当众开箱，当场核票，当场唱票，当场计票，作出记录，并经监票人签字存档。
指定事件之后的办理记录
-/
def check_86caae73d734_29 : Rule :=
  ⟨"投票结束", "由唱票人、监票人、计票人将所有票箱集中到选举大会会场当众开箱，当场核票，当场唱票，当场计票，作出记录，并经监票人签字存档", .after⟩
theorem rule_86caae73d734_29 (e : Evidence) :
    recordedInPhase check_86caae73d734_29 e = true ↔ e.sameCase = true ∧
    e.context check_86caae73d734_29.anchor = .yes ∧ e.occurrence check_86caae73d734_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_86caae73d734_29.mode e = true :=
  timing_iff check_86caae73d734_29 e
example : tests check_86caae73d734_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
