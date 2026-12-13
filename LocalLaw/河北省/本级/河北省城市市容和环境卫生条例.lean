import Std

/- 《河北省城市市容和环境卫生条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
-/

namespace LocalLaw.«河北省».«本级».«河北省城市市容和环境卫生条例»

/- 原文
第二条　本省行政区域内县级以上人民政府所在地的城区城市市容和环境卫生管理活动，适用本条例。前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。
-/

/- 适用与参照适用。县级以上人民政府所在地的城区直接适用。其他建制镇城区经上一级人民政府决定，可以参照执行 -/
inductive SanitationApplication where
  | direct | byReference | outside
  deriving DecidableEq

def sanitationApplication (countySeatUrban otherTownUrban superiorDecision : Bool) :
    SanitationApplication :=
  if countySeatUrban then .direct
  else if otherTownUrban && superiorDecision then .byReference
  else .outside

theorem townReference_iff (seat town decision : Bool) :
    sanitationApplication seat town decision = .byReference ↔
      seat = false ∧ town = true ∧ decision = true := by
  cases seat <;> cases town <;> cases decision <;> decide

example : sanitationApplication false true true = .byReference := rfl
example : sanitationApplication false true false = .outside := rfl
example : sanitationApplication true true true = .direct := rfl

/- 原文
第十四条　城市道路及其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生等设施，应当保持安全、整洁、完好，并与周围景观相协调，出现破旧、污损、丢失的，维护管理单位应当及时修复、更换或者补设。
-/

/- 公共场所设施出现缺损时的处置。设施出现破旧、污损或丢失时，维护管理单位应及时修复、更换或补设 -/
def facilityRemedy (worn defaced lost timelyRepair timelyReplace timelyReinstall : Bool) :
    Bool :=
  !(worn || defaced || lost) || timelyRepair || timelyReplace || timelyReinstall

theorem facilityRemedy_missing (worn defaced lost : Bool)
    (defect : worn = true ∨ defaced = true ∨ lost = true) :
    facilityRemedy worn defaced lost false false false = false := by
  rcases defect with h | h | h
  · simp [facilityRemedy, h]
  · simp [facilityRemedy, h]
  · simp [facilityRemedy, h]

example : facilityRemedy false false true false false true = true := rfl
example : facilityRemedy false true false false false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省城市市容和环境卫生条例»
