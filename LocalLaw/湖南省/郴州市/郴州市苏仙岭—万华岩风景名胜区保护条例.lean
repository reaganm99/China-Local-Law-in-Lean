import Std

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
郴州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612815363b55e8
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市苏仙岭—万华岩风景名胜区保护条例»

/- 原文
第七条　公民、法人或者其他组织都有保护苏仙岭―万华岩风景名胜区风景名胜资源的义务，有权制止、举报破坏苏仙岭―万华岩风景名胜区风景名胜资源和设施的行为。
-/

/- 制止、举报的权利。公民、法人和其他组织有权制止、举报破坏景区资源或设施的行为。 -/
def reporting7 (coveredActor damagesResources damagesFacilities : Bool) : Bool :=
  coveredActor && (damagesResources || damagesFacilities)

theorem reporting_includes_facilities (damagesResources : Bool) : reporting7 true damagesResources true = true := by
  cases damagesResources <;> decide

example : reporting7 true false true = true := by decide
example : reporting7 true false false = false := by decide

/- 原文
第十二条　北湖区人民政府、苏仙区人民政府以及苏仙岭―万华岩风景名胜区管理机构应当做好苏仙岭―万华岩风景名胜区内的封山育林、植树造林、护林防火、防治病虫害等工作。
苏仙岭―万华岩风景名胜区内的林木，不得擅自砍伐。因更新、抚育、林相改造等原因确需砍伐的，应当经苏仙岭―万华岩风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准。
砍伐单位和个人应当按照许可决定载明的树种、数量和地点进行砍伐，按期完成补种或者异地造林任务。
-/

/- 确需砍伐的审核批准。确需砍伐景区林木，应经景区管理机构审核后，依法报有关主管部门批准。 -/
def logging12 (necessary reviewed approved : Bool) : Bool :=
  necessary && reviewed && approved

theorem logging_requires_authority_approval (necessary reviewed : Bool) : logging12 necessary reviewed false = false := by
  simp [logging12]

example : logging12 true true true = true := by decide
example : logging12 true true false = false := by decide

/- 原文
第十三条　苏仙岭―万华岩风景名胜区管理机构应当严格保护苏仙岭―万华岩风景名胜区内的天然常绿阔叶次生林植物群落和珍稀物种，保护野生动植物的生活环境。
不得擅自引进外来物种，防止外来有害物种入侵；确需引进的，应当科学论证，依法经有关部门批准。
-/

/- 管理机构的保护职责。管理机构应保护景区内天然常绿阔叶次生林植物群落、珍稀物种和野生动植物生活环境。 -/
def protection13 (forestCommunity rareSpecies habitat : Bool) : Bool :=
  forestCommunity && rareSpecies && habitat

theorem protection_requires_habitat (forest rare : Bool) : protection13 forest rare false = false := by
  simp [protection13]

example : protection13 true true true = true := by decide
example : protection13 true true false = false := by decide

/- 原文
第十五条　苏仙岭―万华岩风景名胜区管理机构应当加强苏仙岭―万华岩风景名胜区内溶洞资源以及自然风貌的保护，严格保护"水下晶锥"的自然生长环境。
尚未开发的溶洞，应当设立标志，未经苏仙岭―万华岩风景名胜区管理机构批准，禁止无关人员进入。
-/

/- 未开发溶洞的进入批准。未开发溶洞应设标志，未经景区管理机构批准禁止无关人员进入。 -/
def entry15 (undeveloped unrelatedPerson approved : Bool) : Bool :=
  undeveloped && unrelatedPerson && !approved

theorem entry_forbidden_without_approval : entry15 true true false = true := by
  decide

example : entry15 true true false = true := by decide
example : entry15 true true true = false := by decide

/- 原文
第二十八条　苏仙岭―万华岩风景名胜区管理机构应当加强风景名胜区秩序和安全保障管理：
（一）完善服务设施，设置规范的地名标志、路标和说明标志，按照规划确定的游览接待容量开展游览活动；
（二）建立健全安全保障制度，制定突发事件应急预案，加强对工作人员、游客的安全教育和管理工作；
（三）在景区险要部位设置安全设施和安全警示标牌，可以采取临时限制措施控制游客数量，做好游客的疏导工作，确保游客安全；
（四）做好消防安全，完善消防设施，明确消防责任，避免火灾事故。
-/

/- 游览容量与导览标志。管理机构应设置规范的地名、路标和说明标志，并按照规划确定的接待容量开展游览活动。 -/
def visits28 (placeSigns routeSigns explanatorySigns withinCapacity : Bool) : Bool :=
  placeSigns && routeSigns && explanatorySigns && withinCapacity

theorem visits_require_planned_capacity (p r e : Bool) : visits28 p r e false = false := by
  simp [visits28]

example : visits28 true true true true = true := by decide
example : visits28 true true true false = false := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市苏仙岭—万华岩风景名胜区保护条例»
