import Std

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市机动车和非道路移动机械排放污染防治条例»

/- 原文
第三条　机动车和非道路移动机械排放污染防治坚持源头防范、标本兼治、公众参与、区域协同、综合治理的原则。
-/

/- 移动源排放污染防治原则。检查源头防范、标本兼治、公众参与、区域协同及综合治理。 -/
def meetsPrinciples (prevention symptomsAndCauses participation regional comprehensive : Bool) : Bool :=
  prevention && symptomsAndCauses && participation && regional && comprehensive
theorem publicParticipationRequired : meetsPrinciples true true false true true = false := rfl
example : meetsPrinciples true true true true true = true := rfl
example : meetsPrinciples true true true false true = false := rfl

/- 原文
第十一条　市、区县（市）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以依法采取限制部分机动车通行道路、通行时段等措施，并向社会公布。
市、区县（市）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
-/

/- 重污染天气机动车限行程序。检查有权政府采取限行措施时的应急需要、依法采取及公布条件。 -/
def meetsRestrictionConditions (competentGovernment emergencyNeed lawful published : Bool) : Bool :=
  competentGovernment && emergencyNeed && lawful && published
theorem trafficRestrictionRequiresPublication : meetsRestrictionConditions true true true false = false := rfl
example : meetsRestrictionConditions true true true true = true := rfl
example : meetsRestrictionConditions true false true true = false := rfl

/- 原文
第三十四条　依法实行综合行政执法的行政区域，由相应机关行使行政处罚权。
-/

/- 综合行政执法区域的处罚权。在依法实行综合行政执法的区域，由相应机关行使处罚权。 -/
def exercisesPowerUnderArticle (lawfulIntegratedEnforcement correspondingAuthority : Bool) : Bool :=
  lawfulIntegratedEnforcement && correspondingAuthority
theorem correspondingAuthorityRequired : exercisesPowerUnderArticle true false = false := rfl
example : exercisesPowerUnderArticle true true = true := rfl
example : exercisesPowerUnderArticle false true = false := rfl

end LocalLaw.«湖南省».«长沙市».«长沙市机动车和非道路移动机械排放污染防治条例»
