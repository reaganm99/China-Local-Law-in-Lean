import Std

/- 《百色市万峰湖保护条例》
百色市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市万峰湖保护条例»

/- 原文
第二条　在本市行政区域万峰湖保护范围内从事万峰湖保护、资源利用以及有关管理活动，适用本条例。
从事前款规定活动，涉及自然保护区、风景名胜区、饮用水水源保护区等，有关法律法规已有规定的，从其规定。
-/

/- 保护范围内活动的适用顺序。在本市湖区内从事相关活动，涉及特别保护区且已有规定时，从其规定 -/
def ordinaryLakeApplication (inCity inLakeScope relevantActivity specialArea existingRule : Bool) : Bool :=
  inCity && inLakeScope && relevantActivity && !(specialArea && existingRule)

theorem ordinaryLakeApplicationRule (c l a : Bool) : ordinaryLakeApplication c l a true true = false := by
  simp_all [ordinaryLakeApplication]

example : ordinaryLakeApplication true true true true false = true := by decide
example : ordinaryLakeApplication true true true true true = false := by decide

/- 原文
第三条　万峰湖保护范围包括保护区和控制区。
保护区是指万峰湖正常蓄水位（珠江基面高程：780米）以下的区域，包括湖泊水体和消落区。
控制区是指保护区以外至分水岭之间根据自然环境、污染物排放、环境风险等因素划定的区域，具体范围由市人民政府划定，并向社会公布。
-/

/- 控制区划定。控制区位于保护区之外至分水岭之间，具体范围由市政府划定并公布 -/
def lakeControlArea (outsideProtection withinWatershed cityDesignated announced : Bool) : Bool :=
  outsideProtection && withinWatershed && cityDesignated && announced

theorem lakeControlAreaRule (w d a : Bool) : lakeControlArea false w d a = false := by
  simp_all [lakeControlArea]

example : lakeControlArea true true true true = true := by decide
example : lakeControlArea false true true true = false := by decide

/- 原文
第十二条　市人民政府应当协同贵州省黔西南州人民政府、云南省曲靖市人民政府共同组织有关部门和县级人民政府，按照万峰湖生态保护与发展要求编制水质、水资源、水生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系。持续保持万峰湖生态环境状况指数、总体水质、森林覆盖率稳定向好。
市人民政府应当协同贵州省黔西南州人民政府、云南省曲靖市人民政府联合定期对生态环境各项指标执行情况进行评估，除法律法规另有规定之外，评估结果应当向社会公布。
-/

/- 联合评估结果公开。三地联合定期评估指标，除法律法规另有规定外公布结果 -/
def lakeAssessmentPublication (baise qianxinan qujing periodic existingException : Bool) : Bool :=
  baise && qianxinan && qujing && periodic && !existingException

theorem lakeAssessmentPublicationRule (p : Bool) : lakeAssessmentPublication true true true p false = p := by
  simp_all [lakeAssessmentPublication]

example : lakeAssessmentPublication true true true true false = true := by decide
example : lakeAssessmentPublication true true true true true = false := by decide

/- 原文
第十八条　在万峰湖保护区内，除第十七条规定的禁止行为以外，还禁止下列行为:
（一）填湖、围湖造地或者擅自挖筑鱼塘；
（二）在禁渔区、禁渔期进行捕捞；
（三）使用炸鱼、毒鱼、电鱼、灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等破坏渔业资源的捕捞方法或者渔具进行捕捞；
（四）在消落区种植阻碍行洪的林木和高秆作物或者堆放、存贮固体废弃物和其他污染物；
（五）擅自搭建钓鱼平台、钓鱼棚进行垂钓。
-/

/- 擅搭钓鱼构筑物垂钓。在保护区内不得擅搭钓鱼平台或钓鱼棚垂钓 -/
def prohibitedLakeFishingShelter (protectedArea platform shelter fishing authorized : Bool) : Bool :=
  protectedArea && (platform || shelter) && fishing && !authorized

theorem prohibitedLakeFishingShelterRule : prohibitedLakeFishingShelter true false true true false = true := by
  simp_all [prohibitedLakeFishingShelter]

example : prohibitedLakeFishingShelter true false true true false = true := by decide
example : prohibitedLakeFishingShelter true false true true true = false := by decide

/- 原文
第十九条　隆林各族自治县、西林县人民政府应当根据万峰湖生态环境状况和自然承载能力，科学划定万峰湖保护范围内水产养殖布局，合理确定养殖规模、品种、密度和方式，发展绿色健康生态渔业。
隆林各族自治县、西林县人民政府农业农村主管部门应当加强水产养殖管理，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。
-/

/- 水产养殖布局行政职责。两县政府依据生态环境状况和自然承载能力划定保护范围内养殖布局 -/
def lakeAquaculturePlanning (competentCounty inScope considersEcology considersCapacity : Bool) : Bool :=
  competentCounty && inScope && considersEcology && considersCapacity

theorem lakeAquaculturePlanningRule (c s e : Bool) : lakeAquaculturePlanning c s e false = false := by
  simp_all [lakeAquaculturePlanning]

example : lakeAquaculturePlanning true true true true = true := by decide
example : lakeAquaculturePlanning true true true false = false := by decide

/- 原文
第三十一条　本条例所称消落区，是指万峰湖正常蓄水位（珠江基面高程：780米）逐步消退至最低水位线之间形成的滩涂区域，以及该区域范围内的孤岛、湖岸岸线和新增淤积陆地。
本条例所称农（自）用船舶，是指村民专门用于农业生产、日常生活交通的非营运性的机动、非机动船舶，不包括渔业船舶。
-/

/- 农（自）用船舶的定义。村民专用于农业生产或日常生活交通的非营运船舶，排除渔业船舶 -/
def lakePersonalFarmBoat (villager agriculture dailyTransport noncommercial fishingVessel : Bool) : Bool :=
  villager && (agriculture || dailyTransport) && noncommercial && !fishingVessel

theorem lakePersonalFarmBoatRule (v a d n : Bool) : lakePersonalFarmBoat v a d n true = false := by
  simp_all [lakePersonalFarmBoat]

example : lakePersonalFarmBoat true false true true false = true := by decide
example : lakePersonalFarmBoat true false true true true = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市万峰湖保护条例»
