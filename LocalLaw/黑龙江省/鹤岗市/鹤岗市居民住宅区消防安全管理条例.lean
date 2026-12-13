import Std

/- 《鹤岗市居民住宅区消防安全管理条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市居民住宅区消防安全管理条例»

/- 原文
第八条　居民住宅区的业主、物业使用人应当依法履行下列消防安全主体责任：
（一）遵守消防法律法规，遵守所在居民住宅区消防安全管理规约和消防安全管理规定的消防安全事项，执行业主大会和业主委员会依法作出的有关消防安全管理工作的决定；
（二）按照自然资源部门批准或者不动产权证书载明的用途使用物业；
（三）爱护消防设施及器材，配合居民委员会和物业服务人做好其管理区域内的消防安全管理工作；
（四）做好儿童、老人、精神疾病患者、智力障碍者等人员的看护和消防安全教育；
（五）依法安全用火、用电、用油、用气，做好自用房屋、自用设备和场地的消防安全工作，配合燃气、电力等相关单位开展消防安全检查工作，及时消除火灾隐患；
（六）法律、法规规定的其他消防安全责任。
-/

/- 第二项，业主和物业使用人的物业用途。物业用途可依据自然资源部门批准或不动产权证书载明 -/
def permittedPropertyUse (matchesApproval matchesCertificate : Bool) : Bool :=
  matchesApproval || matchesCertificate

theorem useWithoutEitherBasis (matchesApproval matchesCertificate : Bool)
    (approval : matchesApproval = false) (certificate : matchesCertificate = false) :
    permittedPropertyUse matchesApproval matchesCertificate = false := by
  simp [permittedPropertyUse, approval, certificate]

example : permittedPropertyUse false true = true := by decide
example : permittedPropertyUse false false = false := by decide

/- 原文
第九条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任：
（一）制定居民住宅区消防安全管理规约；
（二）组织、督促业主、物业使用人遵守消防安全管理规定，监督管理规约和物业服务合同约定的消防安全事项；
（三）配合居民委员会依法履行消防安全自治管理职责；
（四）依法审核、列支、筹集专项维修资金用于公用消防设施的维修、更新和改造；
（五）法律、法规规定的其他消防安全职责。
-/

/- 第四项，专项维修资金的法定用途。资金用于公用消防设施的维修、更新和改造 -/
inductive MaintenanceProject where
  | repair
  | renewal
  | renovation
  | other

def coveredFundingPurpose (sharedFacility : Bool) (project : MaintenanceProject) : Bool :=
  sharedFacility && match project with
    | .repair | .renewal | .renovation => true
    | .other => false

theorem privateFacilityOutsideFundingPurpose (project : MaintenanceProject) :
    coveredFundingPurpose false project = false := by
  cases project <;> rfl

example : coveredFundingPurpose true .renewal = true := by decide
example : coveredFundingPurpose true .other = false := by decide

/- 原文
第十一条　未成立业主委员会的居民住宅区，居民委员会应当在乡镇人民政府、街道办事处的指导下具体组织业主、物业使用人做好居民住宅区的消防安全管理工作。
-/

/- 未成立业主委员会时的组织主体及指导关系。居民委员会在乡镇人民政府或街道办事处指导下具体组织 -/
def residentsCommitteeOrganization (hasOwnersCommittee townshipGuidance
    subdistrictGuidance : Bool) : Bool :=
  !hasOwnersCommittee && (townshipGuidance || subdistrictGuidance)

theorem subdistrictGuidanceWithoutOwnersCommittee (townshipGuidance : Bool) :
    residentsCommitteeOrganization false townshipGuidance true = true := by
  cases townshipGuidance <;> rfl

example : residentsCommitteeOrganization false true false = true := by decide
example : residentsCommitteeOrganization true false true = false := by decide

/- 原文
第十七条　依法需要应急使用住宅专项维修资金对公用消防设施进行维修和更新改造的，业主委员会或者物业服务人应当在收到消防救援机构或者公安派出所出具的整改通知书后依法提出使用申请，收到申请的部门应当及时予以审核处理。
未成立业主委员会且存在重大火灾隐患的居民住宅区，由县（区）人民政府组织进行整改。
-/

/- 第一款，专项维修资金使用的申请程序。依法需要应急使用资金时，业主委员会或物业服务人在收到指定机关出具的整改通知书后依法申请 -/
def emergencyFundingApplicationTrigger (legallyNeeded eligibleApplicant
    receivedDesignatedNotice : Bool) : Bool :=
  legallyNeeded && eligibleApplicant && receivedDesignatedNotice

theorem applicationTriggerRequiresNotice (legallyNeeded eligibleApplicant : Bool)
    (trigger : emergencyFundingApplicationTrigger legallyNeeded eligibleApplicant false = true) :
    False := by
  simp [emergencyFundingApplicationTrigger] at trigger

example : emergencyFundingApplicationTrigger true true true = true := by decide
example : emergencyFundingApplicationTrigger true true false = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市居民住宅区消防安全管理条例»
