import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第三条（节选）　本市行政区域内十八至六十周岁的男性公民和十八至五十五周岁的女性公民，除丧失劳动能力者外，应当按照法律、法规和本条例规定参加义务植树活动。
按明文援引核对办理
-/
def check_1c6400d2e016_3 : Rule :=
  ⟨"本市行政区域内十八至六十周岁的男性公民和十八至五十五周岁的女性公民，除丧失劳动能力者外，应当", "按照", "法律、法规和本条例规定", "参加义务植树活动", .direct⟩
theorem rule_1c6400d2e016_3 (e : Evidence) :
    review check_1c6400d2e016_3 e = success check_1c6400d2e016_3.mode ↔
    e.scope check_1c6400d2e016_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c6400d2e016_3.authority = .yes ∧ e.version check_1c6400d2e016_3.authority = .yes ∧
    route check_1c6400d2e016_3 e = .yes ∧ e.performed check_1c6400d2e016_3.act = .yes ∧
    e.conformity check_1c6400d2e016_3.authority check_1c6400d2e016_3.act = .yes :=
  success_iff check_1c6400d2e016_3 e
example : tests check_1c6400d2e016_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
