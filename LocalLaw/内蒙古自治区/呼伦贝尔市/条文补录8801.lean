import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十一条（节选）　城镇绿化保护和管理单位或者个人，应当按照城镇绿化养护技术规范和标准进行管护，并定期进行检查，
明示并列义务同案核对
-/
def check_716b915a4f5e_31 : Rule :=
  ⟨"城镇绿化保护和管理单位或者个人，应当", "按照城镇绿化养护技术规范和标准进行管护", "定期进行检查"⟩
theorem rule_716b915a4f5e_31 (e : Evidence) :
    review check_716b915a4f5e_31 e = .both ↔ e.scope = .yes ∧ e.record check_716b915a4f5e_31.first = .yes ∧
    e.record check_716b915a4f5e_31.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_716b915a4f5e_31 e
example : tests check_716b915a4f5e_31 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
