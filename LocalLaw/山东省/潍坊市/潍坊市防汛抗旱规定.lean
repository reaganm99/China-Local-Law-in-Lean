import Std

/- 《潍坊市防汛抗旱规定》
潍坊市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市防汛抗旱规定»

/- 原文
第一条　为了加强防汛抗旱工作，保护人民生命财产安全，保障经济社会可持续发展，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》等有关法律、法规，结合本市实际，制定本规定。
本规定所称防汛抗旱工作，是指对暴雨、台风、洪水和干旱等因素引发灾害的预防、抢险、救援、灾后处置及其相关管理活动。
-/

/- 防汛抗旱工作定义。归入防汛抗旱工作时，核对活动是否属于对相关灾害的预防、抢险、救援、灾后处置或相关管理。 -/
def floodDroughtScopeCheck (classifiedAsFloodDroughtWork matchesDisasterActivityDefinition : Bool) : Bool :=
  !classifiedAsFloodDroughtWork || matchesDisasterActivityDefinition

theorem floodDroughtScopeRequired (done : Bool) : floodDroughtScopeCheck true done = done := by
  rfl

example : floodDroughtScopeCheck true true = true := by decide
example : floodDroughtScopeCheck true false = false := by decide
example : floodDroughtScopeCheck false false = true := by decide

/- 原文
第八条　市、县（市、区）防汛抗旱指挥机构应当根据监测预报信息和防汛抗旱应急预案及时发布预警、适时启动应急响应，建立完善应急“叫应”机制，并根据雨情、水情、汛情、旱情等，及时解除防汛抗旱预警、终止应急响应。
应急响应启动后，防汛抗旱指挥机构应当按照应急响应级别，在本行政区域内决定采取下列一项或者多项应急措施：
（一）调用物资、设备、交通运输工具、人力等；
（二）采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施；
（三）对壅水、阻水严重的桥梁、码头和其他涉河工程设施做出紧急处置；
（四）统一指挥调度水库、水电站、闸坝、泵站、码头、排水工程设施等的使用；
（五）依法决定实施陆地和水面交通管制；
（六）启用应急备用水源，统一对地表水、地下水、再生水等水源进行调配；
（七）限制或者暂停高耗水行业用水；
（八）根据天气条件，实施人工增雨作业；
（九）法律、法规规定的其他应急措施。
-/

/- 预警与应急响应依据。防汛抗旱指挥机构发布预警及启动响应，应以监测预报信息和应急预案为据。 -/
def responseBasisCheck (commandWarningOrActivation usesForecastsAndPlan : Bool) : Bool :=
  !commandWarningOrActivation || usesForecastsAndPlan

theorem responseBasisRequired (done : Bool) : responseBasisCheck true done = done := by
  rfl

example : responseBasisCheck true true = true := by decide
example : responseBasisCheck true false = false := by decide
example : responseBasisCheck false false = true := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市防汛抗旱规定»
