import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十二条（节选）　因见义勇为依法评定为烈士的，或者依法认定为因工死亡的，其遗属分别按照《烈士褒扬条例》或者《工伤保险条例》的规定落实待遇。
按明文援引核对办理
-/
def check_d13b2347e786_22 : Rule :=
  ⟨"因见义勇为依法评定为烈士的，或者依法认定为因工死亡的，其遗属分别", "按照", "《烈士褒扬条例》或者《工伤保险条例》的规定", "落实待遇", .direct⟩
theorem rule_d13b2347e786_22 (e : Evidence) :
    review check_d13b2347e786_22 e = success check_d13b2347e786_22.mode ↔
    e.scope check_d13b2347e786_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d13b2347e786_22.authority = .yes ∧ e.version check_d13b2347e786_22.authority = .yes ∧
    route check_d13b2347e786_22 e = .yes ∧ e.performed check_d13b2347e786_22.act = .yes ∧
    e.conformity check_d13b2347e786_22.authority check_d13b2347e786_22.act = .yes :=
  success_iff check_d13b2347e786_22 e
example : tests check_d13b2347e786_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
