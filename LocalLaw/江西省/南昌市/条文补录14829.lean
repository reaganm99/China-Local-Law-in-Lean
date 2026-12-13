import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十七条（节选）　运输单位应当组织运输车辆加装车牌号识别灯，并保持车牌号识别灯的照明有效、完好，
明示并列义务同案核对
-/
def check_d6e0ab594e11_17 : Rule :=
  ⟨"运输单位应当", "组织运输车辆加装车牌号识别灯", "保持车牌号识别灯的照明有效、完好"⟩
theorem rule_d6e0ab594e11_17 (e : Evidence) :
    review check_d6e0ab594e11_17 e = .both ↔ e.scope = .yes ∧ e.record check_d6e0ab594e11_17.first = .yes ∧
    e.record check_d6e0ab594e11_17.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d6e0ab594e11_17 e
example : tests check_d6e0ab594e11_17 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十七条（节选）　新建、改建、扩建城市道路，市政行政管理部门应当在开工4个月前发布公告并书面通知相关单位；
明示并列义务同案核对
-/
def check_626236e74fa5_17 : Rule :=
  ⟨"新建、改建、扩建城市道路，市政行政管理部门应当", "在开工4个月前发布公告", "书面通知相关单位"⟩
theorem rule_626236e74fa5_17 (e : Evidence) :
    review check_626236e74fa5_17 e = .both ↔ e.scope = .yes ∧ e.record check_626236e74fa5_17.first = .yes ∧
    e.record check_626236e74fa5_17.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_626236e74fa5_17 e
example : tests check_626236e74fa5_17 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
