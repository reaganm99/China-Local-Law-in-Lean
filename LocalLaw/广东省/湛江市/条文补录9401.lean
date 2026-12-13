import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第十三条（节选）　红树林年度造林达到规定面积和标准的，按照国家和省的规定给予新增建设用地计划指标奖励。
按明文援引核对办理
-/
def check_40ff8699c5b7_13 : Rule :=
  ⟨"红树林年度造林达到规定面积和标准的，", "按照", "国家和省的规定", "给予新增建设用地计划指标奖励", .direct⟩
theorem rule_40ff8699c5b7_13 (e : Evidence) :
    review check_40ff8699c5b7_13 e = success check_40ff8699c5b7_13.mode ↔
    e.scope check_40ff8699c5b7_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_40ff8699c5b7_13.authority = .yes ∧ e.version check_40ff8699c5b7_13.authority = .yes ∧
    route check_40ff8699c5b7_13 e = .yes ∧ e.performed check_40ff8699c5b7_13.act = .yes ∧
    e.conformity check_40ff8699c5b7_13.authority check_40ff8699c5b7_13.act = .yes :=
  success_iff check_40ff8699c5b7_13 e
example : tests check_40ff8699c5b7_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
