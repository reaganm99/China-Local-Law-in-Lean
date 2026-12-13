import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十七条（节选）　建设行政主管部门路政管理人员执行公务时，应当佩带标志，并主动出示行政执法证件，
明示并列义务同案核对
-/
def check_a8236ae3b22d_37 : Rule :=
  ⟨"建设行政主管部门路政管理人员执行公务时，应当", "佩带标志", "主动出示行政执法证件"⟩
theorem rule_a8236ae3b22d_37 (e : Evidence) :
    review check_a8236ae3b22d_37 e = .both ↔ e.scope = .yes ∧ e.record check_a8236ae3b22d_37.first = .yes ∧
    e.record check_a8236ae3b22d_37.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a8236ae3b22d_37 e
example : tests check_a8236ae3b22d_37 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
