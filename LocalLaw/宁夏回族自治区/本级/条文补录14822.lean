import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第四条（节选）　本条例所称立法听证，是指听证机构对提请常委会审议的地方性法规草案涉及的有关事项，按照本条例的程序，以听证会的形式收集信息、听取意见的活动。
定义的属类与限定语核对
-/
def check_56df9d197ce4_4 : Rule :=
  ⟨"立法听证", "听证机构对提请常委会审议的地方性法规草案涉及的有关事项，按照本条例的程序，以听证会的形式收集信息、听取意见", "活动", []⟩
theorem rule_56df9d197ce4_4 (e : Evidence) :
    review check_56df9d197ce4_4 e = .matched ↔ fits check_56df9d197ce4_4 e :=
  matched_iff check_56df9d197ce4_4 e
example : tests check_56df9d197ce4_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
