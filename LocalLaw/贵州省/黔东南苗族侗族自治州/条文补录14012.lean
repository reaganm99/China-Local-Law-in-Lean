import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十七条（节选）　在㵲阳河通航的船舶应当配备污水、废油、垃圾等污染物、废弃物收集设施，并持有合法有效的防止水域环境污染的证书与文书，
明示并列义务同案核对
-/
def check_5a1b3fc336a1_47 : Rule :=
  ⟨"在㵲阳河通航的船舶应当", "配备污水、废油、垃圾等污染物、废弃物收集设施", "持有合法有效的防止水域环境污染的证书与文书"⟩
theorem rule_5a1b3fc336a1_47 (e : Evidence) :
    review check_5a1b3fc336a1_47 e = .both ↔ e.scope = .yes ∧ e.record check_5a1b3fc336a1_47.first = .yes ∧
    e.record check_5a1b3fc336a1_47.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_5a1b3fc336a1_47 e
example : tests check_5a1b3fc336a1_47 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
