import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二十三条（节选）　违反本条例第十二条第二款规定，未办理养犬变更登记的，由城市管理行政执法部门处二百元罚款。
同版引款前件
-/
def check_039b165116c3_23 : Rule :=
  ⟨⟨"039b165116c3", 12, 2, 0⟩, "未办理养犬变更登记的，由城市管理行政执法部门处二百元罚款"⟩
theorem rule_039b165116c3_23 (e : Evidence) :
    review check_039b165116c3_23 e = .triggerMatched ↔
      e.basis = check_039b165116c3_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_039b165116c3_23.remainder = .yes :=
  trigger_iff check_039b165116c3_23 e
example : tests check_039b165116c3_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第二十一条（节选）　违反本条例第九条规定的，按照相关法律法规的规定予以处罚。
同版引条前件
-/
def check_5058bfab234b_21 : Rule :=
  ⟨⟨"5058bfab234b", 9, 0, 0⟩, "按照相关法律法规的规定予以处罚"⟩
theorem rule_5058bfab234b_21 (e : Evidence) :
    review check_5058bfab234b_21 e = .triggerMatched ↔
      e.basis = check_5058bfab234b_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5058bfab234b_21.remainder = .yes :=
  trigger_iff check_5058bfab234b_21 e
example : tests check_5058bfab234b_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第二十条（节选）　违反本条例第十三条规定的，依据有关法律法规规定处罚。
同版引条前件
-/
def check_acbcc32b65b7_20 : Rule :=
  ⟨⟨"acbcc32b65b7", 13, 0, 0⟩, "依据有关法律法规规定处罚"⟩
theorem rule_acbcc32b65b7_20 (e : Evidence) :
    review check_acbcc32b65b7_20 e = .triggerMatched ↔
      e.basis = check_acbcc32b65b7_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_acbcc32b65b7_20.remainder = .yes :=
  trigger_iff check_acbcc32b65b7_20 e
example : tests check_acbcc32b65b7_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
