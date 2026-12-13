import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第三条（节选）　本条例所称地震安全性评价，是指根据对建设工程场地及周围的地震地质环境与地震活动的分析，按照建设工程设防风险水准，给出与建设工程抗震设防要求相应的地震动参数或者地震烈度，以及场地的地震地质灾害预测结果。
术语与末尾属类同一对象核对
-/
def check_7fb85d647a08_3 : Rule :=
  ⟨"地震安全性评价", "根据对建设工程场地及周围的地震地质环境与地震活动的分析，按照建设工程设防风险水准，给出与建设工程抗震设防要求相应的地震动参数或者地震烈度，以及场地", "地震地质灾害预测结果", none⟩
theorem rule_7fb85d647a08_3 (e : Evidence) :
    positive (review check_7fb85d647a08_3 e) ↔ confirmed check_7fb85d647a08_3 e :=
  positive_iff check_7fb85d647a08_3 e
example : tests check_7fb85d647a08_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第二条（节选）　本条例所称的清真食品，是指按照有清真饮食习惯的少数民族的生活习惯生产经营的食品；
术语与末尾属类同一对象核对
-/
def check_f4a70640f0d7_2 : Rule :=
  ⟨"清真食品", "按照有清真饮食习惯的少数民族的生活习惯生产经营", "食品", none⟩
theorem rule_f4a70640f0d7_2 (e : Evidence) :
    positive (review check_f4a70640f0d7_2 e) ↔ confirmed check_f4a70640f0d7_2 e :=
  positive_iff check_f4a70640f0d7_2 e
example : tests check_f4a70640f0d7_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
