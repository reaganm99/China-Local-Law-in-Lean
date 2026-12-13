import Std

/- 《东莞市城市管理综合执法条例》
东莞市人民代表大会常务委员会 · 索引公布日 2019-08-13，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市城市管理综合执法条例»

/- 原文
第一条　为规范城市管理综合执法行为，提高城市管理综合执法效率和服务水平，促进依法行政，保障自然人、法人和非法人组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 执法规范与权益保障。条例旨在规范城市管理综合执法行为并保障自然人、法人和非法人组织合法权益。 -/
inductive EnforcementPurpose where
  | standardizeEnforcement | protectLegitimateRights | setCivilRent

def comprehensiveEnforcementPurposeDuty : EnforcementPurpose → Bool
  | .standardizeEnforcement => true
  | .protectLegitimateRights => true
  | _ => false
theorem comprehensiveEnforcementPurpose : comprehensiveEnforcementPurposeDuty .standardizeEnforcement = true := by decide
example : comprehensiveEnforcementPurposeDuty .setCivilRent = false := by decide
example : comprehensiveEnforcementPurposeDuty .protectLegitimateRights = true := by decide

/- 原文
第九条　城市管理综合执法的范围包括：
（一）市容环境卫生管理方面法律、法规、规章规定的行政处罚权；
（二）城市绿化管理方面法律、法规、规章规定的行政处罚权；
（三）市政管理方面法律、法规、规章规定的行政处罚权，涉及城市桥梁和城市道路机动车道的除外；
（四）城乡规划管理方面法律、法规、规章规定的对各类违法建设行为的行政处罚权；
（五）市场监督管理方面法律、法规、规章规定的对无照商贩乱摆卖、乱张贴、悬挂广告和占道经营行为的行政处罚权；
（六）生态环境方面法律、法规、规章规定的对社会生活噪声污染和建筑施工噪声污染、对在公共场所焚烧杂物行为的行政处罚权。
行使前款规定的行政处罚权的城市管理综合执法部门，可以依法实施法律、法规规定的与行政处罚权有关的行政强制措施。
市人民政府根据省人民政府的决定，适时对城市管理综合执法的范围进行调整，并向社会公布。
-/

/- 第一款第三项市政管理范围。市政管理行政处罚范围排除涉及城市桥梁和城市道路机动车道的事项。 -/
inductive MunicipalMatter where
  | ordinaryMunicipalManagement | cityBridge | motorVehicleLane

def municipalPenaltyScopeDuty : MunicipalMatter → Bool
  | .ordinaryMunicipalManagement => true
  | _ => false
theorem municipalPenaltyScope : municipalPenaltyScopeDuty .ordinaryMunicipalManagement = true := by decide
example : municipalPenaltyScopeDuty .cityBridge = false := by decide
example : municipalPenaltyScopeDuty .ordinaryMunicipalManagement = true := by decide

/- 原文
第三十二条　对阻碍执法车辆通行或者破坏执法车辆，破坏查封现场或者扣押物品，对城市管理综合执法人员进行威胁、侮辱、殴打或者打击报复等阻碍城市管理综合执法人员依法执行职务的行为，公安机关应当及时制止,并依法处理。
-/

/- 公安机关职责。行为阻碍城市管理综合执法人员依法执行职务时，公安机关及时制止并依法处理。 -/
def policeInterventionDutyRule (lawfulPerformance obstructed : Bool) : Bool := lawfulPerformance && obstructed
theorem policeInterventionDuty : policeInterventionDutyRule true true = true := by decide
example : policeInterventionDutyRule false true = false := by decide
example : policeInterventionDutyRule true true = true := by decide

end LocalLaw.«广东省».«东莞市».«东莞市城市管理综合执法条例»
