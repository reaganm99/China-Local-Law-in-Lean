import Std

/- 《浙江省特种设备安全管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
-/

namespace LocalLaw.«浙江省».«本级».«浙江省特种设备安全管理条例»

/- 原文
第八条　特种设备的销售者应当建立并执行进货检查验收制度，验明特种设备出厂时应当附有的符合安全技术规范要求的设计文件、产品质量检验合格证明、安装及使用维修说明、监督检验证明等文件。
-/

/- 销售者进货检查验收及随附文件。销售者须建立并执行进货检查验收制度，查验依法应随附且符合要求的文件。文件是否已查验由外部事实提供。 -/
def sellerAcceptance (systemEstablished systemExecuted requiredDocumentsVerified : Bool) : Bool :=
  systemEstablished && systemExecuted && requiredDocumentsVerified

theorem inspectionSystemMustBeExecuted (established verified : Bool) :
    sellerAcceptance established false verified = false := by
  simp [sellerAcceptance]

example : sellerAcceptance true true true = true := by decide
example : sellerAcceptance true true false = false := by decide

/- 原文
第十七条　禁止转让、出租和出借下列证书、文件或者标识：
（一）特种设备生产许可证书；
（二）检验、检测机构核准证书；
（三）特种设备使用登记证书；
（四）特种设备作业人员证书或者检验、检测人员证书；
（五）检验、检测机构的检验、检测结果或者鉴定结论；
（六）检验、检测机构的检验、检测标识。
-/

/- 特种设备相关证书、文件及标识的流转限制。禁止将条文列明的证书、文件或者标识转让、出租或出借。列举范围由外部事实提供。 -/
def prohibitedDocumentMovement (listed transferred rented lent : Bool) : Bool :=
  listed && (transferred || rented || lent)

theorem listedDocumentMovementsProhibited :
    prohibitedDocumentMovement true true false false = true ∧
    prohibitedDocumentMovement true false true false = true ∧
    prohibitedDocumentMovement true false false true = true := by decide

example : prohibitedDocumentMovement true false false true = true := by decide
example : prohibitedDocumentMovement false true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省特种设备安全管理条例»
