import Std

/- 《温州市养犬管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
-/

namespace LocalLaw.«浙江省».«温州市».«温州市养犬管理条例»

/- 原文
第二十二条　限养区内，因犬只生育超过限养数量或者其他原因不符合登记条件，不能办理养犬登记的，养犬人应当将犬只自行妥善处置或者送交犬只收容留检场所。
-/

/- 限养区内不能办理的养犬登记。因生育超量或因其他原因不符合登记条件，且不能登记时，须自行妥善处置或送收容留检场所。 -/
def article22DisposalOK (restricted excessFromBirth otherwiseIneligible
    cannotRegister disposedProperly delivered : Bool) : Bool :=
  !(restricted && (excessFromBirth || otherwiseIneligible) && cannotRegister) ||
    disposedProperly || delivered

theorem article22_disposal_alternatives (disposedProperly delivered : Bool) :
    article22DisposalOK true true false true disposedProperly delivered =
      (disposedProperly || delivered) := rfl

example : article22DisposalOK true false true true false true = true := rfl
example : article22DisposalOK true true false true false false = false := rfl

/- 原文
第三十六条　养犬人违反本条例规定，一年内被行政处罚三次以上或者被没收犬只的，自最后一次行政处罚作出之日起三年内不予办理养犬登记。
-/

/- 违法养犬人的登记限制。违反条例且一年内被行政处罚至少三次或被没收犬只的，以最后一次行政处罚作出日为起点，在三年内不办理登记。 -/
def article36RegistrationBar (violated confiscated withinThreeYears : Bool)
    (penaltiesWithinOneYear : Nat) : Bool :=
  violated && (decide (3 ≤ penaltiesWithinOneYear) || confiscated) && withinThreeYears

theorem article36_threshold_or_confiscation (confiscated : Bool) (penalties : Nat) :
    article36RegistrationBar true confiscated true 3 = true ∧
      article36RegistrationBar true true true penalties = true := by
  constructor
  · rfl
  · simp [article36RegistrationBar]

example : article36RegistrationBar true true true 1 = true := rfl
example : article36RegistrationBar true false true 2 = false := rfl
example : article36RegistrationBar true true false 4 = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市养犬管理条例»


/- 《温州市养犬管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
-/

namespace LocalLaw.«浙江省».«温州市».«温州市养犬管理条例».Extra8

/- 原文
第八条　农业农村部门履行以下职责：
（一）犬只免疫、检疫和防疫监管，犬只疫情的监测与控制；
（二）犬只电子身份标识植入与监管；
（三）犬只诊疗活动监管；
（四）法律、法规规定的其他职责。
-/

/- 农业农村部门的监管事项。农业农村部门承担犬只诊疗活动监管和法律、法规规定的其他职责。 -/
inductive DogAdministrativeMatter where
  | clinicalOversight | otherMatter

def agricultureDepartmentDuty (matter : DogAdministrativeMatter)
    (assignedByLawOrRegulation : Bool) : Bool :=
  match matter with
  | .clinicalOversight => true
  | .otherMatter => assignedByLawOrRegulation

theorem dogClinicalOversightAssigned :
    agricultureDepartmentDuty .clinicalOversight false = true := rfl

example : agricultureDepartmentDuty .otherMatter true = true := rfl
example : agricultureDepartmentDuty .otherMatter false = false := rfl

/- 原文
第二十四条　从事犬只养殖、销售、运输、诊疗等活动的单位和个人发现犬只患有或者疑似患有狂犬病等疫病或者因疫病死亡的，应当立即报告农业农村部门，并采取隔离控制措施防止动物疫情扩散。
发生犬只狂犬病等疫病的，市、县（市、区）人民政府农业农村部门应当划定疫点、疫区、受威胁区，市、县（市、区）人民政府根据需要组织有关部门和单位采取隔离、扑杀、销毁、消毒、无害化处理等措施，养犬人应当配合。
-/

/- 经营主体报告义务及养犬人配合义务。相关活动的单位、个人发现条文规定情形时须立即报告农业农村部门。养犬人须配合政府依法组织的处置。 -/
inductive DogActivity where
  | breeding | sales | transport | clinicalCare | otherCovered | outsideScope

inductive DogReportRecipient where
  | agricultureDepartment

def immediateDogReport (activity : DogActivity) (discoveredStatutoryCase : Bool) :
    Option DogReportRecipient :=
  match activity with
  | .outsideScope => none
  | .breeding | .sales | .transport | .clinicalCare | .otherCovered =>
    if discoveredStatutoryCase then some .agricultureDepartment else none

def dogKeeperMustCooperate (keeper governmentOrganizedResponse : Bool) : Bool :=
  keeper && governmentOrganizedResponse

theorem carrierMustReportImmediately :
    immediateDogReport .transport true = some .agricultureDepartment := rfl

example : immediateDogReport .transport false = none := rfl
example : immediateDogReport .outsideScope true = none := rfl
example : dogKeeperMustCooperate true true = true := rfl
example : dogKeeperMustCooperate false true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市养犬管理条例».Extra8
