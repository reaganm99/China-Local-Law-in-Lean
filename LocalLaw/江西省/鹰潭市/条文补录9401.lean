import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第五十条（节选）　鹰潭高新技术产业开发区管委会、鹰潭市龙虎山风景名胜区管委会、鹰潭市信江新区管委会参照本条例有关规定，开展智慧城市建设与管理工作。
按参照援引核对办理
-/
def check_bc6261e59dc5_50 : Rule :=
  ⟨"鹰潭高新技术产业开发区管委会、鹰潭市龙虎山风景名胜区管委会、鹰潭市信江新区管委会", "参照", "本条例有关规定", "开展智慧城市建设与管理工作", .analogous⟩
theorem rule_bc6261e59dc5_50 (e : Evidence) :
    review check_bc6261e59dc5_50 e = success check_bc6261e59dc5_50.mode ↔
    e.scope check_bc6261e59dc5_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc6261e59dc5_50.authority = .yes ∧ e.version check_bc6261e59dc5_50.authority = .yes ∧
    route check_bc6261e59dc5_50 e = .yes ∧ e.performed check_bc6261e59dc5_50.act = .yes ∧
    e.conformity check_bc6261e59dc5_50.authority check_bc6261e59dc5_50.act = .yes :=
  success_iff check_bc6261e59dc5_50 e
example : tests check_bc6261e59dc5_50 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
