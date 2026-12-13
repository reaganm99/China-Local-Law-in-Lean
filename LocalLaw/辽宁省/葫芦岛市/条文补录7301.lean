import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十八条（节选）　本条例所称城市供热，是指在城市规划区及其他实行城市化管理的地区内由热源产生的蒸汽、热水通过管网为用户提供生产和生活用热的行为。
定义的属类与限定语核对
-/
def check_f36863c622a0_48 : Rule :=
  ⟨"城市供热", "在城市规划区及其他实行城市化管理的地区内由热源产生的蒸汽、热水通过管网为用户提供生产和生活用热", "行为", []⟩
theorem rule_f36863c622a0_48 (e : Evidence) :
    review check_f36863c622a0_48 e = .matched ↔ fits check_f36863c622a0_48 e :=
  matched_iff check_f36863c622a0_48 e
example : tests check_f36863c622a0_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
