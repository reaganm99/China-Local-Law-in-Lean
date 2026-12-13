import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第三条（节选）　本规定所称乡镇街道行政规范性文件，是指乡镇人民政府、街道办事处依照法定权限、程序制定并公布的，涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定期限内反复适用的文件。
定义的属类与限定语核对
-/
def check_b1d85655ba10_3 : Rule :=
  ⟨"乡镇街道行政规范性文件", "乡镇人民政府、街道办事处依照法定权限、程序制定并公布的，涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定期限内反复适用", "文件", []⟩
theorem rule_b1d85655ba10_3 (e : Evidence) :
    review check_b1d85655ba10_3 e = .matched ↔ fits check_b1d85655ba10_3 e :=
  matched_iff check_b1d85655ba10_3 e
example : tests check_b1d85655ba10_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_e82a6e792077_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_e82a6e792077_3 (e : Evidence) :
    review check_e82a6e792077_3 e = .matched ↔ fits check_e82a6e792077_3 e :=
  matched_iff check_e82a6e792077_3 e
example : tests check_e82a6e792077_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
