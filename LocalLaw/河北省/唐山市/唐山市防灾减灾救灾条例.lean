import Std

/- 《唐山市防灾减灾救灾条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市防灾减灾救灾条例»

/- 原文
第二十条　应急救援队伍应当配备必要的应急救援装备和物资，并定期组织培训。
应急救援人员应当具备必要的专业知识、技能、身体素质和心理素质。
各级人民政府及其有关部门、有关单位和社会应急救援队伍应当为专业应急救援人员购买人身意外伤害保险，配备必要的防护装备和器材，减少应急救援人员的人身风险。
-/

/- 第三款，专业应急救援人员的人身意外伤害保险。各级人民政府及其有关部门、有关单位和社会应急救援队伍应为专业应急救援人员购买人身意外伤害保险。 -/
inductive RescueInsuringBody where
  | government
  | governmentDepartment
  | relevantUnit
  | socialRescueTeam
  | other

def rescueInsuranceComplies
    (body : RescueInsuringBody) (professional insured : Bool) : Bool :=
  match body with
  | .other => true
  | _ => !professional || insured

theorem professionalRescuerInsuranceRequired :
    rescueInsuranceComplies .government true false = false ∧
    rescueInsuranceComplies .socialRescueTeam true false = false :=
  ⟨rfl, rfl⟩

example : rescueInsuranceComplies .relevantUnit true true = true := rfl
example : rescueInsuranceComplies .governmentDepartment true false = false := rfl

/- 原文
第三十三条　自然灾害预警信息应当包括自然灾害类别、预警级别、可能影响范围、警示事项、应当采取的措施、发布机关等。
-/

/- 列举的预警信息字段。自然灾害预警信息应包括类别、级别、可能影响范围、警示事项、应当采取的措施及发布机关。 -/
def warningIncludesListedFields
    (category level extent cautions measures issuer : Bool) : Bool :=
  category && level && extent && cautions && measures && issuer

theorem warningMissingIssuerInsufficient (category level extent cautions measures : Bool) :
    warningIncludesListedFields category level extent cautions measures false = false := by
  simp [warningIncludesListedFields]

example : warningIncludesListedFields true true true true true true = true := rfl
example : warningIncludesListedFields true true false true true true = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市防灾减灾救灾条例»


/- 《唐山市防灾减灾救灾条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市防灾减灾救灾条例».Extra3

/- 原文
第三条　防灾减灾救灾工作贯彻以人民为中心的发展思想，坚持以防为主、防抗救相结合，坚持常态减灾和非常态救灾相统一，努力实现从注重灾后救助向注重灾前预防转变，从应对单一灾种向综合减灾转变，从减少灾害损失向减轻灾害风险转变，全面提升全社会抵御自然灾害的综合防范能力。
-/

/- 防灾减灾救灾工作原则。以人民为中心，以预防为主，结合防抗救，统筹常态减灾和非常态救灾，并把灾前预防、综合减灾和风险减轻作为转变方向 -/
def disasterWorkPrinciples (peopleCentered preventionFirst integratedResponse coordinatedModes beforeDisaster multipleHazards riskReduction : Bool) : Bool :=
  peopleCentered && preventionFirst && integratedResponse && coordinatedModes && beforeDisaster && multipleHazards && riskReduction

theorem allGuidingPrinciplesMeetModel : disasterWorkPrinciples true true true true true true true = true := by decide

example : disasterWorkPrinciples true true true true true true true = true := by decide
example : disasterWorkPrinciples true true true true false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市防灾减灾救灾条例».Extra3
