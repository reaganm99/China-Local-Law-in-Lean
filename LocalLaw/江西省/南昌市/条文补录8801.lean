import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十六条（节选）　接触直接入口食品、熟食制品的场内经营者应当持有效健康证明，并配备防尘、防蝇、防鼠、防虫设施设备，
明示并列义务同案核对
-/
def check_738bdd90df0a_26 : Rule :=
  ⟨"接触直接入口食品、熟食制品的场内经营者应当", "持有效健康证明", "配备防尘、防蝇、防鼠、防虫设施设备"⟩
theorem rule_738bdd90df0a_26 (e : Evidence) :
    review check_738bdd90df0a_26 e = .both ↔ e.scope = .yes ∧ e.record check_738bdd90df0a_26.first = .yes ∧
    e.record check_738bdd90df0a_26.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_738bdd90df0a_26 e
example : tests check_738bdd90df0a_26 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
