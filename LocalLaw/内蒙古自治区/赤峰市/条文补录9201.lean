import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三条（节选）　本条例所称扬尘污染是指建筑工程施工、市政基础设施工程施工、水利工程施工、河道采砂、建筑物构筑物拆除、物料堆放与运输、工业企业、矿山企业、煤炭经营企业、园林绿化作业、道路保洁和市政基础设施养护作业以及土地裸露等所产生的颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_ae57c8ed8677_3 : Rule :=
  ⟨"扬尘污染", "建筑工程施工、市政基础设施工程施工、水利工程施工、河道采砂、建筑物构筑物拆除、物料堆放与运输、工业企业、矿山企业、煤炭经营企业、园林绿化作业、道路保洁和市政基础设施养护作业以及土地裸露等所产生的颗粒物对大气环境造成", "污染", none⟩
theorem rule_ae57c8ed8677_3 (e : Evidence) :
    positive (review check_ae57c8ed8677_3 e) ↔ confirmed check_ae57c8ed8677_3 e :=
  positive_iff check_ae57c8ed8677_3 e
example : tests check_ae57c8ed8677_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
