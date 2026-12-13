import Std

/- 《吉安市殡葬管理条例》
吉安市人民代表大会常务委员会 · 索引公布日 2021-08-16，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市殡葬管理条例»

/- 原文
第二条　本市行政区域内的殡葬活动及其管理适用本条例。
对英雄烈士、军人、遗体捐献者、少数民族居民、宗教教职人员、港澳台居民、华侨和外国人的殡葬活动及其管理，国家、本省另有规定的，从其规定｡
-/

/- 地域范围与其他规定优先。本市殡葬活动及管理适用条例，列举人员有国家或省另行规定时从其规定 -/
def article2Rule (inCity funeralMatter listedPerson separateRule : Bool) : Bool := inCity && funeralMatter && !(listedPerson && separateRule)
theorem article2Positive : article2Rule true true true false = true := by decide
example : article2Rule true true true false = true := by decide
example : article2Rule true true true true = false := by decide

/- 原文
第十条　自然人、法人或者非法人组织对违反本条例规定的有关情形，可以向民政、公安、自然资源、市场监督管理、城市管理等部门投诉、举报。
-/

/- 投诉举报。自然人、法人、非法人组织均可向有关部门投诉举报违法情形，主体按条文顺序编码0至2 -/
def article10Rule (complainant : Nat) (violation addressedToRelevantAgency : Bool) : Bool := complainant < 3 && violation && addressedToRelevantAgency
theorem article10Positive : article10Rule 2 true true = true := by decide
example : article10Rule 2 true true = true := by decide
example : article10Rule 3 true true = false := by decide

/- 原文
第十八条　接运遗体应当使用专用运输车辆，由殡葬服务机构承运。除特殊情况外，不得使用非专用运输车辆接运遗体。
接运遗体时应对遗体进行卫生防疫处理，实行封闭运输，防止污染环境。
-/

/- 接运承办主体与车辆。由殡葬服务机构承运，通常须用专用运输车辆，特殊情况允许例外 -/
def article18Rule (funeralService dedicatedVehicle exceptionalCase : Bool) : Bool := funeralService && (dedicatedVehicle || exceptionalCase)
theorem article18Positive : article18Rule true false true = true := by decide
example : article18Rule true false true = true := by decide
example : article18Rule false true false = false := by decide

/- 原文
第二十六条　下列死亡人员的骨灰安置在公益性公墓或者公益性骨灰堂的，应当免收墓位或者骨灰安放格位的维护管理费：
（一）特困供养人员；
（二）见义勇为牺牲人员；
（三）遗体和人体器官捐献人员；
（四）无法查实身份、住所、工作单位和社会关系人员。
-/

/- 维护管理费免收。属于列举对象且骨灰安置于公益性公墓或公益性骨灰堂时免收相应维护管理费 -/
def article26Rule (listedPerson publicCemetery publicColumbarium : Bool) : Bool := listedPerson && (publicCemetery || publicColumbarium)
theorem article26Positive : article26Rule true false true = true := by decide
example : article26Rule true false true = true := by decide
example : article26Rule false true false = false := by decide

/- 原文
第二十八条　殡葬服务机构及其从业人员，应当遵守法律法规、操作规程和职业道德，实行规范、文明服务，不得利用工作之便索取、收受财物。
-/

/- 财物限制。殡葬服务机构及其从业人员不得利用工作便利索取或收受财物 -/
def article28Rule (coveredActor usesPosition solicits accepts : Bool) : Bool := coveredActor && usesPosition && (solicits || accepts)
theorem article28Positive : article28Rule true true false true = true := by decide
example : article28Rule true true false true = true := by decide
example : article28Rule true false true false = false := by decide

/- 原文
第三十条　办理丧事活动应当遵守法律法规、社会公德，不得妨碍公共秩序、危害公共安全，不得侵害他人的合法权益。
鼓励丧事承办人在殡仪馆、殡仪服务站等公共治丧场所办理丧事活动。
在城镇办理丧事活动不得占用其他公共场所停放遗体、搭设灵棚，不得沿街游丧、燃放烟花爆竹、抛撒纸钱、焚烧祭品等。
-/

/- 公共治丧场所。本条鼓励丧事承办人在殡仪馆、殡仪服务站等公共治丧场所办理丧事 -/
def article30Rule (funeralOrganizer publicFuneralVenue : Bool) : Bool := funeralOrganizer && publicFuneralVenue
theorem article30Positive : article30Rule true true = true := by decide
example : article30Rule true true = true := by decide
example : article30Rule true false = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市殡葬管理条例»
