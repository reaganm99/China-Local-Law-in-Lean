import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十六条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第三十七条的规定办理。
按明文援引核对办理
-/
def check_5da7cfe53458_46 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第三十七条的规定", "办理", .direct⟩
theorem rule_5da7cfe53458_46 (e : Evidence) :
    review check_5da7cfe53458_46 e = success check_5da7cfe53458_46.mode ↔
    e.scope check_5da7cfe53458_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5da7cfe53458_46.authority = .yes ∧ e.version check_5da7cfe53458_46.authority = .yes ∧
    route check_5da7cfe53458_46 e = .yes ∧ e.performed check_5da7cfe53458_46.act = .yes ∧
    e.conformity check_5da7cfe53458_46.authority check_5da7cfe53458_46.act = .yes :=
  success_iff check_5da7cfe53458_46 e
example : tests check_5da7cfe53458_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
