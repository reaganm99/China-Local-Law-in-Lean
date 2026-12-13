import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第六十条（节选）　本条例所称集中式供水，是指以公共供水系统向城乡居民提供生活饮用水的供水方式。
定义的属类与限定语核对
-/
def check_7196138b4e4e_60 : Rule :=
  ⟨"集中式供水", "以公共供水系统向城乡居民提供生活饮用水", "供水方式", []⟩
theorem rule_7196138b4e4e_60 (e : Evidence) :
    review check_7196138b4e4e_60 e = .matched ↔ fits check_7196138b4e4e_60 e :=
  matched_iff check_7196138b4e4e_60 e
example : tests check_7196138b4e4e_60 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
