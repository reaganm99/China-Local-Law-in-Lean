import Std

/- 《蚌埠市医疗废物管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市医疗废物管理条例»

/- 原文
第一条　为了规范和加强医疗废物的安全管理，防止疾病传播和环境污染，保障公众健康，维护生态安全，根据《中华人民共和国生态环境法典》、国务院《医疗废物管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法依据。列举原文具名的生态环境法典和医疗废物管理条例。 -/
inductive WasteLegalBasisCase where
  | ecologyCode | nationalMedicalWasteRegulation | trafficLaw

def WasteLegalBasisMatches : WasteLegalBasisCase → Bool
  | .ecologyCode => true
  | .nationalMedicalWasteRegulation => true
  | .trafficLaw => false

theorem WasteLegalBasisListedCase : WasteLegalBasisMatches .ecologyCode = true := by decide

example : WasteLegalBasisMatches .nationalMedicalWasteRegulation = true := by decide
example : WasteLegalBasisMatches .trafficLaw = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内医疗废物的收集、贮存、运输、处置以及监督管理等活动。
医疗卫生机构收治的传染病病人或者疑似传染病病人所产生的生活垃圾，以及传染病医学观察和检测场所产生的生活垃圾，按照医疗废物进行管理和处置。
医疗卫生机构废弃的麻醉、精神、放射性、毒性等药品及其相关的废物的管理，依照有关法律、行政法规和国家有关规定、标准执行。
-/

/- 本市活动范围。列举收集、贮存、运输、处置和监督管理等活动。 -/
inductive WasteActivityScopeCase where
  | collection | storage | transport | disposal | oversight | medicalBilling

def WasteActivityScopeMatches : WasteActivityScopeCase → Bool
  | .collection => true
  | .storage => true
  | .transport => true
  | .disposal => true
  | .oversight => true
  | .medicalBilling => false

theorem WasteActivityScopeListedCase : WasteActivityScopeMatches .collection = true := by decide

example : WasteActivityScopeMatches .oversight = true := by decide
example : WasteActivityScopeMatches .medicalBilling = false := by decide

/- 原文
第三条　本条例所称医疗废物，是指医疗卫生机构在医疗、预防、保健以及其他相关活动中产生的具有直接或者间接感染性、毒性以及其他危害性的废物。
医疗废物按照国家危险废物名录管理。
-/

/- 名录管理。医疗废物按照国家危险废物名录管理。 -/
inductive WasteCatalogueCase where
  | nationalHazardousWasteCatalogue | localDirectory

def WasteCatalogueMatches : WasteCatalogueCase → Bool
  | .nationalHazardousWasteCatalogue => true
  | .localDirectory => false

theorem WasteCatalogueListedCase : WasteCatalogueMatches .nationalHazardousWasteCatalogue = true := by decide

example : WasteCatalogueMatches .nationalHazardousWasteCatalogue = true := by decide
example : WasteCatalogueMatches .localDirectory = false := by decide

/- 原文
第七条　医疗卫生机构污水处理过程中产生的栅渣、沉淀污泥纳入医疗废物，按照有关规定进行处置。
-/

/- 行政分类。医疗卫生机构污水处理产生的栅渣、沉淀污泥纳入医疗废物。 -/
inductive WasteAdministrativeClassificationCase where
  | screenings | settledSludge | officePaper

def WasteAdministrativeClassificationMatches : WasteAdministrativeClassificationCase → Bool
  | .screenings => true
  | .settledSludge => true
  | .officePaper => false

theorem WasteAdministrativeClassificationListedCase : WasteAdministrativeClassificationMatches .screenings = true := by decide

example : WasteAdministrativeClassificationMatches .settledSludge = true := by decide
example : WasteAdministrativeClassificationMatches .officePaper = false := by decide

/- 原文
第十六条　医疗卫生机构和医疗废物集中处置单位应当分别建立登记台账，台账内容应当包含医疗废物来源、种类、重量或者数量、包装贮存时间、去向、处置方式、移交时间、移交人签名等项目。医疗废物台账资料至少保存三年。
-/

