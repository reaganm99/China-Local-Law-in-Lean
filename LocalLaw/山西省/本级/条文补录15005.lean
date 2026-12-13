import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十四条（节选）　客运出租汽车应当安装出租标志，并在指定位置载明企业名称和监督电话，
明示并列义务同案核对
-/
def check_4729a5747ba5_14 : Rule :=
  ⟨"客运出租汽车应当", "安装出租标志", "在指定位置载明企业名称和监督电话"⟩
theorem rule_4729a5747ba5_14 (e : Evidence) :
    review check_4729a5747ba5_14 e = .both ↔ e.scope = .yes ∧ e.record check_4729a5747ba5_14.first = .yes ∧
    e.record check_4729a5747ba5_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_4729a5747ba5_14 e
example : tests check_4729a5747ba5_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
