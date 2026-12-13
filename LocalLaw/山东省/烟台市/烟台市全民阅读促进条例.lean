import Std

/- 《烟台市全民阅读促进条例》
烟台市人民代表大会常务委员会 · 索引公布日 2019-02-13，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市全民阅读促进条例»

/- 原文
第四十九条　本条例所称市、县（市、区）公共图书馆是指市、县（市、区）人民政府设立的公共图书馆。
-/

/- 仅表示本条例中市、县（市、区）公共图书馆的定义。。同时具备公共图书馆属性和由市或县（市、区）人民政府设立的条件时，属于本条例所称的公共图书馆。 -/
inductive LibraryFounder where
  | municipalGovernment
  | countyLevelGovernment
  | other
def IsLocalPublicLibrary (publicLibrary : Bool) (founder : LibraryFounder) : Bool :=
  publicLibrary &&
    (match founder with
    | .municipalGovernment | .countyLevelGovernment => true
    | .other => false)
theorem countyFounderAloneInsufficient :
    IsLocalPublicLibrary false .countyLevelGovernment = false := by decide
example : IsLocalPublicLibrary true .municipalGovernment = true := by decide
example : IsLocalPublicLibrary true .other = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市全民阅读促进条例»
