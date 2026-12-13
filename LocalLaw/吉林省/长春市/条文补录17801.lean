import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ba56b5dabdff_50 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_ba56b5dabdff_50 (e : Evidence) :
    review check_ba56b5dabdff_50 e = outcome check_ba56b5dabdff_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba56b5dabdff_50.context = .yes ∧ e.party check_ba56b5dabdff_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba56b5dabdff_50.action = .yes ∧ qualification check_ba56b5dabdff_50 e = .yes :=
  review_iff check_ba56b5dabdff_50 e
example : tests check_ba56b5dabdff_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第十条（节选）　在养犬重点管理区内禁止单位饲养犬只；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f608e370159b_10 : Rule :=
  ⟨"在养犬重点管理区内", "本分句依上下文确定的适用主体", "", "单位饲养犬只", .ban⟩
theorem rule_f608e370159b_10 (e : Evidence) :
    review check_f608e370159b_10 e = outcome check_f608e370159b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f608e370159b_10.context = .yes ∧ e.party check_f608e370159b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f608e370159b_10.action = .yes ∧ qualification check_f608e370159b_10 e = .yes :=
  review_iff check_f608e370159b_10 e
example : tests check_f608e370159b_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第十一条（节选）　犬只交易市场中交易的犬只应当遵守前款规定。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f608e370159b_11 : Rule :=
  ⟨"犬只交易市场中交易的犬只", "本分句依上下文确定的适用主体", "", "遵守前款规定", .duty⟩
theorem rule_f608e370159b_11 (e : Evidence) :
    review check_f608e370159b_11 e = outcome check_f608e370159b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f608e370159b_11.context = .yes ∧ e.party check_f608e370159b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f608e370159b_11.action = .yes ∧ qualification check_f608e370159b_11 e = .yes :=
  review_iff check_f608e370159b_11 e
example : tests check_f608e370159b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十一条（节选）　农业机械所有者的合法权益受法律保护，有权拒绝没有法律、法规、国务院授权的部门的决定或者省级人民政府规章规定依据的收费、集资；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a302beea501_21 : Rule :=
  ⟨"农业机械所有者的合法权益受法律保护，", "本分句依上下文确定的适用主体", "", "拒绝没有法律、法规、国务院授权的部门的决定或者省级人民政府规章规定依据的收费、集资", .right⟩
theorem rule_9a302beea501_21 (e : Evidence) :
    review check_9a302beea501_21 e = outcome check_9a302beea501_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a302beea501_21.context = .yes ∧ e.party check_9a302beea501_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a302beea501_21.action = .yes ∧ qualification check_9a302beea501_21 e = .yes :=
  review_iff check_9a302beea501_21 e
example : tests check_9a302beea501_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第七条（节选）　一切单位和个人都有保护永久基本农田的义务，并有权对侵占、破坏永久基本农田以及其他违反本条例的行为进行检举、控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ed6aa9107147_7 : Rule :=
  ⟨"一切单位和个人都有保护永久基本农田的义务，并", "本分句依上下文确定的适用主体", "", "对侵占、破坏永久基本农田以及其他违反本条例的行为进行检举、控告", .right⟩
theorem rule_ed6aa9107147_7 (e : Evidence) :
    review check_ed6aa9107147_7 e = outcome check_ed6aa9107147_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6aa9107147_7.context = .yes ∧ e.party check_ed6aa9107147_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6aa9107147_7.action = .yes ∧ qualification check_ed6aa9107147_7 e = .yes :=
  review_iff check_ed6aa9107147_7 e
example : tests check_ed6aa9107147_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十四条（节选）　其他单位和个人不得设置“120”呼叫电话或者其他任何形式的院前医疗急救呼叫电话。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce4d30c74586_14 : Rule :=
  ⟨"本条适用范围与共同条件", "其他单位和个人", "", "设置“120”呼叫电话或者其他任何形式的院前医疗急救呼叫电话", .ban⟩
theorem rule_ce4d30c74586_14 (e : Evidence) :
    review check_ce4d30c74586_14 e = outcome check_ce4d30c74586_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce4d30c74586_14.context = .yes ∧ e.party check_ce4d30c74586_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce4d30c74586_14.action = .yes ∧ qualification check_ce4d30c74586_14 e = .yes :=
  review_iff check_ce4d30c74586_14 e
example : tests check_ce4d30c74586_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十三条（节选）　未成年人的监护人应当学习家庭教育知识，以文明的方式进行家庭教育，依法履行监护和教育职责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b285b05dbf89_13 : Rule :=
  ⟨"未成年人的监护人", "本分句依上下文确定的适用主体", "", "学习家庭教育知识，以文明的方式进行家庭教育，依法履行监护和教育职责", .duty⟩
theorem rule_b285b05dbf89_13 (e : Evidence) :
    review check_b285b05dbf89_13 e = outcome check_b285b05dbf89_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b285b05dbf89_13.context = .yes ∧ e.party check_b285b05dbf89_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b285b05dbf89_13.action = .yes ∧ qualification check_b285b05dbf89_13 e = .yes :=
  review_iff check_b285b05dbf89_13 e
example : tests check_b285b05dbf89_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
