import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三条（节选）　本条例所称的城市管理综合执法，是指市、县（市、区）城市管理综合执法部门依法相对集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚、行政强制等行政执法职责的行为。
定义的属类与限定语核对
-/
def check_510eb21a9bfa_3 : Rule :=
  ⟨"城市管理综合执法", "市、县（市、区）城市管理综合执法部门依法相对集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚、行政强制等行政执法职责", "行为", []⟩
theorem rule_510eb21a9bfa_3 (e : Evidence) :
    review check_510eb21a9bfa_3 e = .matched ↔ fits check_510eb21a9bfa_3 e :=
  matched_iff check_510eb21a9bfa_3 e
example : tests check_510eb21a9bfa_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第三十一条（节选）　本条例所称的一般不可移动文物，是指具有历史、艺术、科学价值，尚未核定公布为文物保护单位的不可移动文物。
定义的属类与限定语核对
-/
def check_c1b4f83ac9bc_31 : Rule :=
  ⟨"一般不可移动文物", "具有历史、艺术、科学价值，尚未核定公布为文物保护单位", "不可移动文物", []⟩
theorem rule_c1b4f83ac9bc_31 (e : Evidence) :
    review check_c1b4f83ac9bc_31 e = .matched ↔ fits check_c1b4f83ac9bc_31 e :=
  matched_iff check_c1b4f83ac9bc_31 e
example : tests check_c1b4f83ac9bc_31 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
