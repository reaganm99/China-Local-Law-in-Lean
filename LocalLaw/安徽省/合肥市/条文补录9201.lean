import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第四十条（节选）　本条例所称绿地率，是指建设工程配套绿化用地面积占建设用地总面积的比例。
术语与末尾属类同一对象核对
-/
def check_b01603cd0151_40 : Rule :=
  ⟨"绿地率", "建设工程配套绿化用地面积占建设用地总面积", "比例", none⟩
theorem rule_b01603cd0151_40 (e : Evidence) :
    positive (review check_b01603cd0151_40 e) ↔ confirmed check_b01603cd0151_40 e :=
  positive_iff check_b01603cd0151_40 e
example : tests check_b01603cd0151_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指各级工会依法对劳动法律、法规执行情况进行的群众监督。
术语与末尾属类同一对象核对
-/
def check_d12ec12d1618_2 : Rule :=
  ⟨"工会劳动法律监督", "各级工会依法对劳动法律、法规执行情况进行", "群众监督", none⟩
theorem rule_d12ec12d1618_2 (e : Evidence) :
    positive (review check_d12ec12d1618_2 e) ↔ confirmed check_d12ec12d1618_2 e :=
  positive_iff check_d12ec12d1618_2 e
example : tests check_d12ec12d1618_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
