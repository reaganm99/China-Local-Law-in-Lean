import Std

/- 《白城市市容和环境卫生管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2026-10-12，施行日 2026-10-12
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
-/

namespace LocalLaw.«吉林省».«白城市».«白城市市容和环境卫生管理条例»

/- 原文
第三十条　对妨碍、阻挠市容和环境卫生行政执法人员执行公务的，由公安机关依法查处。
-/

/- 第三十条查处机关。妨碍或阻挠市容和环境卫生行政执法人员执行公务的，由公安机关依法查处。 -/
def publicSecurityHandlesInterference (coveredOfficer performingOfficialDuties impedes obstructs : Bool) :
    Bool :=
  coveredOfficer && performingOfficialDuties && (impedes || obstructs)

theorem publicSecurityHandlesInterferenceWithOfficialDuties
    (coveredOfficer performingOfficialDuties impedes obstructs : Bool) :
    publicSecurityHandlesInterference coveredOfficer performingOfficialDuties impedes obstructs = true ↔
      coveredOfficer = true ∧ performingOfficialDuties = true ∧ (impedes = true ∨ obstructs = true) := by
  simp [publicSecurityHandlesInterference, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : publicSecurityHandlesInterference true true false true = true := by decide
example : publicSecurityHandlesInterference true false true true = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市市容和环境卫生管理条例»
