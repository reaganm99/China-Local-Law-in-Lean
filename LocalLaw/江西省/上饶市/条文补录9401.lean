import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十七条（节选）　单位和个体经营者设置招牌应当符合城市容貌标准和有关技术规范，并按照规定办理相关手续。
按明文援引核对办理
-/
def check_b173d151d448_37 : Rule :=
  ⟨"单位和个体经营者设置招牌应当符合城市容貌标准和有关技术规范，并", "按照", "规定", "办理相关手续", .direct⟩
theorem rule_b173d151d448_37 (e : Evidence) :
    review check_b173d151d448_37 e = success check_b173d151d448_37.mode ↔
    e.scope check_b173d151d448_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b173d151d448_37.authority = .yes ∧ e.version check_b173d151d448_37.authority = .yes ∧
    route check_b173d151d448_37 e = .yes ∧ e.performed check_b173d151d448_37.act = .yes ∧
    e.conformity check_b173d151d448_37.authority check_b173d151d448_37.act = .yes :=
  success_iff check_b173d151d448_37 e
example : tests check_b173d151d448_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
