import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四十四条（节选）　本条例所称绿地率，是指建设工程配套绿化用地面积占建设用地总面积的比例。
术语与末尾属类同一对象核对
-/
def check_49cd2bc0ffd3_44 : Rule :=
  ⟨"绿地率", "建设工程配套绿化用地面积占建设用地总面积", "比例", none⟩
theorem rule_49cd2bc0ffd3_44 (e : Evidence) :
    positive (review check_49cd2bc0ffd3_44 e) ↔ confirmed check_49cd2bc0ffd3_44 e :=
  positive_iff check_49cd2bc0ffd3_44 e
example : tests check_49cd2bc0ffd3_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三条（节选）　本条例所称扬尘污染，是指在房屋建筑、市政基础设施工程施工、建（构）筑物拆除、装饰装修、河道整治、绿化施工、公共场所和道路保洁、物料堆放运输和加工、矿产资源开发利用等活动中以及因城镇规划区内泥地裸露产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_ad7f44e6dc70_3 : Rule :=
  ⟨"扬尘污染", "在房屋建筑、市政基础设施工程施工、建（构）筑物拆除、装饰装修、河道整治、绿化施工、公共场所和道路保洁、物料堆放运输和加工、矿产资源开发利用等活动中以及因城镇规划区内泥地裸露产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_ad7f44e6dc70_3 (e : Evidence) :
    positive (review check_ad7f44e6dc70_3 e) ↔ confirmed check_ad7f44e6dc70_3 e :=
  positive_iff check_ad7f44e6dc70_3 e
example : tests check_ad7f44e6dc70_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
