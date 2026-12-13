import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第十三条（节选）　业主大会定期会议应当按照业主大会议事规则的规定，由业主委员会组织召开。
按明文援引核对办理
-/
def check_a18a1f7e6601_13 : Rule :=
  ⟨"业主大会定期会议应当", "按照", "业主大会议事规则的规定", "由业主委员会组织召开", .direct⟩
theorem rule_a18a1f7e6601_13 (e : Evidence) :
    review check_a18a1f7e6601_13 e = success check_a18a1f7e6601_13.mode ↔
    e.scope check_a18a1f7e6601_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a18a1f7e6601_13.authority = .yes ∧ e.version check_a18a1f7e6601_13.authority = .yes ∧
    route check_a18a1f7e6601_13 e = .yes ∧ e.performed check_a18a1f7e6601_13.act = .yes ∧
    e.conformity check_a18a1f7e6601_13.authority check_a18a1f7e6601_13.act = .yes :=
  success_iff check_a18a1f7e6601_13 e
example : tests check_a18a1f7e6601_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
