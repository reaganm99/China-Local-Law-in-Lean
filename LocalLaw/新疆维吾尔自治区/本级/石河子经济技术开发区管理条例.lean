import Std

/- 《石河子经济技术开发区管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d716647002d96
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«石河子经济技术开发区管理条例»

/- 原文
第十三条　开发区行政管理机构实行政务公开制度，应当将其履行职责的依据和行政许可事项、收费事项、办事程序、办理时限和服务信息等，通过公众媒体公开或者在其承办业务的场所予以公布。
开发区对涉及公共利益的重大事项应当举行听证。
-/

/- 重大公共事项听证。事项重大且涉及公共利益时应举行听证。 -/
def hearingRequired (major publicInterest : Bool) : Bool :=
  major && publicInterest

theorem hearing_requires_both_conditions (major publicInterest : Bool) :
    hearingRequired major publicInterest = true ↔ major = true ∧ publicInterest = true := by
  cases major <;> cases publicInterest <;> decide

example : hearingRequired true true = true := by decide
example : hearingRequired true false = false := by decide

/- 原文
第二十三条　开发区设立综合服务窗口。在开发区设立企业的相关手续可以在综合服务窗口办理，也可委托管委会代为办理。
相关手续需要在市人民政府有关部门办理的，有关部门应当在规定的期限内办理，手续齐全的，应当当场予以办理。
-/

/- 市级部门当场办理。相关手续须由市政府有关部门办理且手续齐全时，应当场办理。 -/
def onTheSpotRequired (cityDepartment documentsComplete : Bool) : Bool :=
  cityDepartment && documentsComplete

theorem complete_city_procedures_processed_on_the_spot
    (cityDepartment documentsComplete : Bool) :
    onTheSpotRequired cityDepartment documentsComplete = true ↔
      cityDepartment = true ∧ documentsComplete = true := by
  cases cityDepartment <;> cases documentsComplete <;> decide

example : onTheSpotRequired true true = true := by decide
example : onTheSpotRequired true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«石河子经济技术开发区管理条例»
