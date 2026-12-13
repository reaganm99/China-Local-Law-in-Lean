import Std

/- 《南平市朱子文化遗存保护条例》
南平市人民代表大会常务委员会 · 索引公布日 2017-07-25，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
-/

namespace LocalLaw.«福建省».«南平市».«南平市朱子文化遗存保护条例»

/- 原文
第十二条　符合本条例第三条规定，属于下列内容的，市级文化文物主管部门根据市级人民政府制定的标准和程序，经市级人民政府批准后，将其认定为朱子文化遗存：
（一）古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画等；
（二）重要实物、艺术品、文献典籍、手稿和图书资料等。
-/

/- 朱子文化遗存认定程序。市级文化文物主管部门对于满足第三条、属于本条所列内容且依市政府标准和程序处理的对象，经市政府批准后认定。 -/
def mayRecognize (meetsArticleThree listed standardsFollowed approved : Bool) : Bool :=
  meetsArticleThree && listed && standardsFollowed && approved

theorem approvalRequiredForRecognition :
    mayRecognize true true true false = false := by decide

example : mayRecognize true true true true = true := by decide
example : mayRecognize true false true true = false := by decide

/- 原文
第二十条　国有朱子文化遗存的使用权人是其保护责任人，非国有朱子文化遗存的所有权人和使用权人是其保护责任人。朱子文化遗存由保护责任人负责日常管理、修缮、保养和安全防范。
朱子文化遗存有损毁危险，保护责任人不具备维护和修缮能力的，所在地的县级人民政府应当采取措施进行保护。
-/

/- 县级政府采取保护措施的条件。存在损毁危险且保护责任人不具备维护和修缮能力时，所在地县政府应采取保护措施。 -/
def countyProtectionDuty (damageRisk responsiblePartyCanMaintainAndRepair : Bool) : Bool :=
  damageRisk && !responsiblePartyCanMaintainAndRepair

theorem dangerAloneDoesNotTriggerDuty :
    countyProtectionDuty true true = false := by decide

example : countyProtectionDuty true false = true := by decide
example : countyProtectionDuty false false = false := by decide

end LocalLaw.«福建省».«南平市».«南平市朱子文化遗存保护条例»
