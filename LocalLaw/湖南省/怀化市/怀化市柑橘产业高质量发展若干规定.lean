import Std

/- 《怀化市柑橘产业高质量发展若干规定》
怀化市人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市柑橘产业高质量发展若干规定»

/- 原文
第三条　鼓励和支持柑橘生产经营者成立行业协会，健全行业规范，加强行业自律和诚信建设，开展技术指导、信息咨询、品质评价、品牌推介、市场拓展等服务。
行业协会、柑橘产地村（居）民委员会应当将柑橘黄龙病防控、最早采摘销售、新品种引进和抵制违禁农业投入品的使用等关系柑橘产业发展和安全的重大事项，依法纳入行业协会章程或者村规民约（居民公约）实行约束。
鼓励和支持行业协会、专业合作社、企业等组织组建柑橘社会化服务团队，开展修剪疏果、病虫害防治和智能设备技术应用等专业化服务。
-/

/- 行业自律程序。行业协会应依法将最早采摘销售事项纳入章程约束。 -/
def needsHarvestRule (association charterIncludesRule : Bool) : Bool :=
  association && !charterIncludesRule

theorem associationOmission : needsHarvestRule true false = true := rfl

example : needsHarvestRule true true = false := rfl
example : needsHarvestRule true false = true := rfl

/- 原文
第五条　鼓励和支持充分利用本地柑橘种质资源，按照鲜食、加工、观赏等方向开展多样化、特色化育种研究。选育本地新品种应当注重增强抗病性和抗退化能力。
从省外引进的新品种应当加强生态适应性、优良性和是否携带重大病虫害的观察和评估。县（市、区）人民政府农业农村主管部门和行业协会应当加强对新品种引进观察评估的指导。
积极引导老旧果园进行品种更新和提质改造，支持建设新品种种苗繁育和种植示范园。
柑橘生产经营者应当加强栽培管理等标准化技术的推广应用，优先采用物理防治、生物防治等绿色防控技术，大力推进农药化肥减量，提升柑橘品质和安全水平。
-/

/- 省外新品种引进的指导职责。县级农业农村主管部门和行业协会对从省外引进的新品种观察评估加强指导。 -/
def guidesIntroductionReview (countyAgriculture association externalNewVariety : Bool) : Bool :=
  (countyAgriculture || association) && externalNewVariety

theorem associationGuidesIntroduction :
    guidesIntroductionReview false true true = true := rfl

example : guidesIntroductionReview true false true = true := rfl
example : guidesIntroductionReview true false false = false := rfl

/- 原文
第七条　市、县（市、区）人民政府应当建立健全柑橘黄龙病等重大病虫害监测预警、群防群治、统防统治、联防联控和应急处置机制。
在柑橘冬春季清园和新梢萌发等柑橘木虱发生关键期，市人民政府农业农村主管部门应当在县域之间毗邻区域组织开展联防联控，县（市、区）人民政府农业农村主管部门应当组织开展统防统治，有效减少传病媒介种群数量。
柑橘种苗繁育者应当按照无病毒苗木繁育规程做好苗木繁育工作。柑橘种植应当使用脱毒苗木。
柑橘种植者、种苗繁育者应当及时对种植范围内的柑橘木虱开展常态化防治，按要求做好统防统治和联防联控；柑橘种植区域周边一千五百米范围内的其他柑橘木虱寄主植物种植者，应当及时对种植范围内的柑橘木虱开展有效防治。对县级以上植物检疫检测机构认定发生柑橘黄龙病的，应当在除治柑橘木虱后及时无害化清除病苗或者病树。
-/

/- 政府机制建设职责。市、县级人民政府承担建立健全所列行政机制的职责。 -/
inductive GovernmentLevel where
  | city | county | township

def establishesMechanisms : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem countyEstablishesMechanisms : establishesMechanisms .county = true := rfl

example : establishesMechanisms .city = true := rfl
example : establishesMechanisms .township = false := rfl

/- 原文
第十三条　市、柑橘主产区人民政府应当安排柑橘产业高质量发展专项资金，重点支持高标准基地建设、重大病虫害防控、技术创新、品种改良、种质资源保护、龙头企业培育、品牌建设以及社会化服务等。
鼓励银行业金融机构积极创新开发适合柑橘产业发展的信贷产品，提供全产业链金融服务。鼓励融资担保机构为符合条件的柑橘生产经营者提供贷款担保。
鼓励保险机构开发适合柑橘产业发展的保险产品，支持将柑橘保险纳入政策性补贴范围，引导柑橘生产经营者积极参加保险。
-/

/- 专项资金安排主体。市及柑橘主产区人民政府应安排专项资金。 -/
def allocatesSpecialFunds (city mainProducingArea : Bool) : Bool :=
  city || mainProducingArea

theorem producingAreaAllocatesFunds : allocatesSpecialFunds false true = true := rfl

example : allocatesSpecialFunds true false = true := rfl
example : allocatesSpecialFunds false false = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市柑橘产业高质量发展若干规定»
