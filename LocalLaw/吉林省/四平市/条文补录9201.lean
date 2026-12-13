import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第三条（节选）　本规定所称小广告，是指单位或者个人通过一定媒介和方式，利用建筑物外墙体、居民楼道、树木、电杆、地面等载体，发布开锁、通下水、出租出售房屋等内容的图文信息。
术语与末尾属类同一对象核对
-/
def check_c4fd5cca57f8_3 : Rule :=
  ⟨"小广告", "单位或者个人通过一定媒介和方式，利用建筑物外墙体、居民楼道、树木、电杆、地面等载体，发布开锁、通下水、出租出售房屋等内容", "图文信息", none⟩
theorem rule_c4fd5cca57f8_3 (e : Evidence) :
    positive (review check_c4fd5cca57f8_3 e) ↔ confirmed check_c4fd5cca57f8_3 e :=
  positive_iff check_c4fd5cca57f8_3 e
example : tests check_c4fd5cca57f8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
