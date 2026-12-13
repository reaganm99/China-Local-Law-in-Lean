import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十四条（节选）　违反本办法第二十三条第三款规定，
同一地方版本的明示违款条件
-/
def check_63e1be03f22c_34 : Rule :=
  ⟨⟨"63e1be03f22c", 23, 3, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_63e1be03f22c_34 (e : Evidence) :
    review check_63e1be03f22c_34 e = .triggerMatched ↔
      e.basis = check_63e1be03f22c_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_63e1be03f22c_34.remainder = .yes :=
  trigger_iff check_63e1be03f22c_34 e
example : tests check_63e1be03f22c_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十一条（节选）　违反本办法第七条第（九）项规定的，
同一地方版本的明示违项条件
-/
def check_bed1f4886268_81 : Rule :=
  ⟨⟨"bed1f4886268", 7, 0, 9⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_bed1f4886268_81 (e : Evidence) :
    review check_bed1f4886268_81 e = .triggerMatched ↔
      e.basis = check_bed1f4886268_81.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bed1f4886268_81.remainder = .yes :=
  trigger_iff check_bed1f4886268_81 e
example : tests check_bed1f4886268_81 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十条（节选）　违反本条例第四十五条规定，
同一地方版本的明示违条条件
-/
def check_b58c4cce1097_60 : Rule :=
  ⟨⟨"b58c4cce1097", 45, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_b58c4cce1097_60 (e : Evidence) :
    review check_b58c4cce1097_60 e = .triggerMatched ↔
      e.basis = check_b58c4cce1097_60.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b58c4cce1097_60.remainder = .yes :=
  trigger_iff check_b58c4cce1097_60 e
example : tests check_b58c4cce1097_60 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
