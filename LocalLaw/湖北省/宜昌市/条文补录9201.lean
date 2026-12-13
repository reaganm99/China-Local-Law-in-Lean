import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二条（节选）　本条例所称城区滨江风貌，是指体现城区滨江地域特色、历史文化传承和山水城市格局特征，具有自然生态、人文特色等价值的城市形象。
术语与末尾属类同一对象核对
-/
def check_6fdaed2cfb66_2 : Rule :=
  ⟨"城区滨江风貌", "体现城区滨江地域特色、历史文化传承和山水城市格局特征，具有自然生态、人文特色等价值", "城市形象", none⟩
theorem rule_6fdaed2cfb66_2 (e : Evidence) :
    positive (review check_6fdaed2cfb66_2 e) ↔ confirmed check_6fdaed2cfb66_2 e :=
  positive_iff check_6fdaed2cfb66_2 e
example : tests check_6fdaed2cfb66_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物装修和拆除、矿产资源开发利用和恢复治理、物料和固体废物贮存装卸与运输、道路保洁等活动中以及因土地裸露产生粉尘颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_31de57e66cc9_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物装修和拆除、矿产资源开发利用和恢复治理、物料和固体废物贮存装卸与运输、道路保洁等活动中以及因土地裸露产生粉尘颗粒物对大气造成", "污染", none⟩
theorem rule_31de57e66cc9_3 (e : Evidence) :
    positive (review check_31de57e66cc9_3 e) ↔ confirmed check_31de57e66cc9_3 e :=
  positive_iff check_31de57e66cc9_3 e
example : tests check_31de57e66cc9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
