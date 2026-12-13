import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第三条（节选）　本条例所称扬尘污染，是指建设工程施工、建（构）筑物装修和拆除、园林绿化施工、矿山开采、石材生产加工、混凝土（沥青）砂浆预拌、物料运输与堆放、道路和公共场所保洁等活动以及城市规划区裸露地面产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_fa9499f38c15_3 : Rule :=
  ⟨"扬尘污染", "建设工程施工、建（构）筑物装修和拆除、园林绿化施工、矿山开采、石材生产加工、混凝土（沥青）砂浆预拌、物料运输与堆放、道路和公共场所保洁等活动以及城市规划区裸露地面产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_fa9499f38c15_3 (e : Evidence) :
    positive (review check_fa9499f38c15_3 e) ↔ confirmed check_fa9499f38c15_3 e :=
  positive_iff check_fa9499f38c15_3 e
example : tests check_fa9499f38c15_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
