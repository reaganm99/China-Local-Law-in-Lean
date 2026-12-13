import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十五条（节选）　历史文化遗址确已失去保护价值需退出历史文化遗址保护名录的，参照本条例第十四条的规定办理。
按参照援引核对办理
-/
def check_c2bddb678f07_15 : Rule :=
  ⟨"历史文化遗址确已失去保护价值需退出历史文化遗址保护名录的，", "参照", "本条例第十四条的规定", "办理", .analogous⟩
theorem rule_c2bddb678f07_15 (e : Evidence) :
    review check_c2bddb678f07_15 e = success check_c2bddb678f07_15.mode ↔
    e.scope check_c2bddb678f07_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c2bddb678f07_15.authority = .yes ∧ e.version check_c2bddb678f07_15.authority = .yes ∧
    route check_c2bddb678f07_15 e = .yes ∧ e.performed check_c2bddb678f07_15.act = .yes ∧
    e.conformity check_c2bddb678f07_15.authority check_c2bddb678f07_15.act = .yes :=
  success_iff check_c2bddb678f07_15 e
example : tests check_c2bddb678f07_15 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
