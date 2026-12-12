import Std

/- 《苏州市消防条例》
苏州市人民代表大会常务委员会 · 索引公布日 2012-01-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市消防条例»

/- 原文
第十四条　市、县级市（区）人民政府应当逐步建立城乡消防安全远程管理系统，完善火灾防范和预警机制。
设有自动消防设施的单位，应当将实时监控信号接入城乡消防安全远程管理系统，接受消防安全远程监管。
-/

/- 城乡消防管理的政府职责。市、县级市（区）人民政府应当逐步建立城乡消防安全远程管理系统，完善火灾防范和预警机制。定义只检验第一款列出的职责事项。 -/
def municipalFireManagementMeasures
    (gradualSystemEstablishment preventionImprovement warningImprovement : Bool) : Bool :=
  gradualSystemEstablishment && preventionImprovement && warningImprovement

theorem municipalFireManagementMeasures_iff (system prevention warning : Bool) :
    municipalFireManagementMeasures system prevention warning = true ↔
      system = true ∧ prevention = true ∧ warning = true := by
  cases system <;> cases prevention <;> cases warning <;> decide

example : municipalFireManagementMeasures true true true = true := rfl
example : municipalFireManagementMeasures true true false = false := rfl

/- 原文
第十五条　建筑消防设施检测、维修、保养，电气消防安全检测，消防安全监测、评估，灭火器材维修等消防技术服务机构及其执业人员，应当依法取得相应的资质、资格。
在本市行政区域内从事消防技术服务的机构，应当持资质证书及其执业人员资格证书等有关资料向市公安机关消防机构备案。
-/

/- 消防技术服务机构备案资料。在苏州市行政区域内从事消防技术服务的机构应当向市公安机关消防机构备案。定义检验第二款明列的机构资质证书和执业人员资格证书，条文还提及其他有关资料。 -/
def fireServiceFilingListedDocuments
    (servesInCity institutionCertificate personnelCertificates : Bool) : Bool :=
  !servesInCity || (institutionCertificate && personnelCertificates)

theorem fireServiceFilingListedDocuments_iff (institution personnel : Bool) :
    fireServiceFilingListedDocuments true institution personnel = true ↔
      institution = true ∧ personnel = true := by
  cases institution <;> cases personnel <;> decide

example : fireServiceFilingListedDocuments true true true = true := rfl
example : fireServiceFilingListedDocuments true true false = false := rfl
example : fireServiceFilingListedDocuments false false false = true := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市消防条例»
