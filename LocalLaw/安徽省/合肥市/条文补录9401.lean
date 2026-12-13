import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十五条（节选）　流散文物的征集、收购由文物行政主管部门按照规定统一管理。
按明文援引核对办理
-/
def check_c88ce677dfa7_25 : Rule :=
  ⟨"流散文物的征集、收购由文物行政主管部门", "按照", "规定", "统一管理", .direct⟩
theorem rule_c88ce677dfa7_25 (e : Evidence) :
    review check_c88ce677dfa7_25 e = success check_c88ce677dfa7_25.mode ↔
    e.scope check_c88ce677dfa7_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c88ce677dfa7_25.authority = .yes ∧ e.version check_c88ce677dfa7_25.authority = .yes ∧
    route check_c88ce677dfa7_25 e = .yes ∧ e.performed check_c88ce677dfa7_25.act = .yes ∧
    e.conformity check_c88ce677dfa7_25.authority check_c88ce677dfa7_25.act = .yes :=
  success_iff check_c88ce677dfa7_25 e
example : tests check_c88ce677dfa7_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
