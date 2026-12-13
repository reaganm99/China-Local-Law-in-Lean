import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三条（节选）　本条例所称扬尘污染，是指开挖山体、建设工程施工、建（构）筑物拆除、装饰装修、物料运输与堆放、公共场所与道路保洁、园林绿化、矿产资源开发等活动以及山体、土地裸露产生的粉尘颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_9ac9a2dbc9d8_3 : Rule :=
  ⟨"扬尘污染", "开挖山体、建设工程施工、建（构）筑物拆除、装饰装修、物料运输与堆放、公共场所与道路保洁、园林绿化、矿产资源开发等活动以及山体、土地裸露产生的粉尘颗粒物对大气造成", "污染", none⟩
theorem rule_9ac9a2dbc9d8_3 (e : Evidence) :
    positive (review check_9ac9a2dbc9d8_3 e) ↔ confirmed check_9ac9a2dbc9d8_3 e :=
  positive_iff check_9ac9a2dbc9d8_3 e
example : tests check_9ac9a2dbc9d8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
