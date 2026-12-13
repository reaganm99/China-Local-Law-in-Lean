import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建(构)筑物拆除、物料运输与堆放、矿产资源开采、预拌混凝土和预拌砂浆生产、河道整治、石材建材加工、公共场所与道路保洁、绿化施工等活动以及裸露地面产生的颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_729396205fcc_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建(构)筑物拆除、物料运输与堆放、矿产资源开采、预拌混凝土和预拌砂浆生产、河道整治、石材建材加工、公共场所与道路保洁、绿化施工等活动以及裸露地面产生的颗粒物对大气造成", "污染", none⟩
theorem rule_729396205fcc_3 (e : Evidence) :
    positive (review check_729396205fcc_3 e) ↔ confirmed check_729396205fcc_3 e :=
  positive_iff check_729396205fcc_3 e
example : tests check_729396205fcc_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十九条（节选）　本条例所称资江干流是指流经本市行政区域的资江主河段。
术语与末尾属类同一对象核对
-/
def check_3903067399c5_49 : Rule :=
  ⟨"资江干流", "流经本市行政区域", "资江主河段", none⟩
theorem rule_3903067399c5_49 (e : Evidence) :
    positive (review check_3903067399c5_49 e) ↔ confirmed check_3903067399c5_49 e :=
  positive_iff check_3903067399c5_49 e
example : tests check_3903067399c5_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
