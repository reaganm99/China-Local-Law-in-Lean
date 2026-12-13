import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二条（节选）　本办法所称规范性文件，是指本市行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用的文件。
定义的属类与限定语核对
-/
def check_f87f02e04862_2 : Rule :=
  ⟨"规范性文件", "本市行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用", "文件", []⟩
theorem rule_f87f02e04862_2 (e : Evidence) :
    review check_f87f02e04862_2 e = .matched ↔ fits check_f87f02e04862_2 e :=
  matched_iff check_f87f02e04862_2 e
example : tests check_f87f02e04862_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
