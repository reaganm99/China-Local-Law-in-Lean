import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十五条（节选）　鼓励和支持公民见义勇为，按照有关规定对见义勇为人员予以表彰、奖励和保障。
按明文援引核对办理
-/
def check_f63ef00251ed_15 : Rule :=
  ⟨"鼓励和支持公民见义勇为，", "按照", "有关规定", "对见义勇为人员予以表彰、奖励和保障", .direct⟩
theorem rule_f63ef00251ed_15 (e : Evidence) :
    review check_f63ef00251ed_15 e = success check_f63ef00251ed_15.mode ↔
    e.scope check_f63ef00251ed_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f63ef00251ed_15.authority = .yes ∧ e.version check_f63ef00251ed_15.authority = .yes ∧
    route check_f63ef00251ed_15 e = .yes ∧ e.performed check_f63ef00251ed_15.act = .yes ∧
    e.conformity check_f63ef00251ed_15.authority check_f63ef00251ed_15.act = .yes :=
  success_iff check_f63ef00251ed_15 e
example : tests check_f63ef00251ed_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
