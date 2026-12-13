import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三十三条（节选）　财政、审计、国有资产监督管理等部门按照各自职责和有关规定，对城市更新中的财政资金、国有资源、国有资产使用情况进行监督。
按明文援引核对办理
-/
def check_4464008d9449_33 : Rule :=
  ⟨"财政、审计、国有资产监督管理等部门", "按照", "各自职责和有关规定", "对城市更新中的财政资金、国有资源、国有资产使用情况进行监督", .direct⟩
theorem rule_4464008d9449_33 (e : Evidence) :
    review check_4464008d9449_33 e = success check_4464008d9449_33.mode ↔
    e.scope check_4464008d9449_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4464008d9449_33.authority = .yes ∧ e.version check_4464008d9449_33.authority = .yes ∧
    route check_4464008d9449_33 e = .yes ∧ e.performed check_4464008d9449_33.act = .yes ∧
    e.conformity check_4464008d9449_33.authority check_4464008d9449_33.act = .yes :=
  success_iff check_4464008d9449_33 e
example : tests check_4464008d9449_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
