import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十七条（节选）　在市人民代表大会闭会期间，决定撤销个别副市长和由常务委员会任命的市人民政府其他组成人员，市监察委员会副主任、委员，市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，市人民检察院副检察长、检察委员会委员、检察员的职务。
活动期间的办理记录
-/
def check_1e6d29cf4ee6_17 : Rule :=
  ⟨"在市人民代表大会闭会", "决定撤销个别副市长和由常务委员会任命的市人民政府其他组成人员，市监察委员会副主任、委员，市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，市人民检察院副检察长、检察委员会委员、检察员的职务", .within⟩
theorem rule_1e6d29cf4ee6_17 (e : Evidence) :
    recordedInPhase check_1e6d29cf4ee6_17 e = true ↔ e.sameCase = true ∧
    e.context check_1e6d29cf4ee6_17.anchor = .yes ∧ e.occurrence check_1e6d29cf4ee6_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1e6d29cf4ee6_17.mode e = true :=
  timing_iff check_1e6d29cf4ee6_17 e
example : tests check_1e6d29cf4ee6_17 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十八条（节选）　在市人民代表大会闭会期间，补选市出缺的自治区人民代表大会代表，罢免个别代表，接受个别代表的辞职。
活动期间的办理记录
-/
def check_1e6d29cf4ee6_18 : Rule :=
  ⟨"在市人民代表大会闭会", "补选市出缺的自治区人民代表大会代表，罢免个别代表，接受个别代表的辞职", .within⟩
theorem rule_1e6d29cf4ee6_18 (e : Evidence) :
    recordedInPhase check_1e6d29cf4ee6_18 e = true ↔ e.sameCase = true ∧
    e.context check_1e6d29cf4ee6_18.anchor = .yes ∧ e.occurrence check_1e6d29cf4ee6_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1e6d29cf4ee6_18.mode e = true :=
  timing_iff check_1e6d29cf4ee6_18 e
example : tests check_1e6d29cf4ee6_18 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
