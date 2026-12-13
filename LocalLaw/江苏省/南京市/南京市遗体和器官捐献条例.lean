import Std

/- 《南京市遗体和器官捐献条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-10-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
-/

namespace LocalLaw.«江苏省».«南京市».«南京市遗体和器官捐献条例»

/- 原文
第九条　捐献完成后，市红十字会应当为捐献人制作荣誉证书。
市红十字会应当为捐献人统一设立纪念场所，定期组织开展悼念活动。
市、区人民政府应当对在遗体和器官捐献工作中做出显著成绩的单位、个人予以表彰。
-/

/- 捐献完成后的荣誉证书及显著成绩表彰。捐献完成触发市红十字会制作证书；单位或个人在捐献工作中取得显著成绩触发市、区政府表彰。 -/
def recognitionDuties (donationCompleted significantContribution : Bool) : Bool × Bool :=
  (donationCompleted, significantContribution)

theorem recognitionDutiesWithCompletedDonation (significantContribution : Bool) :
    recognitionDuties true significantContribution = (true, significantContribution) := by rfl

example : recognitionDuties true true = (true, true) := by decide
example : recognitionDuties false true = (false, true) := by decide
example : recognitionDuties true false = (true, false) := by decide

/- 原文
第二十四条　办理器官捐献登记后，捐献人可以要求变更登记内容或者撤销登记，市红十字会应当及时办理，不得以任何理由拒绝或者拖延。
-/

/- 器官捐献登记内容变更和撤销。完成登记后，捐献人要求变更登记内容或撤销登记的，市红十字会应及时办理。 -/
def timelyProcessingRequired
    (registered donorRequestedChange donorRequestedWithdrawal : Bool) : Bool :=
  registered && (donorRequestedChange || donorRequestedWithdrawal)

theorem timelyProcessingRequiredForRegisteredWithdrawal (changeRequested : Bool) :
    timelyProcessingRequired true changeRequested true = true := by
  simp [timelyProcessingRequired]

example : timelyProcessingRequired true true false = true := by decide
example : timelyProcessingRequired false false true = false := by decide
example : timelyProcessingRequired true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市遗体和器官捐献条例»


/- 《南京市遗体和器官捐献条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-10-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
-/

namespace LocalLaw.«江苏省».«南京市».«南京市遗体和器官捐献条例».Extra37

/- 原文
第三十七条　捐献登记证书（卡）、捐献证明和荣誉证书，由市红十字会统一印制。
-/

/- 全文。捐献登记证卡、证明和荣誉证书由市红十字会统一印制。 -/
def donationDocumentPrinter37 (municipalRedCross registrationCard donationProof honorCertificate unifiedPrinting : Bool) : Bool := municipalRedCross && (registrationCard || donationProof || honorCertificate) && unifiedPrinting
theorem donationDocumentPrinter37Positive : donationDocumentPrinter37 true false false true true = true := rfl
example : donationDocumentPrinter37 true false false true true = true := rfl
example : donationDocumentPrinter37 false false false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市遗体和器官捐献条例».Extra37
