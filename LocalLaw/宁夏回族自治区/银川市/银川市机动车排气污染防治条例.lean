import Std

/- 《银川市机动车排气污染防治条例》
银川市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市机动车排气污染防治条例»

/- 原文
第六条　本市机动车污染物排放标准执行国家机动车污染物排放标准。
-/

/- 本市执行的机动车污染物排放标准来源。在国家标准和市自定标准的来源选项上，执行国家标准。 -/
inductive VehicleEmissionStandardSource where
  | national
  | separateMunicipal

def appliesInYinchuan : VehicleEmissionStandardSource → Bool
  | .national => true
  | .separateMunicipal => false

theorem municipalStandardRejectsSeparateLocalStandard :
    appliesInYinchuan .separateMunicipal = false := rfl

example : appliesInYinchuan .national = true := rfl
example : appliesInYinchuan .separateMunicipal = false := rfl

/- 原文
第十条　未达到本市机动车注册登记、转移登记执行的机动车污染物排放标准的机动车，公安机关交通管理部门不予办理注册登记、转移登记。
-/

/- 注册登记和转移登记中的排放标准拒办条件。车辆未达到所办登记适用标准时，公安机关交通管理部门不予办理。 -/
inductive EmissionRegistrationKind where
  | initial
  | transfer
  | other

def refusalUnderEmissionArticle (kind : EmissionRegistrationKind) (meetsApplicableStandard : Bool) : Bool :=
  match kind with
  | .initial | .transfer => !meetsApplicableStandard
  | .other => false

theorem bothRegistrationKindsRefusedBelowStandard :
    refusalUnderEmissionArticle .initial false = true ∧
      refusalUnderEmissionArticle .transfer false = true := by decide

example : refusalUnderEmissionArticle .transfer false = true := rfl
example : refusalUnderEmissionArticle .initial true = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市机动车排气污染防治条例»
