import Std

/- 《黑河市寒区试车产业服务条例》
黑河市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市寒区试车产业服务条例»

/- 原文
第十七条　因恶劣天气影响交通安全需要封闭道路的，公安机关交通管理部门、住房和城乡建设部门应当积极采取措施，为试验车辆进出试车场地提供保障和便利。
-/

/- 恶劣天气下试车通行保障。因恶劣天气影响交通安全而需要封闭道路时，交管和住建部门均须采取措施保障试验车辆进出试车场地 -/
def TrialAccessCompliant (weatherRequiresClosure trafficPoliceActs housingDepartmentActs : Bool) : Prop :=
  weatherRequiresClosure = true → trafficPoliceActs = true ∧ housingDepartmentActs = true

theorem weatherClosureRequiresBothDepartments (police housing : Bool)
    (compliant : TrialAccessCompliant true police housing) :
    police = true ∧ housing = true :=
  compliant rfl

example : TrialAccessCompliant true true true := by
  unfold TrialAccessCompliant
  decide

example : ¬ TrialAccessCompliant true true false := by
  unfold TrialAccessCompliant
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市寒区试车产业服务条例»
