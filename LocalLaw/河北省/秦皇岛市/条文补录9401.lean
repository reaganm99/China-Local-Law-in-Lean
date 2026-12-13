import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第十七条（节选）　建设单位已经注销或者无法履行相关义务的，筹备经费参照本条例第二十八条规定执行。
按参照援引核对办理
-/
def check_a896823fe225_17 : Rule :=
  ⟨"建设单位已经注销或者无法履行相关义务的，筹备经费", "参照", "本条例第二十八条规定", "执行", .analogous⟩
theorem rule_a896823fe225_17 (e : Evidence) :
    review check_a896823fe225_17 e = success check_a896823fe225_17.mode ↔
    e.scope check_a896823fe225_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a896823fe225_17.authority = .yes ∧ e.version check_a896823fe225_17.authority = .yes ∧
    route check_a896823fe225_17 e = .yes ∧ e.performed check_a896823fe225_17.act = .yes ∧
    e.conformity check_a896823fe225_17.authority check_a896823fe225_17.act = .yes :=
  success_iff check_a896823fe225_17 e
example : tests check_a896823fe225_17 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
