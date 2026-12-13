import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二条（节选）　市人民政府制定、修改和废止规章，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_f3155e3327e6_2 : Rule :=
  ⟨"市人民政府制定、修改和废止规章，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_f3155e3327e6_2 (e : Evidence) :
    review check_f3155e3327e6_2 e = success check_f3155e3327e6_2.mode ↔
    e.scope check_f3155e3327e6_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3155e3327e6_2.authority = .yes ∧ e.version check_f3155e3327e6_2.authority = .yes ∧
    route check_f3155e3327e6_2 e = .yes ∧ e.performed check_f3155e3327e6_2.act = .yes ∧
    e.conformity check_f3155e3327e6_2.authority check_f3155e3327e6_2.act = .yes :=
  success_iff check_f3155e3327e6_2 e
example : tests check_f3155e3327e6_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十一条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第三十九条的规定办理。
按明文援引核对办理
-/
def check_f3155e3327e6_41 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第三十九条的规定", "办理", .direct⟩
theorem rule_f3155e3327e6_41 (e : Evidence) :
    review check_f3155e3327e6_41 e = success check_f3155e3327e6_41.mode ↔
    e.scope check_f3155e3327e6_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3155e3327e6_41.authority = .yes ∧ e.version check_f3155e3327e6_41.authority = .yes ∧
    route check_f3155e3327e6_41 e = .yes ∧ e.performed check_f3155e3327e6_41.act = .yes ∧
    e.conformity check_f3155e3327e6_41.authority check_f3155e3327e6_41.act = .yes :=
  success_iff check_f3155e3327e6_41 e
example : tests check_f3155e3327e6_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
