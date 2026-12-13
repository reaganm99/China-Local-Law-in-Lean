import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十九条（节选）　拒不改正的，由动物卫生监督机构代作处理，所需处理费用由养犬人承担，可以处五百元罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c11c48ceb4c5_19 : Rule :=
  ⟨"拒不改正的，由动物卫生监督机构代作处理，所需处理费用由养犬人承担，", "本分句依上下文确定的适用主体", "", "处五百元罚款", .choice⟩
theorem rule_c11c48ceb4c5_19 (e : Evidence) :
    review check_c11c48ceb4c5_19 e = outcome check_c11c48ceb4c5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c11c48ceb4c5_19.context = .yes ∧ e.party check_c11c48ceb4c5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c11c48ceb4c5_19.action = .yes ∧ qualification check_c11c48ceb4c5_19 e = .yes :=
  review_iff check_c11c48ceb4c5_19 e
example : tests check_c11c48ceb4c5_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十一条（节选）　已经进站的，地铁运营单位应当责令其出站；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cf88e5d32b3_41 : Rule :=
  ⟨"已经进站的", "地铁运营单位", "", "责令其出站", .duty⟩
theorem rule_7cf88e5d32b3_41 (e : Evidence) :
    review check_7cf88e5d32b3_41 e = outcome check_7cf88e5d32b3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf88e5d32b3_41.context = .yes ∧ e.party check_7cf88e5d32b3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf88e5d32b3_41.action = .yes ∧ qualification check_7cf88e5d32b3_41 e = .yes :=
  review_iff check_7cf88e5d32b3_41 e
example : tests check_7cf88e5d32b3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十五条（节选）　在湿地范围内开展生态旅游、生态养殖和生态种植等湿地资源利用活动，应当符合湿地保护规划要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72b2a6ac4a80_25 : Rule :=
  ⟨"在湿地范围内开展生态旅游、生态养殖和生态种植等湿地资源利用活动，", "本分句依上下文确定的适用主体", "", "符合湿地保护规划要求", .duty⟩
theorem rule_72b2a6ac4a80_25 (e : Evidence) :
    review check_72b2a6ac4a80_25 e = outcome check_72b2a6ac4a80_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b2a6ac4a80_25.context = .yes ∧ e.party check_72b2a6ac4a80_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b2a6ac4a80_25.action = .yes ∧ qualification check_72b2a6ac4a80_25 e = .yes :=
  review_iff check_72b2a6ac4a80_25 e
example : tests check_72b2a6ac4a80_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十七条（节选）　不具备成立业主大会条件的物业管理区域，或者具备成立业主大会条件而未成立，且经街道办事处、乡镇人民政府指导后仍不能成立的物业管理区域可以由街道办事处、乡镇人民政府指导物业管理区域所在地的居（村）民委员会临时代行业主委员会职责，或者组织成立物业管理委员会临时代行业主委员会职责。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_81d0ef21968e_27 : Rule :=
  ⟨"不具备成立业主大会条件的物业管理区域，或者具备成立业主大会条件而未成立，且经街道办事处、乡镇人民政府指导后仍不能成立的物业管理区域", "本分句依上下文确定的适用主体", "", "由街道办事处、乡镇人民政府指导物业管理区域所在地的居（村）民委员会临时代行业主委员会职责，或者组织成立物业管理委员会临时代行业主委员会职责", .choice⟩
theorem rule_81d0ef21968e_27 (e : Evidence) :
    review check_81d0ef21968e_27 e = outcome check_81d0ef21968e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d0ef21968e_27.context = .yes ∧ e.party check_81d0ef21968e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d0ef21968e_27.action = .yes ∧ qualification check_81d0ef21968e_27 e = .yes :=
  review_iff check_81d0ef21968e_27 e
example : tests check_81d0ef21968e_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十九条（节选）　不得采集自然人的收入、存款、有价证券、商业保险、不动产和纳税数额信息。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7964b1f8de6f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采集自然人的收入、存款、有价证券、商业保险、不动产和纳税数额信息", .ban⟩
theorem rule_7964b1f8de6f_19 (e : Evidence) :
    review check_7964b1f8de6f_19 e = outcome check_7964b1f8de6f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7964b1f8de6f_19.context = .yes ∧ e.party check_7964b1f8de6f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7964b1f8de6f_19.action = .yes ∧ qualification check_7964b1f8de6f_19 e = .yes :=
  review_iff check_7964b1f8de6f_19 e
example : tests check_7964b1f8de6f_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
