import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第二条（节选）　重点管理区以外区域的养犬管理，依照法律和国家、省有关规定执行。
按明文援引核对办理
-/
def check_0785eb40962d_2 : Rule :=
  ⟨"重点管理区以外区域的养犬管理，", "依照", "法律和国家、省有关规定", "执行", .direct⟩
theorem rule_0785eb40962d_2 (e : Evidence) :
    review check_0785eb40962d_2 e = success check_0785eb40962d_2.mode ↔
    e.scope check_0785eb40962d_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0785eb40962d_2.authority = .yes ∧ e.version check_0785eb40962d_2.authority = .yes ∧
    route check_0785eb40962d_2 e = .yes ∧ e.performed check_0785eb40962d_2.act = .yes ∧
    e.conformity check_0785eb40962d_2.authority check_0785eb40962d_2.act = .yes :=
  success_iff check_0785eb40962d_2 e
example : tests check_0785eb40962d_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
