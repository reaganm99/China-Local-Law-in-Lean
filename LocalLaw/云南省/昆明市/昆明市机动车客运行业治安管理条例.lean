import Std

/- 《昆明市机动车客运行业治安管理条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d327ed125d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市机动车客运行业治安管理条例»

/- 原文
第一条　为了加强机动车客运行业治安管理，保障公民的人身、财产安全，维护经营者的合法权益，根据《中华人民共和国治安管理处罚法》和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列明行业管理、公民人身及财产安全、经营者合法权益等目的 -/
def passengerTransportAims (industryAdministration : Bool) (personalSafety : Bool) (propertySafety : Bool) (operatorRights : Bool) : Bool := industryAdministration && personalSafety && propertySafety && operatorRights

theorem passengerTransportAimsAll : passengerTransportAims true true true true = true := by decide

example : passengerTransportAims false true true true = false := by decide
example : passengerTransportAims true true true true = true := by decide

/- 原文
第三条　对机动车客运行业的治安管理坚持管理与服务相结合的原则，实行治安备案制度。
-/

/- 管理原则和制度。管理与服务相结合，实行备案制度 -/
def administrationAndService (administration : Bool) (service : Bool) (filing : Bool) : Bool := administration && service && filing

theorem administrationAndServiceAll : administrationAndService true true true = true := by decide

example : administrationAndService false true true = false := by decide
example : administrationAndService true true true = true := by decide

/- 原文
第七条　对备案材料齐全的予以备案，对客运车辆发放由昆明市公安局统一印制的治安备案标识，治安备案不得收取费用。
-/

/- 备案材料与费用。材料齐全予以备案，车辆获统一印制标识，备案免费 -/
def transportFiling (materialsComplete passengerVehicle : Bool) : Bool × Bool × Nat :=
  (materialsComplete, materialsComplete && passengerVehicle, 0)

theorem completeVehicleFiling : transportFiling true true = (true, true, 0) := rfl

example : transportFiling false true = (false, false, 0) := by decide
example : transportFiling true false = (true, false, 0) := by decide

/- 原文
第八条　机动车客运行业从业人员从业时，应当向当地公安部门备案并提供下列材料：
（一）本人居民身份证或者户口簿、居住证等有效证件;
（二）驾驶证和从业资格证；
（三）所属单位相关证明。
-/

/- 从业人员备案材料。有效身份证件、驾驶证、从业资格证和所属单位证明均须提供 -/
def workerFilingMaterials (validIdentityDocument : Bool) (driverLicense : Bool) (professionalQualification : Bool) (affiliationProof : Bool) : Bool := validIdentityDocument && driverLicense && professionalQualification && affiliationProof

theorem workerFilingMaterialsAll : workerFilingMaterials true true true true = true := by decide

example : workerFilingMaterials false true true true = false := by decide
example : workerFilingMaterials true true true true = true := by decide

/- 原文
第十四条　机动车客运行业的从业人员应当遵守下列规定:
（一）宣传安全乘车常识,维护乘车秩序，安全行车，文明客运；
（二）发现乘客携带易燃、易爆、管制器具等危险、违禁物品上车的，予以制止，制止不听的，及时报告公安部门；
（三）跨备案区域客运的，及时向所属单位治安保卫部门报告；
（四）客运中发生治安、刑事案件，及时报警，并协助公安部门维护案发现场秩序；
（五）对乘客和租用者遗失在车上的财物，除可以及时归还失主的，送交行业主管部门或者公安部门；
（六）参加公安部门组织的治安防范教育培训；
（七）不得在客运机动车辆上擅自安装无线对讲装置。
-/

/- 车上遗失财物的处理。能够及时归还失主的及时归还，其余送交行业主管部门或公安部门 -/
inductive LostPropertyRecipient where
  | owner | industryAuthority | police
  deriving DecidableEq

def lostPropertyRecipients (canReturnPromptly : Bool) : List LostPropertyRecipient :=
  if canReturnPromptly then [.owner] else [.industryAuthority, .police]

theorem lostPropertyCustodyAlternatives :
    lostPropertyRecipients false = [.industryAuthority, .police] := rfl

example : LostPropertyRecipient.owner ∈ lostPropertyRecipients true := by decide
example : LostPropertyRecipient.owner ∉ lostPropertyRecipients false := by decide

/- 原文
第十六条　违反本条例第六条、第八条、第九条、规定的,由公安部门责令限期备案；逾期不备案的，对单位处以3000元罚款；对个人处以200元罚款。
-/

/- 未备案处罚。违反第六、八、九条责令限期备案，逾期仍未备案按单位或个人分别罚款 -/
def lateFilingFine (violation missedDeadline organization : Bool) : Option Nat :=
  if violation && missedDeadline then some (if organization then 3000 else 200) else none

theorem lateOrganizationFine : lateFilingFine true true true = some 3000 := rfl

example : lateFilingFine true true false = some 200 := by decide
example : lateFilingFine true false true = none := by decide

/- 原文
第十八条　违反本条例第十三条第（一）、（三）项规定的，由公安部门处以警告并责令限期改正；逾期不改正的，处以100元罚款。
违反本条例第十三条第（二）、（四）项规定的，由公安部门责令限期改正；逾期不改正的，处以50元罚款。
-/

/- 逾期未改的处罚及警告。第一、三项违规伴随警告，逾期未改罚一百元，第二、四项违规逾期未改罚五十元 -/
inductive VehicleViolation where
  | itemOne | itemTwo | itemThree | itemFour

def correctionResult (violation : VehicleViolation) (late : Bool) : Bool × Option Nat :=
  match violation with
  | .itemOne | .itemThree => (true, if late then some 100 else none)
  | .itemTwo | .itemFour => (false, if late then some 50 else none)

theorem firstItemLateCorrection : correctionResult .itemOne true = (true, some 100) := rfl

example : correctionResult .itemFour true = (false, some 50) := by decide
example : correctionResult .itemThree false = (true, none) := by decide

/- 原文
第十九条　违反本条例第十五条第（三）项规定的，由公安部门处以200元罚款。
-/

/- 损坏设施设备或备案标识的罚款。违反第十五条第三项由公安部门罚二百元 -/
def damageFine (damagedProtectiveEquipment damagedFilingMark : Bool) : Option Nat :=
  if damagedProtectiveEquipment || damagedFilingMark then some 200 else none

theorem filingMarkDamageFine : damageFine false true = some 200 := rfl

example : damageFine true false = some 200 := by decide
example : damageFine false false = none := by decide

/- 原文
第二十二条　本条例自2011年1月1日起施行。
-/

/- 施行起点。以年月日编码核对二〇一一年一月一日及前一日 -/
def atOrAfterFilingStart (yyyymmdd : Nat) : Bool := decide (20110101 ≤ yyyymmdd)

theorem filingStartDateInclusive : atOrAfterFilingStart 20110101 = true := by decide

example : atOrAfterFilingStart 20101231 = false := by decide
example : atOrAfterFilingStart 20110102 = true := by decide

end LocalLaw.«云南省».«昆明市».«昆明市机动车客运行业治安管理条例»
