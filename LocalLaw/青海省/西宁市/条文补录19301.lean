import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十七条（节选）　逾期未整改的，责令赔偿所造成的损失，可以并处所造成损失二倍以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_57a001b8b52d_17 : Rule :=
  ⟨"逾期未整改的", "责令赔偿所造成的损失，可以并处所造成损失二倍以下的罚款", .impose⟩
theorem rule_57a001b8b52d_17 (e : Evidence) :
    inspectCase check_57a001b8b52d_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57a001b8b52d_17.situation = .yes ∧ e.responseScope check_57a001b8b52d_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57a001b8b52d_17.branch e = .yes ∧
    e.record check_57a001b8b52d_17.branch check_57a001b8b52d_17.response = .yes :=
  documented_iff check_57a001b8b52d_17 e
example : tests check_57a001b8b52d_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十九条（节选）　行政执法部门违法曝光国家秘密、商业秘密、未成年人个人信息、个人隐私，侵害公民、法人或者其他组织合法权益的，依法承担停止侵害、消除影响等法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_c36ce0762149_59 : Rule :=
  ⟨"行政执法部门违法曝光国家秘密、商业秘密、未成年人个人信息、个人隐私，侵害公民、法人或者其他组织合法权益的", "依法承担停止侵害、消除影响等法律责任", .liability⟩
theorem rule_c36ce0762149_59 (e : Evidence) :
    inspectCase check_c36ce0762149_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c36ce0762149_59.situation = .yes ∧ e.responseScope check_c36ce0762149_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c36ce0762149_59.branch e = .yes ∧
    e.record check_c36ce0762149_59.branch check_c36ce0762149_59.response = .yes :=
  documented_iff check_c36ce0762149_59 e
example : tests check_c36ce0762149_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
