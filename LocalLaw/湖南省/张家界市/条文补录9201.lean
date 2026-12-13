import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第五十二条（节选）　（一）旅游经营者，是指旅行社、景区以及为旅游者提供游览、交通、住宿、餐饮、购物、娱乐等服务的经营者。
分项释义同一对象核对
-/
def check_3511dabcf897_52 : Rule :=
  ⟨"旅游经营者", "旅行社、景区以及为旅游者提供游览、交通、住宿、餐饮、购物、娱乐等服务", "经营者", none⟩
theorem rule_3511dabcf897_52 (e : Evidence) :
    positive (review check_3511dabcf897_52 e) ↔ confirmed check_3511dabcf897_52 e :=
  positive_iff check_3511dabcf897_52 e
example : tests check_3511dabcf897_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、装修装饰、建（构）筑物的拆除、物料运输与堆放、矿山开采、石材建材加工、道路保洁、园林绿化施工等活动以及泥地裸露产生的空气颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_9cc4ad6b4b80_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、装修装饰、建（构）筑物的拆除、物料运输与堆放、矿山开采、石材建材加工、道路保洁、园林绿化施工等活动以及泥地裸露产生的空气颗粒物对大气造成", "污染", none⟩
theorem rule_9cc4ad6b4b80_3 (e : Evidence) :
    positive (review check_9cc4ad6b4b80_3 e) ↔ confirmed check_9cc4ad6b4b80_3 e :=
  positive_iff check_9cc4ad6b4b80_3 e
example : tests check_9cc4ad6b4b80_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
