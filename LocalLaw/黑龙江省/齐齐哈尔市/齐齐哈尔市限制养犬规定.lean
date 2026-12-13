import Std

/- 《齐齐哈尔市限制养犬规定》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1996-06-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定»

/- 原文
第八条　无论重点限养区和一般限养区，居住楼房的公民只准饲养小型观赏犬，禁止饲养其它犬。居住平房的公民，除可饲养小型观赏犬外，经批准允许饲养其它犬。
公民养犬，应持所在地居民委员会证明，到住地公安派出所申请，报县（市）、区限制养犬工作办公室审核批准。
外国人申请养犬，由市限制养犬工作办公室审核批准。
-/

/- 限养区内公民普通养犬的申请路径，另列外国人审批权限。公民持所在地居民委员会证明向住地公安派出所申请，由县（市）、区限养办审核批准。外国人的申请由市限养办审核批准。 -/
inductive DogApprovalOffice where
  | countyOrDistrict | municipal

def dogApplicationRouteMet (foreign residentCommitteeProof localStationApplication approved : Bool)
    (office : DogApprovalOffice) : Bool :=
  match foreign, office with
  | true, .municipal => approved
  | false, .countyOrDistrict => residentCommitteeProof && localStationApplication && approved
  | _, _ => false

theorem foreignApplicationNeedsMunicipalOffice (proofFiled localApplication approved : Bool) :
    dogApplicationRouteMet true proofFiled localApplication approved .countyOrDistrict = false := rfl

example : dogApplicationRouteMet false true true true .countyOrDistrict = true := by decide
example : dogApplicationRouteMet false false true true .countyOrDistrict = false := by decide
example : dogApplicationRouteMet true false false true .municipal = true := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定»


/- 《齐齐哈尔市限制养犬规定》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1996-06-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定».Extra10

/- 原文
第十条　经批准养犬的单位和公民，必须携犬及批准养犬手续到当地畜牧兽医站进行犬的防疫检查，注射犬用疫苗，领取畜牧兽医部门核发的犬类免疫证，并到市、县（市）、区限制养犬工作办公室登记注册，领取养犬许可证和犬牌。
养犬许可证每年注册一次。
-/

/- 经批准养犬者登记事项。经批准者向市县区限养犬办公室办理登记领取许可证犬牌，许可证每年注册一次 -/
def dogOwnershipAnnualRegistration (approvedKeeper annualRegistration registeredWithResponsibleOffice : Bool) : Bool :=
  approvedKeeper && annualRegistration && registeredWithResponsibleOffice

theorem dogOwnershipAnnualRegistrationBoundary :
    dogOwnershipAnnualRegistration true true true = true ∧ dogOwnershipAnnualRegistration true true false = false := by decide

example : dogOwnershipAnnualRegistration true true true = true := by decide
example : dogOwnershipAnnualRegistration true true false = false := by decide

/- 原文
第二十三条　限制养犬工作办公室收取的登记注册费一律上交市、县财政部门，作为限制养犬管理工作的费用。
-/

/- 登记注册费用的上交及用途。限养犬办公室收取的登记注册费须上交市县财政且用于限养犬管理 -/
def dogRegistrationFeeAllocation (registrationFee transferredToMunicipalOrCountyFinance restrictedManagementUse : Bool) : Bool :=
  registrationFee && transferredToMunicipalOrCountyFinance && restrictedManagementUse

theorem dogRegistrationFeeAllocationBoundary :
    dogRegistrationFeeAllocation true true true = true ∧ dogRegistrationFeeAllocation true true false = false := by decide

example : dogRegistrationFeeAllocation true true true = true := by decide
example : dogRegistrationFeeAllocation true true false = false := by decide

/- 原文
第二十五条　本规定限养的犬类不包括军犬、警犬。
-/

/- 军警犬的限养范围排除。军犬警犬不纳入本规定限养的犬类 -/
def workingDogExceptions (dog militaryWorkingDog policeWorkingDog : Bool) : Bool :=
  dog && (militaryWorkingDog || policeWorkingDog)

theorem workingDogExceptionsBoundary :
    workingDogExceptions true true true = true ∧ workingDogExceptions false true true = false := by decide

example : workingDogExceptions true true true = true := by decide
example : workingDogExceptions false true true = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定».Extra10
