import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三条（节选）　本条例所称排水，是指向城镇排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水的行为。
定义的属类与限定语核对
-/
def check_3f62efd9da1e_3 : Rule :=
  ⟨"排水", "向城镇排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水", "行为", []⟩
theorem rule_3f62efd9da1e_3 (e : Evidence) :
    review check_3f62efd9da1e_3 e = .matched ↔ fits check_3f62efd9da1e_3 e :=
  matched_iff check_3f62efd9da1e_3 e
example : tests check_3f62efd9da1e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第五十三条（节选）　本条例所称供水设施，是指供水专用的取水口、泵站、输配水管网、阀门、计量水表以及消火栓、公用配水龙头等与供水有关的设施。
定义的属类与限定语核对
-/
def check_10e8fa9cbdc0_53 : Rule :=
  ⟨"供水设施", "供水专用的取水口、泵站、输配水管网、阀门、计量水表以及消火栓、公用配水龙头等与供水有关", "设施", []⟩
theorem rule_10e8fa9cbdc0_53 (e : Evidence) :
    review check_10e8fa9cbdc0_53 e = .matched ↔ fits check_10e8fa9cbdc0_53 e :=
  matched_iff check_10e8fa9cbdc0_53 e
example : tests check_10e8fa9cbdc0_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
