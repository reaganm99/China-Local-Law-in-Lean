import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二条（节选）　本条例所称集中式饮用水水源是指依法经批准划定饮用水水源保护区，并通过输配水管网集中提供饮用水的取水水体。
定义的属类与限定语核对
-/
def check_ee8a81935659_2 : Rule :=
  ⟨"集中式饮用水水源", "依法经批准划定饮用水水源保护区，并通过输配水管网集中提供饮用水", "取水水体", []⟩
theorem rule_ee8a81935659_2 (e : Evidence) :
    review check_ee8a81935659_2 e = .matched ↔ fits check_ee8a81935659_2 e :=
  matched_iff check_ee8a81935659_2 e
example : tests check_ee8a81935659_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
