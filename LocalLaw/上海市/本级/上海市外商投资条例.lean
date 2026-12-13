import Std

/- 《上海市外商投资条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
-/

namespace LocalLaw.«上海市».«本级».«上海市外商投资条例»

/- 原文
第十条　中国（上海）自由贸易试验区（以下简称自贸试验区）应当发挥扩大开放试验田作用，加大对外开放力度，对标最高标准、最好水平，根据国家部署实行外商投资试验性政策措施，承担开放压力测试任务，积累可复制可推广经验。
有关外商投资试验性政策措施，本市可以在自贸试验区以外更大地域范围内适用，但国家明确仅适用于自贸试验区的除外。
-/

/- 第二款。国家未限定仅在试验区适用时，试验政策可扩大到本市区外。 -/
def pilotPolicyExtension10 (foreignInvestmentPilotPolicy municipalTerritoryOutsidePilot nationalPilotOnly : Bool) : Bool := foreignInvestmentPilotPolicy && municipalTerritoryOutsidePilot && !nationalPilotOnly
theorem pilotPolicyExtension10Positive : pilotPolicyExtension10 true true false = true := rfl
example : pilotPolicyExtension10 true true false = true := rfl
example : pilotPolicyExtension10 true true true = false := rfl

/- 原文
第四十八条　市商务部门会同有关部门依托"一网通办"开设涉外服务专窗，为外籍等人员和外商投资企业提供服务事项清单、办事指南等英文指引服务。
-/

/- 全文。市商务部门会同有关部门开设英文办事指引专窗。 -/
def foreignServiceDesk48 (cityCommerce coordination onlineServiceDesk foreignPersonnel foreignInvestedCompany englishGuidance : Bool) : Bool := cityCommerce && coordination && onlineServiceDesk && (foreignPersonnel || foreignInvestedCompany) && englishGuidance
theorem foreignServiceDesk48Positive : foreignServiceDesk48 true true true false true true = true := rfl
example : foreignServiceDesk48 true true true false true true = true := rfl
example : foreignServiceDesk48 true true true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市外商投资条例»
