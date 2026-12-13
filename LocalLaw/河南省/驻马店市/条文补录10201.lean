import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第三十四条（节选）　违反本条例第九条第二款规定，擅自占用永久保护绿地的，责令限期退还、恢复原状，并按照所占绿地面积处每平方米一万元罚款。
同版引款前件
-/
def check_7b62e7946981_34 : Rule :=
  ⟨⟨"7b62e7946981", 9, 2, 0⟩, "擅自占用永久保护绿地的，责令限期退还、恢复原状，并按照所占绿地面积处每平方米一万元罚款"⟩
theorem rule_7b62e7946981_34 (e : Evidence) :
    review check_7b62e7946981_34 e = .triggerMatched ↔
      e.basis = check_7b62e7946981_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7b62e7946981_34.remainder = .yes :=
  trigger_iff check_7b62e7946981_34 e
example : tests check_7b62e7946981_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第三十六条（节选）　违反本条例第十九条第二款规定，建设单位未按要求对居住区绿地平面图进行公示的，责令限期改正，并处一万元罚款。
同版引款前件
-/
def check_7b62e7946981_36 : Rule :=
  ⟨⟨"7b62e7946981", 19, 2, 0⟩, "建设单位未按要求对居住区绿地平面图进行公示的，责令限期改正，并处一万元罚款"⟩
theorem rule_7b62e7946981_36 (e : Evidence) :
    review check_7b62e7946981_36 e = .triggerMatched ↔
      e.basis = check_7b62e7946981_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7b62e7946981_36.remainder = .yes :=
  trigger_iff check_7b62e7946981_36 e
example : tests check_7b62e7946981_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第三十八条（节选）　违反本条例第二十二条第一款规定，保护和管理责任人未尽到保护和管理责任造成绿地严重损害的，责令限期改正，并按照损害面积处每平方米五十元罚款。
同版引款前件
-/
def check_7b62e7946981_38 : Rule :=
  ⟨⟨"7b62e7946981", 22, 1, 0⟩, "保护和管理责任人未尽到保护和管理责任造成绿地严重损害的，责令限期改正，并按照损害面积处每平方米五十元罚款"⟩
theorem rule_7b62e7946981_38 (e : Evidence) :
    review check_7b62e7946981_38 e = .triggerMatched ↔
      e.basis = check_7b62e7946981_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7b62e7946981_38.remainder = .yes :=
  trigger_iff check_7b62e7946981_38 e
example : tests check_7b62e7946981_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第二十九条（节选）　违反本条例第十二条第二款规定的，由属地县级人民政府依法取缔。
同版引款前件
-/
def check_21aab0de83b8_29 : Rule :=
  ⟨⟨"21aab0de83b8", 12, 2, 0⟩, "由属地县级人民政府依法取缔"⟩
theorem rule_21aab0de83b8_29 (e : Evidence) :
    review check_21aab0de83b8_29 e = .triggerMatched ↔
      e.basis = check_21aab0de83b8_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_21aab0de83b8_29.remainder = .yes :=
  trigger_iff check_21aab0de83b8_29 e
example : tests check_21aab0de83b8_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
