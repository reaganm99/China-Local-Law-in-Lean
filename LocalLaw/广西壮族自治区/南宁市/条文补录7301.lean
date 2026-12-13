import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第二条（节选）　本条例所称的邕江滨水区域，是指纵向自邕江上游老口航运枢纽至下游邕宁水利枢纽，横向以邕江常水位为起始线向水域、陆域适当延伸的沿江区域。
定义的属类与限定语核对
-/
def check_720546f42490_2 : Rule :=
  ⟨"邕江滨水区域", "纵向自邕江上游老口航运枢纽至下游邕宁水利枢纽，横向以邕江常水位为起始线向水域、陆域适当延伸", "沿江区域", []⟩
theorem rule_720546f42490_2 (e : Evidence) :
    review check_720546f42490_2 e = .matched ↔ fits check_720546f42490_2 e :=
  matched_iff check_720546f42490_2 e
example : tests check_720546f42490_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三条（节选）　本条例所称集中式供水是指饮用水供水单位以公共供水系统向城乡居民提供生活饮用水和用水单位经批准以其自行建设的供水系统向本单位提供生活饮用水的供水方式。
定义的属类与限定语核对
-/
def check_0c6ee43ad832_3 : Rule :=
  ⟨"集中式供水", "饮用水供水单位以公共供水系统向城乡居民提供生活饮用水和用水单位经批准以其自行建设的供水系统向本单位提供生活饮用水", "供水方式", []⟩
theorem rule_0c6ee43ad832_3 (e : Evidence) :
    review check_0c6ee43ad832_3 e = .matched ↔ fits check_0c6ee43ad832_3 e :=
  matched_iff check_0c6ee43ad832_3 e
example : tests check_0c6ee43ad832_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
