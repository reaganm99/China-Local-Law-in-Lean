import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十四条（节选）　浙东唐诗之路文化资源名录需要调整的，按照本条例第十三条规定执行。
按明文援引核对办理
-/
def check_4f57cfc90048_14 : Rule :=
  ⟨"浙东唐诗之路文化资源名录需要调整的，", "按照", "本条例第十三条规定", "执行", .direct⟩
theorem rule_4f57cfc90048_14 (e : Evidence) :
    review check_4f57cfc90048_14 e = success check_4f57cfc90048_14.mode ↔
    e.scope check_4f57cfc90048_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f57cfc90048_14.authority = .yes ∧ e.version check_4f57cfc90048_14.authority = .yes ∧
    route check_4f57cfc90048_14 e = .yes ∧ e.performed check_4f57cfc90048_14.act = .yes ∧
    e.conformity check_4f57cfc90048_14.authority check_4f57cfc90048_14.act = .yes :=
  success_iff check_4f57cfc90048_14 e
example : tests check_4f57cfc90048_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
