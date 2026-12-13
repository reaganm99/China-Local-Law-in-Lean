import Std

/- 《长春市精神卫生条例》
长春市人民代表大会常务委员会 · 索引公布日 2015-04-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
-/

namespace LocalLaw.«吉林省».«长春市».«长春市精神卫生条例»

/- 原文
第五条　精神障碍患者的人格尊严、人身和财产安全不受侵犯。
精神障碍患者的教育、劳动、医疗以及从国家和社会获得物质帮助等方面的合法权益受法律保护。
-/

/- 精神障碍患者的人格尊严、安全和合法权益。区分第一款禁止侵害的事项与第二款明列的合法权益领域 -/
inductive PatientInterest where
  | dignity | personalSafety | propertySafety
  | education | employment | medicalCare | materialAssistance
  | other
  deriving BEq

def nonInfringementInterests : List PatientInterest :=
  [.dignity, .personalSafety, .propertySafety]

def listedRightsAreas : List PatientInterest :=
  [.education, .employment, .medicalCare, .materialAssistance]

theorem materialAssistanceRightsListed :
    listedRightsAreas.contains .materialAssistance = true := by decide

example : nonInfringementInterests.contains .dignity = true := by decide
example : listedRightsAreas.contains .other = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市精神卫生条例»
