import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第三十四条（节选）　（三）运输，是指从瓶装燃气充装站将充装完成的瓶装燃气运到瓶装燃气供应站的行为。
分项释义同一对象核对
-/
def check_ad0bf28ba75d_34 : Rule :=
  ⟨"运输", "从瓶装燃气充装站将充装完成的瓶装燃气运到瓶装燃气供应站", "行为", none⟩
theorem rule_ad0bf28ba75d_34 (e : Evidence) :
    positive (review check_ad0bf28ba75d_34 e) ↔ confirmed check_ad0bf28ba75d_34 e :=
  positive_iff check_ad0bf28ba75d_34 e
example : tests check_ad0bf28ba75d_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
