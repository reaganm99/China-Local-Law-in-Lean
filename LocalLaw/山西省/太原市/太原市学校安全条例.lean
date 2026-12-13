import Std

/- 《太原市学校安全条例》
太原市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
-/

namespace LocalLaw.«山西省».«太原市».«太原市学校安全条例»

/- 原文
第二十九条　学校使用校车接送学生的，应当按照国家和省有关规定，建立健全[校车安全管理制度](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=47029209&ss_c=ssc.citiao.link)，加强安全教育和管理，保障学生乘车安全。
学校租用社会车辆的，应当选择具有相应资质的服务单位，签订租赁协议或者运输合同，明确安全责任。
-/

/- 第二款。租用社会车辆时需要相应资质、租赁协议或运输合同及明确安全责任 -/
def hiredTransportRequirements (qualified rentalAgreement transportContract dutiesClear : Bool) : Bool :=
  qualified && ((rentalAgreement || transportContract) && dutiesClear)

theorem transportContractSufficesWithQualificationAndResponsibilities (rentalAgreement : Bool) :
    hiredTransportRequirements true rentalAgreement true true = true := by
  cases rentalAgreement <;> rfl

example : hiredTransportRequirements true true false true = true := by decide
example : hiredTransportRequirements true false true true = true := by decide
example : hiredTransportRequirements true true true false = false := by decide
example : hiredTransportRequirements false false true true = false := by decide

/- 原文
第三十八条　学校应当建立健全学生安全信息通报制度，加强学生考勤管理，发现学生未正常出勤时，应当及时告知监护人，必要时向公安机关报告。
-/

/- 发现学生未正常出勤后的通报。发现未正常出勤后应及时告知监护人，必要时还需向公安机关报告 -/
def absenceNotificationMet (irregularAttendance reportNeeded timelyGuardianNotice reported : Bool) : Bool :=
  !irregularAttendance || (timelyGuardianNotice && (!reportNeeded || reported))

theorem guardianNoticeAloneInsufficientWhenReportNeeded :
    absenceNotificationMet true true true false = false := rfl

example : absenceNotificationMet true true true true = true := by decide
example : absenceNotificationMet true false true false = true := by decide
example : absenceNotificationMet true false false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市学校安全条例»
