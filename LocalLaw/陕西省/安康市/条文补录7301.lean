import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第四条（节选）　本条例所称的历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
定义的属类与限定语核对
-/
def check_32044757cabb_4 : Rule :=
  ⟨"历史文化街区", "经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", []⟩
theorem rule_32044757cabb_4 (e : Evidence) :
    review check_32044757cabb_4 e = .matched ↔ fits check_32044757cabb_4 e :=
  matched_iff check_32044757cabb_4 e
example : tests check_32044757cabb_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第三条（节选）　本条例所称养犬人是指饲养、管理犬只的个人和单位。
定义的列明主体择一核对
-/
def check_8bed1bcc9ebe_3 : Rule :=
  ⟨"养犬人", "饲养、管理犬只", "个人", ["单位"]⟩
theorem rule_8bed1bcc9ebe_3 (e : Evidence) :
    review check_8bed1bcc9ebe_3 e = .matched ↔ fits check_8bed1bcc9ebe_3 e :=
  matched_iff check_8bed1bcc9ebe_3 e
example : tests check_8bed1bcc9ebe_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第三十条（节选）　本条例所称大型户外广告设施是指任一边长四米以上或者单面面积十平方米以上的户外广告设施。
定义的属类与限定语核对
-/
def check_551502af1f56_30 : Rule :=
  ⟨"大型户外广告设施", "任一边长四米以上或者单面面积十平方米以上", "户外广告设施", []⟩
theorem rule_551502af1f56_30 (e : Evidence) :
    review check_551502af1f56_30 e = .matched ↔ fits check_551502af1f56_30 e :=
  matched_iff check_551502af1f56_30 e
example : tests check_551502af1f56_30 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
