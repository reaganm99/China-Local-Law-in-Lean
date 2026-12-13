import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第二条（节选）　本规定所称校园周边，是指校园出入口周边不少于150米范围内的道路。
定义的属类与限定语核对
-/
def check_c9327c69fa52_2 : Rule :=
  ⟨"校园周边", "校园出入口周边不少于150米范围内", "道路", []⟩
theorem rule_c9327c69fa52_2 (e : Evidence) :
    review check_c9327c69fa52_2 e = .matched ↔ fits check_c9327c69fa52_2 e :=
  matched_iff check_c9327c69fa52_2 e
example : tests check_c9327c69fa52_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二条（节选）　本规定所称规范性文件，是指本市行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用的文件。
定义的属类与限定语核对
-/
def check_3d27038124b3_2 : Rule :=
  ⟨"规范性文件", "本市行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用", "文件", []⟩
theorem rule_3d27038124b3_2 (e : Evidence) :
    review check_3d27038124b3_2 e = .matched ↔ fits check_3d27038124b3_2 e :=
  matched_iff check_3d27038124b3_2 e
example : tests check_3d27038124b3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第五十三条（节选）　本条例所称养犬人，是指饲养犬只的单位和个人。
定义的列明主体择一核对
-/
def check_8c3326efec32_53 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_8c3326efec32_53 (e : Evidence) :
    review check_8c3326efec32_53 e = .matched ↔ fits check_8c3326efec32_53 e :=
  matched_iff check_8c3326efec32_53 e
example : tests check_8c3326efec32_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

end LocalLaw.Supplement
