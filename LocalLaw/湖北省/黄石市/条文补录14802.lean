import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十一条（节选）　献血者、捐献者及其配偶和直系血亲等亲属按照有关规定获得优先或者优惠待遇。
按明文援引核对办理
-/
def check_c5c7a528b6c9_21 : Rule :=
  ⟨"献血者、捐献者及其配偶和直系血亲等亲属", "按照", "有关规定", "获得优先或者优惠待遇", .direct⟩
theorem rule_c5c7a528b6c9_21 (e : Evidence) :
    review check_c5c7a528b6c9_21 e = success check_c5c7a528b6c9_21.mode ↔
    e.scope check_c5c7a528b6c9_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c5c7a528b6c9_21.authority = .yes ∧ e.version check_c5c7a528b6c9_21.authority = .yes ∧
    route check_c5c7a528b6c9_21 e = .yes ∧ e.performed check_c5c7a528b6c9_21.act = .yes ∧
    e.conformity check_c5c7a528b6c9_21.authority check_c5c7a528b6c9_21.act = .yes :=
  success_iff check_c5c7a528b6c9_21 e
example : tests check_c5c7a528b6c9_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
