import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第三条（节选）　本条例所称农贸市场，是指有固定场所和相应设施，主要用于食用农产品现货交易的场所。
定义的属类与限定语核对
-/
def check_066b49700ce5_3 : Rule :=
  ⟨"农贸市场", "有固定场所和相应设施，主要用于食用农产品现货交易", "场所", []⟩
theorem rule_066b49700ce5_3 (e : Evidence) :
    review check_066b49700ce5_3 e = .matched ↔ fits check_066b49700ce5_3 e :=
  matched_iff check_066b49700ce5_3 e
example : tests check_066b49700ce5_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第三十六条（节选）　本条例所称低潮高地，是指在低潮时四面环海水并高于水面但在高潮时没入水中的自然形成的陆地区域。
定义的属类与限定语核对
-/
def check_6cff3ba4926c_36 : Rule :=
  ⟨"低潮高地", "在低潮时四面环海水并高于水面但在高潮时没入水中的自然形成", "陆地区域", []⟩
theorem rule_6cff3ba4926c_36 (e : Evidence) :
    review check_6cff3ba4926c_36 e = .matched ↔ fits check_6cff3ba4926c_36 e :=
  matched_iff check_6cff3ba4926c_36 e
example : tests check_6cff3ba4926c_36 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
