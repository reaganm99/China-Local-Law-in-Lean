import Std

/- 《大同市消防条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-04-21，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
-/

namespace LocalLaw.«山西省».«大同市».«大同市消防条例»

/- 原文
第十五条　公众聚集场所在投入使用、营业前，经建设工程消防设计审查验收主管部门消防验收合格或者备案通过后，建设单位或者使用单位应当向市、县（区）人民政府消防救援机构申请消防安全检查。
经消防安全检查合格投入使用、营业的公众聚集场所，场所名称、地址、消防安全责任人、使用性质等事项发生变化的，应当重新申请消防安全检查。
-/

/- 第一款首次申请义务。公众聚集场所在投入使用、营业前，消防验收合格或备案通过，建设单位或者使用单位应当申请消防安全检查。 -/
def initialInspectionApplicationRequired
    (publicGatheringSite beforeUseOrBusiness acceptancePassed filingPassed : Bool) : Bool :=
  publicGatheringSite && beforeUseOrBusiness && (acceptancePassed || filingPassed)

theorem approvedFilingTriggersPreopeningApplication :
    initialInspectionApplicationRequired true true false true = true := by rfl

example : initialInspectionApplicationRequired true true true false = true := by decide
example : initialInspectionApplicationRequired true true false false = false := by decide
example : initialInspectionApplicationRequired false true true true = false := by decide

/- 原文
第三十条　任何单位和个人发现消防安全违法行为或者火灾隐患，可以向消防救援机构和其他有关部门投诉或者举报，接到投诉或者举报的单位应当及时调查处理，并对投诉、举报人的信息依法予以保密。
-/

/- 投诉举报受理后义务。接到消防安全投诉或者举报的单位应当及时调查处理，并依法对投诉、举报人的信息保密。 -/
def responseDuties (complaintReceived reportReceived : Bool) : Prop :=
  complaintReceived = true ∨ reportReceived = true

theorem receivedReportTriggersHandlingAndConfidentiality
    (complaintReceived reportReceived : Bool)
    (timelyInvestigationAndHandling lawfulConfidentiality : Prop)
    (report : reportReceived = true)
    (handling : responseDuties complaintReceived reportReceived → timelyInvestigationAndHandling)
    (confidentiality : responseDuties complaintReceived reportReceived → lawfulConfidentiality) :
    timelyInvestigationAndHandling ∧ lawfulConfidentiality :=
  ⟨handling (Or.inr report), confidentiality (Or.inr report)⟩

example : responseDuties true false := Or.inl rfl
example : ¬ responseDuties false false := by
  unfold responseDuties
  decide

end LocalLaw.«山西省».«大同市».«大同市消防条例»


/- 《大同市消防条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-04-21，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
-/

namespace LocalLaw.«山西省».«大同市».«大同市消防条例».Extra18

/- 原文
第十八条　同一建筑物由两个以上单位管理或者使用的，应当明确各方的消防安全责任，并确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理，不得设置影响疏散的分隔设施。
-/

/- 共同管理使用的责任划分。同一建筑物由至少两个单位管理使用时明确各方责任并确定共用部位统一管理人 -/
def jointBuildingFireManagement (multipleUnits sharedBuilding delineatesResponsibilities appointedCommonAreaManager : Bool) : Bool :=
  multipleUnits && sharedBuilding && delineatesResponsibilities && appointedCommonAreaManager

theorem jointBuildingFireManagementBoundary :
    jointBuildingFireManagement true true true true = true ∧ jointBuildingFireManagement true true true false = false := by decide

example : jointBuildingFireManagement true true true true = true := by decide
example : jointBuildingFireManagement true true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市消防条例».Extra18
