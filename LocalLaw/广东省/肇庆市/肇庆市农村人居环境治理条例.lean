import Std

/- 《肇庆市农村人居环境治理条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市农村人居环境治理条例»

/- 原文
第十四条　村民住房建设应当坚持“规划先行、一户一宅、建新拆旧、相对集中、依法审批”的原则，按照乡镇国土空间总体规划、村庄规划管控要求选址，尽量使用原有宅基地和村内空闲地，符合村庄集聚的总体要求，严禁擅自在耕地建房。禁止在下列区域建设农房：
（一）永久基本农田；
（二）在地质灾害隐患点、存在地质灾害风险隐患的坡地和河道管理范围等危险区域；
（三）在公路建筑控制区、电力线路保护区、饮用水水源一级保护区、重要旅游景区景点、不可移动文物等重点区域范围；
（四）法律、法规规定的其他情形。
-/

/- 农房建设选址。永久基本农田、危险区域、重点区域和法定其他情形分别触发禁建。 -/
def siteProhibited (farmland danger keyArea other : Bool) : Bool :=
  farmland || danger || keyArea || other

theorem permanentFarmlandBanned (d k o : Bool) :
    siteProhibited true d k o = true := rfl

example : siteProhibited false true false false = true := rfl
example : siteProhibited false false false false = false := rfl

/- 原文
第二十三条　农村生活垃圾分类应当遵循因地制宜、简单方便、经济适用的原则，实施源头分类减量，减少外运出村的垃圾种类、数量和频次。
农村生活垃圾管理推行户分类、村收集、镇转运、县处理的模式。
农村生活垃圾分为下列四类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
（三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括电池、灯管、家用化学品等；
（四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
市人民政府应当根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于前端处置减量化、资源化和便于识别、便于分类投放的原则，组织制定农村生活垃圾分类指导目录，并向社会公布。
-/

/- 农村生活垃圾分类。其他垃圾是三种具体类别之外的生活垃圾。 -/
def otherRuralWaste (domestic recyclable kitchen hazardous : Bool) : Bool :=
  domestic && !(recyclable || kitchen || hazardous)

theorem recyclableNotOther (d k h : Bool) : otherRuralWaste d true k h = false := by
  cases d <;> rfl

example : otherRuralWaste true false false false = true := rfl
example : otherRuralWaste false false false false = false := rfl

/- 原文
第二十四条　农村生活垃圾按照下列要求分类投放、分类收集：
（一）可回收物应当投放至可回收物收集容器或者交售至回收服务点或者回收经营者；
（二）厨余垃圾可以就近堆肥处理，或者投放至厨余垃圾收集容器，由保洁员收集、清运至集中堆肥点进行资源化利用；
（三）有害垃圾应当保持其完整性或者封装包裹投放至有害垃圾收集容器，由所在地乡镇人民政府（街道办事处）委托专业单位单独收运至相关危险废物处理场所；
（四）其他垃圾应当投放至其他垃圾收集容器；灰渣土、砂石、碎砖旧瓦等惰性垃圾应当就近掩埋或者由村民委员会统一收集用于铺路填坑。
对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾，应当投放至村民委员会指定的堆放收集点，或者通过预约收运服务单位收集。
鼓励通过积分兑奖、星级评定等形式，促进村民、驻村单位和个人开展生活垃圾分类减量。
-/

/- 农村可回收物投放。可将可回收物投至收集容器，或交售至回收服务点或回收经营者。 -/
def recyclableRoute (container servicePoint operator : Bool) : Bool :=
  container || servicePoint || operator

theorem servicePointQualifies (c o : Bool) : recyclableRoute c true o = true := by
  cases c <;> rfl

example : recyclableRoute false false true = true := rfl
example : recyclableRoute false false false = false := rfl

/- 原文
第二十八条　单位和个人不得从事下列影响农村生活垃圾分类管理的行为：
（一）露天堆放或者露天焚烧垃圾；
（二）不遵守垃圾分类投放规定，将不属于生活垃圾的医疗废物、工业固体废物、建筑垃圾、农业固体废物等其他废弃物混入农村生活垃圾收集、运输、处置；
（三）在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏污水；
（四）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途；
（五）将城镇生活垃圾或者其他垃圾向指定场所以外的农村区域转移、倾倒、填埋或者擅自跨行政区域转移、倾倒、填埋；
（六）其他影响生活垃圾分类管理规定的行为。
染疫畜禽、病死或者死因不明畜禽尸体应当按照有关规定进行无害化处理，不得混入生活垃圾或者丢弃到田地、山林、水体等公共区域。
-/

/- 农村生活垃圾收运。沿途丢弃、遗撒生活垃圾或滴漏污水构成该项禁止行为。 -/
def bannedTransportConduct (transport discarding spilling leaking : Bool) : Bool :=
  transport && (discarding || spilling || leaking)

theorem leakDuringTransport (d s : Bool) : bannedTransportConduct true d s true = true := by
  cases d <;> cases s <;> rfl

example : bannedTransportConduct true false true false = true := rfl
example : bannedTransportConduct false true true true = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市农村人居环境治理条例»
