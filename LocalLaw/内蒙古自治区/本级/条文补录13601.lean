import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第六条（节选）　在自治区人民代表大会闭会期间，常务委员会根据自治区主席提名，决定自治区副主席的个别任免。
活动期间的办理记录
-/
def check_297a9f0ac344_6 : Rule :=
  ⟨"在自治区人民代表大会闭会", "常务委员会根据自治区主席提名，决定自治区副主席的个别任免", .within⟩
theorem rule_297a9f0ac344_6 (e : Evidence) :
    recordedInPhase check_297a9f0ac344_6 e = true ↔ e.sameCase = true ∧
    e.context check_297a9f0ac344_6.anchor = .yes ∧ e.occurrence check_297a9f0ac344_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_297a9f0ac344_6.mode e = true :=
  timing_iff check_297a9f0ac344_6 e
example : tests check_297a9f0ac344_6 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十二条（节选）　在自治区人民代表大会闭会期间，常务委员会根据主任会议提名，在本级代表中任命自治区人民代表大会专门委员会的个别副主任委员和部分委员。
活动期间的办理记录
-/
def check_297a9f0ac344_12 : Rule :=
  ⟨"在自治区人民代表大会闭会", "常务委员会根据主任会议提名，在本级代表中任命自治区人民代表大会专门委员会的个别副主任委员和部分委员", .within⟩
theorem rule_297a9f0ac344_12 (e : Evidence) :
    recordedInPhase check_297a9f0ac344_12 e = true ↔ e.sameCase = true ∧
    e.context check_297a9f0ac344_12.anchor = .yes ∧ e.occurrence check_297a9f0ac344_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_297a9f0ac344_12.mode e = true :=
  timing_iff check_297a9f0ac344_12 e
example : tests check_297a9f0ac344_12 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十五条（节选）　在自治区人民代表大会闭会期间，补选自治区出缺的全国人民代表大会代表，罢免个别全国人民代表大会代表，接受个别全国人民代表大会代表的辞职。
活动期间的办理记录
-/
def check_297a9f0ac344_15 : Rule :=
  ⟨"在自治区人民代表大会闭会", "补选自治区出缺的全国人民代表大会代表，罢免个别全国人民代表大会代表，接受个别全国人民代表大会代表的辞职", .within⟩
theorem rule_297a9f0ac344_15 (e : Evidence) :
    recordedInPhase check_297a9f0ac344_15 e = true ↔ e.sameCase = true ∧
    e.context check_297a9f0ac344_15.anchor = .yes ∧ e.occurrence check_297a9f0ac344_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_297a9f0ac344_15.mode e = true :=
  timing_iff check_297a9f0ac344_15 e
example : tests check_297a9f0ac344_15 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十九条（节选）　在自治区人民代表大会闭会期间，补选自治区出缺的全国人民代表大会代表，罢免个别代表，接受个别代表的辞职。
活动期间的办理记录
-/
def check_3f6593e7d9cb_19 : Rule :=
  ⟨"在自治区人民代表大会闭会", "补选自治区出缺的全国人民代表大会代表，罢免个别代表，接受个别代表的辞职", .within⟩
theorem rule_3f6593e7d9cb_19 (e : Evidence) :
    recordedInPhase check_3f6593e7d9cb_19 e = true ↔ e.sameCase = true ∧
    e.context check_3f6593e7d9cb_19.anchor = .yes ∧ e.occurrence check_3f6593e7d9cb_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3f6593e7d9cb_19.mode e = true :=
  timing_iff check_3f6593e7d9cb_19 e
example : tests check_3f6593e7d9cb_19 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七条（节选）　自治区人民代表大会会议举行前，召开预备会议。
指定事件之前的办理记录
-/
def check_f3c0ede61e6b_7 : Rule :=
  ⟨"自治区人民代表大会会议举行", "召开预备会议", .before⟩
theorem rule_f3c0ede61e6b_7 (e : Evidence) :
    recordedInPhase check_f3c0ede61e6b_7 e = true ↔ e.sameCase = true ∧
    e.context check_f3c0ede61e6b_7.anchor = .yes ∧ e.occurrence check_f3c0ede61e6b_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f3c0ede61e6b_7.mode e = true :=
  timing_iff check_f3c0ede61e6b_7 e
example : tests check_f3c0ede61e6b_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第三十一条（节选）　投票结束后，应当将所有投票箱密封后于当日集中到选举大会会场，由监票人、唱票人、计票人当众打开票箱，核对投票人数和票数，并公开唱票、计票。
指定事件之后的办理记录
-/
def check_701d4899eb57_31 : Rule :=
  ⟨"投票结束", "应当将所有投票箱密封后于当日集中到选举大会会场，由监票人、唱票人、计票人当众打开票箱，核对投票人数和票数，并公开唱票、计票", .after⟩
theorem rule_701d4899eb57_31 (e : Evidence) :
    recordedInPhase check_701d4899eb57_31 e = true ↔ e.sameCase = true ∧
    e.context check_701d4899eb57_31.anchor = .yes ∧ e.occurrence check_701d4899eb57_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_701d4899eb57_31.mode e = true :=
  timing_iff check_701d4899eb57_31 e
example : tests check_701d4899eb57_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第九条（节选）　苏木、乡、民族乡、镇人民代表大会会议举行前，应将开会的时间和会议审议的事项通知代表。
指定事件之前的办理记录
-/
def check_5f6b287f57d4_9 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会会议举行", "应将开会的时间和会议审议的事项通知代表", .before⟩
theorem rule_5f6b287f57d4_9 (e : Evidence) :
    recordedInPhase check_5f6b287f57d4_9 e = true ↔ e.sameCase = true ∧
    e.context check_5f6b287f57d4_9.anchor = .yes ∧ e.occurrence check_5f6b287f57d4_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5f6b287f57d4_9.mode e = true :=
  timing_iff check_5f6b287f57d4_9 e
example : tests check_5f6b287f57d4_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
