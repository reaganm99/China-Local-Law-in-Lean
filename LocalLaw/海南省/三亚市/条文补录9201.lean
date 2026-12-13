import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第三条（节选）　本办法所称扬尘污染，是指因建设工程施工、建（构）筑物拆除、物料运输和堆放、道路挖掘和养护、道路保洁、绿化工程施工、矿产资源开采和加工等活动以及地面裸露产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_b054d8ec9ad5_3 : Rule :=
  ⟨"扬尘污染", "因建设工程施工、建（构）筑物拆除、物料运输和堆放、道路挖掘和养护、道路保洁、绿化工程施工、矿产资源开采和加工等活动以及地面裸露产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_b054d8ec9ad5_3 (e : Evidence) :
    positive (review check_b054d8ec9ad5_3 e) ↔ confirmed check_b054d8ec9ad5_3 e :=
  positive_iff check_b054d8ec9ad5_3 e
example : tests check_b054d8ec9ad5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
