import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第八条（节选）　接受举报的部门应当按照规定及时处理。
按明文援引核对办理
-/
def check_53a1c2d03c6e_8 : Rule :=
  ⟨"接受举报的部门应当", "按照", "规定", "及时处理", .direct⟩
theorem rule_53a1c2d03c6e_8 (e : Evidence) :
    review check_53a1c2d03c6e_8 e = success check_53a1c2d03c6e_8.mode ↔
    e.scope check_53a1c2d03c6e_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_53a1c2d03c6e_8.authority = .yes ∧ e.version check_53a1c2d03c6e_8.authority = .yes ∧
    route check_53a1c2d03c6e_8 e = .yes ∧ e.performed check_53a1c2d03c6e_8.act = .yes ∧
    e.conformity check_53a1c2d03c6e_8.authority check_53a1c2d03c6e_8.act = .yes :=
  success_iff check_53a1c2d03c6e_8 e
example : tests check_53a1c2d03c6e_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
