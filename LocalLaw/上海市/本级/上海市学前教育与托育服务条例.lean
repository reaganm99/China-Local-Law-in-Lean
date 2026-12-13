import Std

/- 《上海市学前教育与托育服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
-/

namespace LocalLaw.«上海市».«本级».«上海市学前教育与托育服务条例»

/- 原文
第三条　本市学前教育与托育服务坚持以人民为中心的发展思想，按照"人民城市"建设要求，坚持政府主导、社会参与、普惠多元、安全优质、方便可及的原则，遵循儿童身心发展规律，促进儿童健康成长，实现幼有善育。
-/

/- 学前教育与托育服务的治理原则。以合取表示并列列出的政府主导、社会参与、普惠多元、安全优质和方便可及，以布尔值抽象原则是否具备。 -/
def reflectsPreschoolServicePrinciples (governmentLed socialParticipation
    inclusiveAndDiverse safeAndHighQuality accessible : Bool) : Bool :=
  governmentLed && socialParticipation && inclusiveAndDiverse &&
    safeAndHighQuality && accessible

theorem accessibilityRequiredForServicePrinciples (government society inclusion quality : Bool) :
    reflectsPreschoolServicePrinciples government society inclusion quality false = false := by
  simp [reflectsPreschoolServicePrinciples]

example : reflectsPreschoolServicePrinciples true true true true true = true := by decide
example : reflectsPreschoolServicePrinciples false true true true true = false := by decide

/- 原文
第六十六条　对违反本条例规定的行为，除依法追究相应法律责任外，有关部门还应当按照规定，将有关单位及个人失信信息向本市公共信用信息平台归集，并依法采取惩戒措施。
-/

/- 违规后的公共信用信息归集及惩戒。有关单位及个人失信信息的归集以违反本条例和符合归集规定为条件。惩戒措施也以违反本条例和符合依法惩戒条件为前提。 -/
def preschoolCreditMeasures
    (ordinanceViolation coveredCreditInformation lawfulDiscipline : Bool) : Bool × Bool :=
  (ordinanceViolation && coveredCreditInformation,
   ordinanceViolation && lawfulDiscipline)

theorem creditMeasuresRequireViolation (information discipline : Bool) :
    preschoolCreditMeasures false information discipline = (false, false) := by
  simp [preschoolCreditMeasures]

example : preschoolCreditMeasures true true true = (true, true) := by decide
example : preschoolCreditMeasures true false false = (false, false) := by decide

end LocalLaw.«上海市».«本级».«上海市学前教育与托育服务条例»
