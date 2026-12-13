import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第四条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会根据省长的提名，决定副省长的个别任免。
活动期间的办理记录
-/
def check_ee171fc82013_4 : Rule :=
  ⟨"在省人民代表大会闭会", "省人民代表大会常务委员会根据省长的提名，决定副省长的个别任免", .within⟩
theorem rule_ee171fc82013_4 (e : Evidence) :
    recordedInPhase check_ee171fc82013_4 e = true ↔ e.sameCase = true ∧
    e.context check_ee171fc82013_4.anchor = .yes ∧ e.occurrence check_ee171fc82013_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ee171fc82013_4.mode e = true :=
  timing_iff check_ee171fc82013_4 e
example : tests check_ee171fc82013_4 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十条（节选）　在省人民代表大会闭会期间，省人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，由省人民代表大会常务委员会从省人民检察院副检察长中决定代理检察长的人选，并由省人民代表大会常务委员会和省人民检察院分别报全国人民代表大会常务委员会和最高人民检察院备案。
活动期间的办理记录
-/
def check_ee171fc82013_10 : Rule :=
  ⟨"在省人民代表大会闭会", "省人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，由省人民代表大会常务委员会从省人民检察院副检察长中决定代理检察长的人选，并由省人民代表大会常务委员会和省人民检察院分别报全国人民代表大会常务委员会和最高人民检察院备案", .within⟩
theorem rule_ee171fc82013_10 (e : Evidence) :
    recordedInPhase check_ee171fc82013_10 e = true ↔ e.sameCase = true ∧
    e.context check_ee171fc82013_10.anchor = .yes ∧ e.occurrence check_ee171fc82013_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ee171fc82013_10.mode e = true :=
  timing_iff check_ee171fc82013_10 e
example : tests check_ee171fc82013_10 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第七条（节选）　因家庭经济困难不能承担或者不能完全承担筹资任务的农户，以及因病、伤残或者其他原因不能承担或者不能完全承担筹劳任务的村民可以提出申请，经村民会议或者村民代表会议讨论通过后，给予减免。
指定事件之后的办理记录
-/
def check_56059db365a8_7 : Rule :=
  ⟨"因家庭经济困难不能承担或者不能完全承担筹资任务的农户，以及因病、伤残或者其他原因不能承担或者不能完全承担筹劳任务的村民可以提出申请，经村民会议或者村民代表会议讨论通过", "给予减免", .after⟩
theorem rule_56059db365a8_7 (e : Evidence) :
    recordedInPhase check_56059db365a8_7 e = true ↔ e.sameCase = true ∧
    e.context check_56059db365a8_7.anchor = .yes ∧ e.occurrence check_56059db365a8_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_56059db365a8_7.mode e = true :=
  timing_iff check_56059db365a8_7 e
example : tests check_56059db365a8_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十五条（节选）　龙虎山管委会应当在听取有关部门、单位的意见后，对水岩、象鼻山、崖墓群、天师府、仙人城、排衙石、无蚊村、马祖岩、正一观、大上清宫、上清古镇、天师墓群等重要景观，制定相应的保护措施，实行严格保护。
指定事件之后的办理记录
-/
def check_f49e4e0b1b01_15 : Rule :=
  ⟨"龙虎山管委会应当在听取有关部门、单位的意见", "对水岩、象鼻山、崖墓群、天师府、仙人城、排衙石、无蚊村、马祖岩、正一观、大上清宫、上清古镇、天师墓群等重要景观，制定相应的保护措施，实行严格保护", .after⟩
theorem rule_f49e4e0b1b01_15 (e : Evidence) :
    recordedInPhase check_f49e4e0b1b01_15 e = true ↔ e.sameCase = true ∧
    e.context check_f49e4e0b1b01_15.anchor = .yes ∧ e.occurrence check_f49e4e0b1b01_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f49e4e0b1b01_15.mode e = true :=
  timing_iff check_f49e4e0b1b01_15 e
example : tests check_f49e4e0b1b01_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
