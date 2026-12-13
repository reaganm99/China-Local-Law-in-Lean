import Std

/- 《肇庆市城市生活垃圾分类管理条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市城市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
建筑垃圾、医疗垃圾等不属于本条例所称的生活垃圾，按照相关法律、法规和规章等有关规定管理。
-/

/- 生活垃圾适用范围。来自日常生活或其服务活动的固体废物及法定视为生活垃圾者纳入，建筑和医疗垃圾除外。 -/
def urbanDomesticWaste (solid daily service deemed construction medical : Bool) : Bool :=
  solid && (daily || service || deemed) && !construction && !medical

theorem constructionExcluded (s d v l m : Bool) :
    urbanDomesticWaste s d v l true m = false := by
  cases s <;> cases d <;> cases v <;> cases l <;> rfl

example : urbanDomesticWaste true false true false false false = true := rfl
example : urbanDomesticWaste true true false false false true = false := rfl

/- 原文
第十一条　城市生活垃圾分为以下四大类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括电池、灯管、家用化学品等；
（三）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括家庭产生的家庭厨余垃圾和餐饮服务、机关单位食堂、集贸市场等产生的餐厨垃圾和其他厨余垃圾，也包括家庭产生的小型树枝、花草、落叶等；
（四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾以外的其他生活垃圾。
市人民政府应当根据分类标准制定公布本市城市生活垃圾的分类指导目录，并根据经济社会发展水平、生活垃圾的特性和处理需要及时调整。
-/

/- 城市生活垃圾分类。其他垃圾排除可回收物、厨余垃圾和有害垃圾。 -/
def otherUrbanWaste (domestic recyclable kitchen hazardous : Bool) : Bool :=
  domestic && !(recyclable || kitchen || hazardous)

theorem kitchenNotOther (d r h : Bool) : otherUrbanWaste d r true h = false := by
  cases d <;> cases r <;> rfl

example : otherUrbanWaste true false false false = true := rfl
example : otherUrbanWaste true false false true = false := rfl

/- 原文
第十二条　城市生活垃圾分类管理实行责任人制度。
实行物业管理的区域，物业服务人为生活垃圾分类投放管理责任人；物业服务合同对生活垃圾分类投放管理责任人另有约定的，从其约定。
未实行物业管理的区域，生活垃圾分类投放管理责任人按照下列规定确定并公布：
（一）自行管理的住宅小区、楼栋等，由自行管理人负责；没有委托物业管理且没有自行管理的，由居（村）民委员会负责；
（二）国家机关、部队、企事业单位、社会团体及其他组织的办公场所，由本单位负责；
（三）集贸市场、商场、展览展销、餐饮服务、商铺等经营场所，由经营管理单位负责；没有经营管理单位的，由经营单位或者个人负责；
（四）道路、公路、铁路沿线、桥梁、隧道、人行过街通道（桥）、轨道交通车站、机场、港口、码头、火车站、长途客运站、公交场站、公园、旅游景区、河流与湖泊水面等公共场所和公共建筑，由实际管理人负责；
（五）建设项目的施工现场，由施工单位负责。
按照前款规定不能确定生活垃圾分类投放管理责任人的，由所在地乡镇人民政府、街道办事处确定责任人。
-/

/- 物业管理区域责任人。物业服务合同另有约定时从其约定，否则由物业服务人负责。 -/
def propertyManagerResponsible (managed specialAgreement : Bool) : Bool :=
  managed && !specialAgreement

theorem contractTakesPriority (managed : Bool) :
    propertyManagerResponsible managed true = false := by
  cases managed <;> rfl

example : propertyManagerResponsible true false = true := rfl
example : propertyManagerResponsible false false = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市城市生活垃圾分类管理条例»
