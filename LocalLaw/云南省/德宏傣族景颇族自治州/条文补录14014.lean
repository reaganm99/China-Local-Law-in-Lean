import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十二条（节选）　网格化联动部门对委托网格承担的工作任务，应当将相应的人员、经费配置到网格，并对网格员进行业务指导、技能培训，
明示并列义务同案核对
-/
def check_689f1197be44_22 : Rule :=
  ⟨"网格化联动部门对委托网格承担的工作任务，应当", "将相应的人员、经费配置到网格", "对网格员进行业务指导、技能培训"⟩
theorem rule_689f1197be44_22 (e : Evidence) :
    review check_689f1197be44_22 e = .both ↔ e.scope = .yes ∧ e.record check_689f1197be44_22.first = .yes ∧
    e.record check_689f1197be44_22.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_689f1197be44_22 e
example : tests check_689f1197be44_22 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
