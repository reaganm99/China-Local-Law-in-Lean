import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第五十二条（节选）　（二）道路测试，是指在测试路段或者区域进行的自动驾驶功能测试活动。
分项释义同一对象核对
-/
def check_f34818534d4b_52 : Rule :=
  ⟨"道路测试", "在测试路段或者区域进行", "自动驾驶功能测试活动", none⟩
theorem rule_f34818534d4b_52 (e : Evidence) :
    positive (review check_f34818534d4b_52 e) ↔ confirmed check_f34818534d4b_52 e :=
  positive_iff check_f34818534d4b_52 e
example : tests check_f34818534d4b_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
