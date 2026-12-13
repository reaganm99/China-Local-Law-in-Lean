import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第三条（节选）　本条例所称建筑工地扬尘污染，是指新建、改建、扩建、修缮建（构）筑物和拆除施工过程中以及施工场所内建筑物料、建筑垃圾的存储、堆放、清运过程中产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_f964e7431002_3 : Rule :=
  ⟨"建筑工地扬尘污染", "新建、改建、扩建、修缮建（构）筑物和拆除施工过程中以及施工场所内建筑物料、建筑垃圾的存储、堆放、清运过程中产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_f964e7431002_3 (e : Evidence) :
    positive (review check_f964e7431002_3 e) ↔ confirmed check_f964e7431002_3 e :=
  positive_iff check_f964e7431002_3 e
example : tests check_f964e7431002_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
