import Std

/- 《上海市精神卫生条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285355ba12f4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
-/

namespace LocalLaw.«上海市».«本级».«上海市精神卫生条例»

/- 原文
第十四条　精神障碍患者社区康复机构为精神障碍患者提供生活自理能力和社会适应能力等方面的康复训练。
精神障碍患者社区养护机构为生活自理困难的精神障碍患者提供护理和照料服务。
-/

/- 第二款服务对象。社区养护机构向生活自理困难的精神障碍患者提供护理照料。 -/
def communityCareDuty14 (communityCareInstitution patient difficultySelfCare : Bool) : Bool := communityCareInstitution && patient && difficultySelfCare
theorem communityCareDuty14Positive : communityCareDuty14 true true true = true := rfl
example : communityCareDuty14 true true true = true := rfl
example : communityCareDuty14 true true false = false := rfl

/- 原文
第三十六条　实施暴力行为，危害公共安全或者严重危害公民人身安全，经法定程序鉴定依法不负刑事责任的精神障碍患者，有继续危害社会可能需要强制医疗的，依照法律规定的程序执行。
-/

/- 法律程序条件。符合行为、法定程序鉴定免责及继续危害等条件时，强制医疗依法律程序处理。 -/
def compulsoryMedicalProcess36 (violentAct publicSafetyHarm seriousPersonalHarm adjudicatedNoCriminalLiability possibleContinuingDanger : Bool) : Bool := violentAct && (publicSafetyHarm || seriousPersonalHarm) && adjudicatedNoCriminalLiability && possibleContinuingDanger
theorem compulsoryMedicalProcess36Positive : compulsoryMedicalProcess36 true false true true true = true := rfl
example : compulsoryMedicalProcess36 true false true true true = true := rfl
example : compulsoryMedicalProcess36 true false true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市精神卫生条例»
