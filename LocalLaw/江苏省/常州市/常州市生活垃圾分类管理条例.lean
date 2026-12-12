import Std

/- 《常州市生活垃圾分类管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
-/

namespace LocalLaw.«江苏省».«常州市».«常州市生活垃圾分类管理条例»

/- 原文
第二十八条　生活垃圾应当按照下列规定分类处理：
（一）可回收物由再生资源回收利用单位处理；
（二）有害垃圾由依法取得危险废物经营许可证的单位处理；
（三）厨余垃圾采用产沼、堆肥等资源化利用或者其他无害化方式处理；
（四）其他垃圾由符合规定的生活垃圾终端处理单位处理。
-/

/- 生活垃圾分类处理。四类生活垃圾分别适用其处理主体或处理方式要求 -/
inductive WasteCategory where
  | recyclable | hazardous | kitchen | residual

def categoryTreatment (category : WasteCategory)
    (recyclingUnit hazardousLicense resourceUse harmlessTreatment qualifiedTerminal : Bool) : Bool :=
  match category with
  | .recyclable => recyclingUnit
  | .hazardous => hazardousLicense
  | .kitchen => resourceUse || harmlessTreatment
  | .residual => qualifiedTerminal

theorem hazardous_waste_requires_license
    (recyclingUnit resourceUse harmlessTreatment qualifiedTerminal : Bool) :
    categoryTreatment .hazardous recyclingUnit false resourceUse harmlessTreatment
      qualifiedTerminal = false := by rfl

example : categoryTreatment .kitchen false false false true false = true := by decide
example : categoryTreatment .hazardous true false true true true = false := by decide

/- 原文
第二十九条　生活垃圾处理单位应当按照技术标准、行业规范和操作规程进行处理，并遵守下列规定：
（一）按照规定配备处理设施以及管理、操作人员；
（二）保持生活垃圾处理设施、设备正常运行；
（三）建立管理台账，记录每日接收、处理生活垃圾的来源、数量、类别，以及再生产品的品种、数量、去向等信息，并按照规定上传至市生活垃圾分类信息管理系统；
（四）法律、法规、规章规定的其他要求。
-/

/- 生活垃圾处理单位的处理及记录义务。遵守标准规范规程，配备设施和人员，保证设施设备正常运行，记录并按规定上传台账信息，履行其他法定要求 -/
def facilityRequirements (followsStandards equipped operational wasteRecorded
    productsRecorded uploaded otherRequirementsMet : Bool) : Bool :=
  followsStandards && equipped && operational && wasteRecorded && productsRecorded &&
    uploaded && otherRequirementsMet

theorem ledger_without_upload_is_insufficient (followsStandards equipped operational
    otherRequirementsMet : Bool) :
    facilityRequirements followsStandards equipped operational true true false
      otherRequirementsMet = false := by
  simp [facilityRequirements]

example : facilityRequirements true true true true true true true = true := by decide
example : facilityRequirements true true true true true false true = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市生活垃圾分类管理条例»
