import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三条（节选）　本条例所称的城市管理综合执法，是指市、县（市、区）城市管理综合执法部门依法相对集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚权及相关的行政强制措施的行为。
定义的属类与限定语核对
-/
def check_075d1a84ec31_3 : Rule :=
  ⟨"城市管理综合执法", "市、县（市、区）城市管理综合执法部门依法相对集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚权及相关的行政强制措施", "行为", []⟩
theorem rule_075d1a84ec31_3 (e : Evidence) :
    review check_075d1a84ec31_3 e = .matched ↔ fits check_075d1a84ec31_3 e :=
  matched_iff check_075d1a84ec31_3 e
example : tests check_075d1a84ec31_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三条（节选）　本条例所称政务服务，是指各级行政机关、法律法规授权的组织和公用企事业单位为单位和个人（以下统称申请人）依法办理行政许可、行政给付、行政确认、行政备案等行政权力事项和公共服务事项的活动。
定义的属类与限定语核对
-/
def check_d835a1b409e5_3 : Rule :=
  ⟨"政务服务", "各级行政机关、法律法规授权的组织和公用企事业单位为单位和个人（以下统称申请人）依法办理行政许可、行政给付、行政确认、行政备案等行政权力事项和公共服务事项", "活动", []⟩
theorem rule_d835a1b409e5_3 (e : Evidence) :
    review check_d835a1b409e5_3 e = .matched ↔ fits check_d835a1b409e5_3 e :=
  matched_iff check_d835a1b409e5_3 e
example : tests check_d835a1b409e5_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德和公序良俗要求，引领社会风尚，体现社会文明进步的行为。
定义的属类与限定语核对
-/
def check_72fe52c6eb0c_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德和公序良俗要求，引领社会风尚，体现社会文明进步", "行为", []⟩
theorem rule_72fe52c6eb0c_3 (e : Evidence) :
    review check_72fe52c6eb0c_3 e = .matched ↔ fits check_72fe52c6eb0c_3 e :=
  matched_iff check_72fe52c6eb0c_3 e
example : tests check_72fe52c6eb0c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
