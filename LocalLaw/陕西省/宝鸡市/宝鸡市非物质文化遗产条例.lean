import Std

/- 《宝鸡市非物质文化遗产条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市非物质文化遗产条例»

/- 原文
第四条　非物质文化遗产保护工作坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地管理和分级负责相结合的原则，注重其真实性、整体性和传承性。
-/

/- 属地管理与分级负责。保护工作采用两种原则相结合的方式。 -/
def protectionManagement (territorial tiered : Bool) : Bool := territorial && tiered
theorem territorialAloneInsufficient : protectionManagement true false = false := by decide
example : protectionManagement true true = true := by decide
example : protectionManagement false true = false := by decide

/- 原文
第二十条　在有效保护的前提下，鼓励代表性传承人、传承团体（群体）和相关工坊、企业对非物质文化遗产进行合理利用：
（一）开展传统技艺产品设计研发，促进非物质文化遗产技术研究和成果转化应用推广；
（二）建立非物质文化遗产工坊、传承体验设施等，为非物质文化遗产传播提供平台；
（三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，提供具有宝鸡特色的文化产品和文化服务；
（四）开展以弘扬优秀非物质文化遗产为主题的文化艺术创作，加强非物质文化遗产代表性项目对外合作与交流。
-/

/- 合理利用的鼓励范围。在有效保护的前提下，鼓励列举主体进行列举类型的合理利用。 -/
inductive HeritageUse where
  | design | workshop | market | culturalExchange | other
def encouragesUse (safeguarded eligible : Bool) (activity : HeritageUse) : Bool :=
  safeguarded && eligible && (match activity with | .other => false | _ => true)
theorem useRequiresProtection (eligible : Bool) (activity : HeritageUse) :
    encouragesUse false eligible activity = false := rfl
example : encouragesUse true true .workshop = true := by decide
example : encouragesUse true false .market = false := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市非物质文化遗产条例»
