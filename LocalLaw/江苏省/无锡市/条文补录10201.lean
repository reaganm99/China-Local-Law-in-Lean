import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十四条（节选）　违反本条例第二十七条第二款规定的，没收违法所得，并处违法所得百分之五十以上三倍以下的罚款。
同版引款前件
-/
def check_c211ec5f449d_34 : Rule :=
  ⟨⟨"c211ec5f449d", 27, 2, 0⟩, "没收违法所得，并处违法所得百分之五十以上三倍以下的罚款"⟩
theorem rule_c211ec5f449d_34 (e : Evidence) :
    review check_c211ec5f449d_34 e = .triggerMatched ↔
      e.basis = check_c211ec5f449d_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c211ec5f449d_34.remainder = .yes :=
  trigger_iff check_c211ec5f449d_34 e
example : tests check_c211ec5f449d_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十三条（节选）　违反本条例第二十九条第二款规定，在非指定区域垂钓、游泳的，由景区管理机构责令其停止违法行为，可以处以二百元罚款。
同版引款前件
-/
def check_1c39d13e45bf_33 : Rule :=
  ⟨⟨"1c39d13e45bf", 29, 2, 0⟩, "在非指定区域垂钓、游泳的，由景区管理机构责令其停止违法行为，可以处以二百元罚款"⟩
theorem rule_1c39d13e45bf_33 (e : Evidence) :
    review check_1c39d13e45bf_33 e = .triggerMatched ↔
      e.basis = check_1c39d13e45bf_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1c39d13e45bf_33.remainder = .yes :=
  trigger_iff check_1c39d13e45bf_33 e
example : tests check_1c39d13e45bf_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
