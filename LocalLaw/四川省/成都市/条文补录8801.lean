import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第八条（节选）　市规划和自然资源、生态环境、水行政主管部门以及其他有关主管部门在编制涉及三岔湖区域的各类规划时，应当以成都市国土空间规划为依据，并与都江堰灌区总体规划、成都东部新区国土空间规划相协调，
明示并列义务同案核对
-/
def check_fd93cda3a578_8 : Rule :=
  ⟨"市规划和自然资源、生态环境、水行政主管部门以及其他有关主管部门在编制涉及三岔湖区域的各类规划时，应当", "以成都市国土空间规划为依据", "与都江堰灌区总体规划、成都东部新区国土空间规划相协调"⟩
theorem rule_fd93cda3a578_8 (e : Evidence) :
    review check_fd93cda3a578_8 e = .both ↔ e.scope = .yes ∧ e.record check_fd93cda3a578_8.first = .yes ∧
    e.record check_fd93cda3a578_8.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_fd93cda3a578_8 e
example : tests check_fd93cda3a578_8 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
