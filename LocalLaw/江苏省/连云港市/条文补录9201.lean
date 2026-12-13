import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三条（节选）　本条例所称河长制，是指在本市各级行政区域或者相应河湖设立河长或者湖长（以下统称河长），负责组织、领导和协调本行政区域或者相应河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监管等河湖管理保护工作的机制。
术语与末尾属类同一对象核对
-/
def check_57a5cf561ff8_3 : Rule :=
  ⟨"河长制", "在本市各级行政区域或者相应河湖设立河长或者湖长（以下统称河长），负责组织、领导和协调本行政区域或者相应河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监管等河湖管理保护工作", "机制", none⟩
theorem rule_57a5cf561ff8_3 (e : Evidence) :
    positive (review check_57a5cf561ff8_3 e) ↔ confirmed check_57a5cf561ff8_3 e :=
  positive_iff check_57a5cf561ff8_3 e
example : tests check_57a5cf561ff8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