/- 台账保存期限。医疗废物台账资料至少保存三年。 -/
def meetsWasteRetention (years : Nat) : Bool :=
  decide (3 ≤ years)

theorem meetsWasteRetentionAtBoundary : meetsWasteRetention 3 = true := by decide

example : meetsWasteRetention 4 = true := by decide
example : meetsWasteRetention 2 = false := by decide

/- 原文
第十八条　市、县、区人民政府卫生健康、生态环境部门应当按照各自职责对医疗卫生机构、医疗废物集中处置单位开展下列监督检查：
（一）医疗废物管理制度建立和落实情况；
（二）医疗废物分类收集、贮存、运输、处置情况；
（三）医疗废物管理资料台账建立和保存情况；
（四）相关人员安全防护措施落实情况；
（五）医疗废物流失、泄漏、扩散和意外事故上报及调查处理情况；
（六）法律、法规规定的其他监督检查事项。
-/

/- 台账监督检查。台账建立和保存均为监督检查事项。 -/
inductive InspectionRecordsCase where
  | createManagementLedger | retainManagementLedger | checkPayroll

def InspectionRecordsMatches : InspectionRecordsCase → Bool
  | .createManagementLedger => true
  | .retainManagementLedger => true
  | .checkPayroll => false

theorem InspectionRecordsListedCase : InspectionRecordsMatches .createManagementLedger = true := by decide

example : InspectionRecordsMatches .retainManagementLedger = true := by decide
example : InspectionRecordsMatches .checkPayroll = false := by decide

/- 原文
第二十一条　医疗废物监督管理部门和单位、医疗卫生机构、医疗废物集中处置单位应当充分借助信息化手段，提高监管效能，推进医疗废物收集、贮存、运输、处置全过程视频监控，电子标签化处理，实现处理信息全程可追溯。
-/

/- 信息化责任主体。监管部门和单位、医疗卫生机构、集中处置单位均是列明主体。 -/
inductive WasteInformationRolesCase where
  | oversightAuthority | oversightUnit | healthcareInstitution | centralDisposalUnit | ordinaryResident

def WasteInformationRolesMatches : WasteInformationRolesCase → Bool
  | .oversightAuthority => true
  | .oversightUnit => true
  | .healthcareInstitution => true
  | .centralDisposalUnit => true
  | .ordinaryResident => false

theorem WasteInformationRolesListedCase : WasteInformationRolesMatches .oversightAuthority = true := by decide

example : WasteInformationRolesMatches .centralDisposalUnit = true := by decide
example : WasteInformationRolesMatches .ordinaryResident = false := by decide

/- 原文
第二十二条　在重大传染病疫情等突发事件发生时，市、县、区人民政府应当统筹协调医疗废物收集、贮存、运输、处置等工作，保障所需的车辆、场地、处置设施和防护物资。卫生健康、生态环境、住房和城乡建设、交通运输、城市管理等部门应当协同配合，依法履行应急处置职责。
市人民政府应当建立重大疫情医疗废物应急处置保障体系，将危险废物焚烧设施、生活垃圾焚烧设施等纳入应急处置资源，确保医疗废物安全处置。
-/

/- 应急统筹主体。突发事件发生时，市、县、区人民政府承担统筹协调职责。 -/
inductive EmergencyCoordinationCase where
  | city | county | district | village

def EmergencyCoordinationMatches : EmergencyCoordinationCase → Bool
  | .city => true
  | .county => true
  | .district => true
  | .village => false

theorem EmergencyCoordinationListedCase : EmergencyCoordinationMatches .city = true := by decide

example : EmergencyCoordinationMatches .district = true := by decide
example : EmergencyCoordinationMatches .village = false := by decide

/- 原文
第二十七条　本条例自2022年10月1日起施行。
-/

/- 施行日。日期使用有效的八位年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteEffective (yyyymmdd : Nat) : Bool :=
  decide (20221001 ≤ yyyymmdd)

theorem wasteEffectiveAtBoundary : wasteEffective 20221001 = true := by decide

example : wasteEffective 20221002 = true := by decide
example : wasteEffective 20220930 = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市医疗废物管理条例»
