import Std

/- 《乌鲁木齐市城市热力管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612862217e2136
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市热力管理条例»

/- 原文
第二十一条　城市供热经营许可证有效期为五年。
-/

/- 供热经营许可证期限。城市供热经营许可证有效期为五年 -/
def heatingLicenseDurationMatches (urbanHeatingBusinessLicense : Bool) (statedYears : Nat) : Bool :=
  urbanHeatingBusinessLicense && decide (statedYears = 5)

theorem heatingLicenseFiveYears :
    heatingLicenseDurationMatches true 5 = true ∧
    heatingLicenseDurationMatches true 6 = false := by decide

example : heatingLicenseDurationMatches true 5 = true := by decide
example : heatingLicenseDurationMatches false 5 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市热力管理条例»
