import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第五十条（节选）　本条例所称绿化覆盖率，是指绿化覆盖面积占城镇面积的比率。
术语与末尾属类同一对象核对
-/
def check_3b0caa63b752_50 : Rule :=
  ⟨"绿化覆盖率", "绿化覆盖面积占城镇面积", "比率", none⟩
theorem rule_3b0caa63b752_50 (e : Evidence) :
    positive (review check_3b0caa63b752_50 e) ↔ confirmed check_3b0caa63b752_50 e :=
  positive_iff check_3b0caa63b752_50 e
example : tests check_3b0caa63b752_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第五十一条（节选）　本条例所称城市建成区绿地率，是指城市建成区各类绿地总面积占城市建成区面积的比率；
术语与末尾属类同一对象核对
-/
def check_3b0caa63b752_51 : Rule :=
  ⟨"城市建成区绿地率", "城市建成区各类绿地总面积占城市建成区面积", "比率", none⟩
theorem rule_3b0caa63b752_51 (e : Evidence) :
    positive (review check_3b0caa63b752_51 e) ↔ confirmed check_3b0caa63b752_51 e :=
  positive_iff check_3b0caa63b752_51 e
example : tests check_3b0caa63b752_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三条（节选）　本办法所称扬尘污染，是指因建设工程施工、建筑物拆除、物料运输和堆放、绿化养护、道路保洁、矿产资源开发等活动以及土地裸露，产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_11e05a88ce23_3 : Rule :=
  ⟨"扬尘污染", "因建设工程施工、建筑物拆除、物料运输和堆放、绿化养护、道路保洁、矿产资源开发等活动以及土地裸露，产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_11e05a88ce23_3 (e : Evidence) :
    positive (review check_11e05a88ce23_3 e) ↔ confirmed check_11e05a88ce23_3 e :=
  positive_iff check_11e05a88ce23_3 e
example : tests check_11e05a88ce23_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
