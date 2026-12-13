import Std

/- 《大同市机动车排气污染防治条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
-/

namespace LocalLaw.«山西省».«大同市».«大同市机动车排气污染防治条例»

/- 原文
第十条　实行机动车排气污染定期环保检验制度，机动车生产企业和机动车所有人应当依法进行机动车排放检验。
机动车排放检验机构应当严格按照机动车排放检验标准检验车辆，并将排放检验数据和电子检验报告上传市、县（区）生态环境主管部门，出具由生态环境主管部门统一编码的排放检验报告。机动车安全技术检验机构应当将排放检验合格报告拍照后，上传公安机关交通管理部门。
-/

/- 机动车排放检验机构的检验和报告。按标准检验车辆，向市、县（区）生态环境主管部门上传数据和电子报告，并出具统一编码的报告。此处刻画排放检验机构职责。 -/
def inspectionAgencyCompliance
    (followedStandards dataUploaded electronicReportUploaded codedReportIssued : Bool) : Bool :=
  followedStandards && dataUploaded && electronicReportUploaded && codedReportIssued

theorem electronicReportUploadRequired :
    inspectionAgencyCompliance true true false true = false := by decide

example : inspectionAgencyCompliance true true true true = true := by decide
example : inspectionAgencyCompliance true false true true = false := by decide

/- 原文
第十七条　违反本条例规定，生产、销售、进口超过国家规定的污染物排放标准的机动车的，或者生产、销售不符合规定标准的车用燃料的，由依法行使监督管理权的部门依照有关法律、法规的规定处罚。
-/

/- 超标机动车或不合格车用燃料的产销等行为。机动车超国家规定污染物排放标准时，生产、销售或进口触发本条。车用燃料不符合规定标准时，生产或销售触发本条。 -/
def article17Applies
    (vehicleExceedsLimit vehicleProduced vehicleSold vehicleImported
      fuelNoncompliant fuelProduced fuelSold : Bool) : Bool :=
  (vehicleExceedsLimit && (vehicleProduced || vehicleSold || vehicleImported)) ||
  (fuelNoncompliant && (fuelProduced || fuelSold))

theorem vehicleImportAloneTriggersArticle (fuelNoncompliant : Bool) :
    article17Applies true false false true fuelNoncompliant false false = true := by
  rfl

example : article17Applies false false false false true false true = true := by decide
example : article17Applies false true true true true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市机动车排气污染防治条例»
