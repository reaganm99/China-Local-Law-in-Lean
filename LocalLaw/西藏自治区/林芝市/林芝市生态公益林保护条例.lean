import Std

/- 《林芝市生态公益林保护条例》
林芝市人民代表大会常务委员会 · 索引公布日 2019-12-05，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市生态公益林保护条例»

/- 原文
第二条　本条例所称生态公益林，是指维护和改善生态环境，保持生态平衡，维护生物多样性，满足社会需求和可持续发展为主体功能，依据国家规定和有关标准划定，并纳入中央财政森林生态效益补偿基金范围的森林、林木和林地，包括防护林和特种用途林。
本市行政区域内的生态公益林分为国家级公益林和地方重点公益林。
-/

/- 生态公益林行政分类。核对主体功能、依法划定和纳入中央财政补偿基金范围 -/
def article2 (forestCategory primaryFunctions designated coveredByFund : Bool) : Bool :=
  forestCategory && primaryFunctions && designated && coveredByFund

theorem designationAloneDoesNotEstablishFundCoverage (forest functions : Bool) : article2 forest functions true false = false := by
  simp [article2]

example : article2 true true true true = true := by decide
example : article2 true true true false = false := by decide

/- 原文
第十条　一级国家级公益林按照国家对生态保护红线的管控要求予以保护，其范围内不得开展任何生产经营活动；二级国家级公益林范围内，以不破坏森林植被和生物多样性为前提，经自治区人民政府批准，可以合理利用林地资源和森林景观资源，适度开展林下种养殖和森林游憩等非木质资源开发活动。
-/

/- 国家级公益林的非木质资源开发审批。一级公益林禁止生产经营，二级的适度非木质开发还须符合保护条件并取得自治区政府批准 -/
def article10 (levelTwo moderateNonTimber protectedResources approved : Bool) : Bool :=
  levelTwo && moderateNonTimber && protectedResources && approved

theorem levelTwoDevelopmentNeedsApproval (moderate resourcesProtected : Bool) : article10 true moderate resourcesProtected false = false := by
  simp [article10]

example : article10 true true true true = true := by decide
example : article10 false true true true = false := by decide

/- 原文
第十七条　市、县（区）人民政府林业和草原主管部门负责组织生态公益林的森林病虫害检疫和防治工作，加强病虫害防治体系建设，定期对病虫害发生、发展情况进行预警预报，制定防控预案，实现减灾防灾。
-/

/- 林业和草原主管部门职责。抽象核对体系建设、定期预警预报、制定预案三项管理职责 -/
def article17 (system regularForecasts plan : Bool) : Bool :=
  system && regularForecasts && plan

theorem forestryAdministrationNeedsRegularForecasts : article17 true false true = false := by
  decide

example : article17 true true true = true := by decide
example : article17 true false true = false := by decide

/- 原文
第二十五条　护林组长、村级护林员应当履行下列职责：
制止破坏生态公益林及其他违反林业管理规定的行为并及时上报；
宣传生态公益林保护管理规定，维护生态公益林保护设施和界标（牌）；
（三）及时报告疑似森林病虫害疫情、野生动物疫源疫病；
（四）收集清理管护区内白色垃圾和各类废弃物；
（五）法律、法规规定的其他管护职责。
-/

/- 护林职责。核对制止并上报破坏行为、宣传规定、维护设施与清理废弃物四项职责 -/
def article25 (stops reports publicizes maintains cleans : Bool) : Bool :=
  stops && reports && publicizes && maintains && cleans

theorem stoppingDamageRequiresReporting (publicizes maintains cleans : Bool) : article25 true false publicizes maintains cleans = false := by
  simp [article25]

example : article25 true true true true true = true := by decide
example : article25 true false true true true = false := by decide

/- 原文
第三十条　森林生态效益补偿基金由中央财政预算安排，用于生态公益林的营造、抚育、保护和管理，包括管护补助和公共管护等支出。
-/

/- 森林生态效益补偿基金。核对中央财政预算来源及所列公益林支出用途 -/
def article30 (central afforestation tending protection management : Bool) : Bool :=
  central && (afforestation || tending || protection || management)

theorem fundNeedsCentralBudgetAndQualifyingUse : article30 true false false false false = false := by
  decide

example : article30 true false false false true = true := by decide
example : article30 false false false true false = false := by decide

/- 原文
第三十七条　国家机关工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：
（一）未经有关程序审核审批，擅自批准占用生态公益林林地的；
（二）对病虫害防治不利，对盗伐滥伐和乱征滥占生态公益林地打击不力等人为因素造成生态公益林资源减少、质量下降的；
（三）挪用、挤占、截留、贪污森林生态效益补偿基金、森林植被恢复费和扣减的管护补助资金的；
（四）其他滥用职权、玩忽职守、徇私舞弊造成生态公益林毁坏的。
-/

/- 国家机关工作人员处分。对擅批占地、基金相关违法和致使公益林毁坏的其他职务违法核对行政处分触发条件 -/
def article37 (stateWorker unauthorizedApproval fundMisconduct otherMisconductCausedDamage : Bool) : Bool :=
  stateWorker && (unauthorizedApproval || fundMisconduct || otherMisconductCausedDamage)

theorem unauthorizedApprovalTriggersDiscipline (fund damage : Bool) : article37 true true fund damage = true := by
  simp [article37]

example : article37 true false true false = true := by decide
example : article37 true false false false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市生态公益林保护条例»
