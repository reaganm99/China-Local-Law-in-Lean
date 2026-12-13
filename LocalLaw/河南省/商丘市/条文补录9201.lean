import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、公共场所和道路保洁、园林绿化、物料堆放和运输、固体废物填埋、回收和利用等活动中以及因地表裸露产生的颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_331a29eef70e_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物拆除、公共场所和道路保洁、园林绿化、物料堆放和运输、固体废物填埋、回收和利用等活动中以及因地表裸露产生的颗粒物对大气环境造成", "污染", none⟩
theorem rule_331a29eef70e_3 (e : Evidence) :
    positive (review check_331a29eef70e_3 e) ↔ confirmed check_331a29eef70e_3 e :=
  positive_iff check_331a29eef70e_3 e
example : tests check_331a29eef70e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
