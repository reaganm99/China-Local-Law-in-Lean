import Std

/- 《江苏省消防条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-01-12，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
-/

namespace LocalLaw.«江苏省».«本级».«江苏省消防条例»

/- 原文
第二十二条　符合条件的政府专职消防救援队登记为事业单位法人。政府专职消防救援队应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉。
政府专职消防员实行员额管理和岗位等级任期制度，其工资待遇应当与专业技术能力和职业风险等相适应，享有各项社会保险、住房公积金等社会保障待遇。消防救援机构根据岗位需要，为政府专职消防员办理人身意外伤害保险。
-/

/- 第二款末句。消防救援机构以政府专职消防员的岗位需要为条件办理人身意外伤害保险 -/
def occupationalInsuranceRequired (governmentFullTime postNeedsInsurance : Bool) : Bool :=
  governmentFullTime && postNeedsInsurance

theorem insuranceForNeededPost (postNeedsInsurance : Bool) :
    occupationalInsuranceRequired true postNeedsInsurance = postNeedsInsurance := rfl

example : occupationalInsuranceRequired true true = true := by decide
example : occupationalInsuranceRequired true false = false := by decide
example : occupationalInsuranceRequired false true = false := by decide

/- 原文
第二十七条　本省按照国家和省有关规定建立健全尊崇消防救援职业的荣誉体系。
国家综合性消防救援队伍人员和政府专职消防员（以下统称消防救援人员）根据国家和省有关规定，享有职业荣誉、生活待遇、社会优待等职业保障。
消防救援人员因战因公牺牲、致残或者病故的，对其家属在住房、医疗、教育、就业等方面提供照顾和帮助。
-/

/- 第三款。消防救援人员因战因公牺牲、致残或者病故的，其家属获得照顾和帮助 -/
def familySupportRequired (coveredPersonnel deathInService disability deathFromIllness : Bool) : Bool :=
  coveredPersonnel && (deathInService || disability || deathFromIllness)

theorem familySupportForListedCircumstances
    (deathInService disability deathFromIllness : Bool) :
    familySupportRequired true deathInService disability deathFromIllness =
      (deathInService || disability || deathFromIllness) := rfl

example : familySupportRequired true false false true = true := by decide
example : familySupportRequired true false false false = false := by decide
example : familySupportRequired false true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省消防条例»
