import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第三条（节选）　本条例所称仰韶文化遗址，是指本市行政区域内，以仰韶村遗址、庙底沟遗址、北阳平遗址群、窑头人马寨遗址、城烟遗址等为代表的新石器时代仰韶时期古文化遗址。
术语与末尾属类同一对象核对
-/
def check_249386732b22_3 : Rule :=
  ⟨"仰韶文化遗址", "本市行政区域内，以仰韶村遗址、庙底沟遗址、北阳平遗址群、窑头人马寨遗址、城烟遗址等为代表", "新石器时代仰韶时期古文化遗址", none⟩
theorem rule_249386732b22_3 (e : Evidence) :
    positive (review check_249386732b22_3 e) ↔ confirmed check_249386732b22_3 e :=
  positive_iff check_249386732b22_3 e
example : tests check_249386732b22_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
