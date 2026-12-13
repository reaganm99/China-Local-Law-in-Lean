import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三条（节选）　本条例所称扬州古城是指扬州城各个历史时期不断演进形成的城市遗存。
术语与末尾属类同一对象核对
-/
def check_234192e19514_3 : Rule :=
  ⟨"扬州古城", "扬州城各个历史时期不断演进形成", "城市遗存", none⟩
theorem rule_234192e19514_3 (e : Evidence) :
    positive (review check_234192e19514_3 e) ↔ confirmed check_234192e19514_3 e :=
  positive_iff check_234192e19514_3 e
example : tests check_234192e19514_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第三条（节选）　本条例所称农贸市场，是指有固定场所和相应设施，以食用农产品现货零售为主的集市型交易市场。
术语与末尾属类同一对象核对
-/
def check_033bdbfc7ceb_3 : Rule :=
  ⟨"农贸市场", "有固定场所和相应设施，以食用农产品现货零售为主", "集市型交易市场", none⟩
theorem rule_033bdbfc7ceb_3 (e : Evidence) :
    positive (review check_033bdbfc7ceb_3 e) ↔ confirmed check_033bdbfc7ceb_3 e :=
  positive_iff check_033bdbfc7ceb_3 e
example : tests check_033bdbfc7ceb_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工（含装饰装修，建（构）筑物拆除等）、物料运输与堆放、道路保洁和养护、绿化施工和养护、矿藏开采、考古发掘等活动中以及城镇规划区内因地面裸露产生空气颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_6a78c034ec17_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工（含装饰装修，建（构）筑物拆除等）、物料运输与堆放、道路保洁和养护、绿化施工和养护、矿藏开采、考古发掘等活动中以及城镇规划区内因地面裸露产生空气颗粒物对大气环境造成", "污染", none⟩
theorem rule_6a78c034ec17_3 (e : Evidence) :
    positive (review check_6a78c034ec17_3 e) ↔ confirmed check_6a78c034ec17_3 e :=
  positive_iff check_6a78c034ec17_3 e
example : tests check_6a78c034ec17_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第四十八条（节选）　本条例所称扬州古城是指扬州城各个历史时期不断演进形成的城市遗存。
术语与末尾属类同一对象核对
-/
def check_7479e7864e22_48 : Rule :=
  ⟨"扬州古城", "扬州城各个历史时期不断演进形成", "城市遗存", none⟩
theorem rule_7479e7864e22_48 (e : Evidence) :
    positive (review check_7479e7864e22_48 e) ↔ confirmed check_7479e7864e22_48 e :=
  positive_iff check_7479e7864e22_48 e
example : tests check_7479e7864e22_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
