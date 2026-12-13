import Std

/- 《漯河市物业管理条例》
漯河市人民代表大会常务委员会 · 索引公布日 2022-10-31，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市物业管理条例»

/- 原文
第三条　物业管理应当坚持以党建为引领，发挥基层党组织的战斗堡垒作用，构建党组织领导下的物业管理体系，建立居（村）民委员会、业主委员会或者物业管理委员会、物业服务人协调运行机制，充分调动居民参与积极性，形成社区治理合力。
-/

/- 物业治理协调机制。机制纳入居村委会、业委会或物业管理委员会、物业服务人 -/
def rule3 (residentCommittee ownersCommittee propertyCommittee provider : Bool) : Bool := residentCommittee && (ownersCommittee || propertyCommittee) && provider

theorem propertyCommitteeAlternative : rule3 true false true true = true := by rfl

example : rule3 true false true true = true := by decide
example : rule3 true false false true = false := by decide

/- 原文
第四条　建立和完善专业化、社会化、市场化的物业管理机制，鼓励采用数字化、智能化等新技术、新方法，提高物业管理和服务水平，推动物业管理向智能绿色方向发展。
-/

/- 物业管理机制建设。建设专业化、社会化、市场化的物业管理机制 -/
def rule4 (professional socialized marketBased : Bool) : Bool := professional && socialized && marketBased

theorem managementMechanismComplete : rule4 true true true = true := by rfl

example : rule4 true true true = true := by decide
example : rule4 true true false = false := by decide

/- 原文
第五条　市、县、区人民政府应当将物业管理纳入本地现代服务业发展规划和社区治理体系，加强对物业管理工作的领导，建立健全物业矛盾纠纷调解机制，所需经费纳入本级财政预算。
街道办事处、乡镇人民政府在物业管理中履行以下职责：
（一）组织、指导、协调辖区内各物业管理区域成立业主大会或者业主代表大会（以下统称业主大会），选举业主委员会；
（二）指导和监督业主大会、业主委员会开展工作；
（三）协调物业管理与社区管理、社区服务之间的关系，调解处理业主、业主委员会或者物业管理委员会、物业使用人、物业服务人在物业管理活动中的纠纷；
（四）协调和监督物业服务人的交接；
（五）协调和监督老旧小区物业管理；
（六）组织、指导辖区内各住宅小区开展抢险救灾、疫情防控、精神文明创建等工作。
社区居（村）民委员会协助街道办事处、乡镇人民政府做好物业管理的相关工作。
-/

/- 市县区政府规划及预算。物业管理纳入现代服务业规划及社区治理，相关经费进入本级财政预算 -/
def rule5 (inPlan inGovernance inBudget : Bool) : Bool := inPlan && inGovernance && inBudget

theorem budgetStillRequired : rule5 true true false = false := by rfl

example : rule5 true true true = true := by decide
example : rule5 true true false = false := by decide

/- 原文
第二十五条　物业服务人应当按照约定和物业的使用性质，妥善做好物业服务区域内业主共有部分的维修、养护、清洁、绿化和经营管理，维护物业服务区域内的基本秩序，采取合理措施保护业主或者物业使用人的人身、财产安全。
对物业服务区域内违反治安、环保、消防等有关法律法规的行为，物业服务人应当及时采取合理措施制止、向有关主管部门报告并协助处理。
物业服务人应当在所在地的街道办事处、乡镇人民政府指导下，配合做好物业服务区域内的抢险救灾、疫情防控、精神文明创建等工作。
-/

/- 共有部分日常服务。共有部分服务应符合约定和使用性质 -/
def rule25 (matchesAgreement matchesUse : Bool) : Bool := matchesAgreement && matchesUse

theorem useNatureStillRequired : rule25 true false = false := by rfl

example : rule25 true true = true := by decide
example : rule25 true false = false := by decide

/- 原文
第四十六条　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会根据市人民政府授权，依照本条例负责辖区内物业管理工作。
-/

/- 三类开发区及示范区管委会。市政府授权且属于辖区时，管委会承担辖区内物业管理 -/
def rule46 (authorized inDistrict : Bool) : Bool := authorized && inDistrict

theorem authorizedPropertyManagement : rule46 true true = true := by rfl

example : rule46 true true = true := by decide
example : rule46 false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市物业管理条例»
