import Std

/- 《朔州市固体废物污染环境防治条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2021-12-20
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市固体废物污染环境防治条例»

/- 原文
第十四条　市、县（市、区）生态环境主管部门应当通过书面核查和实地检查等方式，加强对危险废物经营单位的监督检查，并定期向社会公布本行政区域内危险废物经营单位基本信息。
前款所述的基本信息应当包含企业名称、发证机关、许可证编号、法定代表人、设施地址、核准经营方式、核准经营废物类别、核准经营规模、许可证有效期等。
-/

/- 危险废物经营单位公开基本信息。检查公开信息是否包含条款明列的九个字段 -/
structure OperatorDisclosure where
  companyName : Bool
  issuer : Bool
  licenseNumber : Bool
  legalRepresentative : Bool
  facilityAddress : Bool
  approvedMethod : Bool
  approvedWasteCategories : Bool
  approvedScale : Bool
  licenseValidity : Bool

def listedFieldsPresent (disclosure : OperatorDisclosure) : Bool :=
  disclosure.companyName && disclosure.issuer && disclosure.licenseNumber &&
  disclosure.legalRepresentative && disclosure.facilityAddress &&
  disclosure.approvedMethod && disclosure.approvedWasteCategories &&
  disclosure.approvedScale && disclosure.licenseValidity

theorem missingValidityFailsDisclosure (disclosure : OperatorDisclosure)
    (missing : disclosure.licenseValidity = false) :
    listedFieldsPresent disclosure = false := by
  simp [listedFieldsPresent, missing]

example : listedFieldsPresent ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : listedFieldsPresent ⟨true, true, false, true, true, true, true, true, true⟩ = false := by decide

/- 原文
第二十四条　机动车保养维修单位，应当制定危险废物管理制度和操作规程，配备建设废矿物油、废铅蓄电池等危险废物贮存场所和设施，进行分类贮存，并采取防渗漏、防雨、防晒等污染防治措施。
-/

/- 机动车维修单位危险废物管理。核对制度、操作规程、贮存设施、分类贮存和明列的污染防治措施 -/
def listedMaintenanceMeasures (managementSystem procedures facilities sortedStorage
    leakProtection rainProtection sunProtection : Bool) : Bool :=
  managementSystem && procedures && facilities && sortedStorage &&
  leakProtection && rainProtection && sunProtection

theorem missingSortedStorageFails (managementSystem procedures facilities
    leakProtection rainProtection sunProtection : Bool) :
    listedMaintenanceMeasures managementSystem procedures facilities false
      leakProtection rainProtection sunProtection = false := by
  simp [listedMaintenanceMeasures]

example : listedMaintenanceMeasures true true true true true true true = true := by decide
example : listedMaintenanceMeasures true true true true true false true = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市固体废物污染环境防治条例»
