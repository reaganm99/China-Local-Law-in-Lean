import Std

/- 《惠州市罗浮山风景名胜区条例》
惠州市人民代表大会常务委员会 · 索引公布日 2018-04-09，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市罗浮山风景名胜区条例»

/- 原文
第四条　罗浮山风景名胜区管理机构负责风景名胜区的保护、利用和统一管理工作，履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）组织实施风景名胜区规划；
（三）保护风景名胜资源及其生态环境，组织合理开发利用风景名胜资源；
（四）建设、维护和管理风景名胜区基础设施和公共服务设施，改善游览服务条件；
（五）管理或者协同有关主管部门监督管理风景名胜区内的开发建设、环境保护、林业林政、园林绿化、环境卫生、文物和水资源保护、安全生产、交通、旅游、民族宗教事务、食品药品安全等工作;
（六）向市人民政府和博罗县人民政府提交风景名胜区规划实施和资源保护等情况的年度报告；
（七）法律、法规规定的和市人民政府、博罗县人民政府依法赋予的其他职责。
罗浮山风景名胜区内的单位和个人，应当服从风景名胜区管理机构对风景名胜区的统一管理。
-/

/- 第六项年度报告的提交对象。管理机构向市人民政府和博罗县人民政府提交年度报告。 -/
def annualReportSubmitted (cityReceived countyReceived : Bool) : Bool :=
  cityReceived && countyReceived

theorem annualReportSubmitted_requires_cityReceived (countyReceived : Bool) : annualReportSubmitted false countyReceived = false := rfl

example : annualReportSubmitted true true = true := rfl
example : annualReportSubmitted true false = false := rfl

/- 原文
第八条　罗浮山风景名胜区总体规划应当彰显罗浮山作为岭南名山、道教圣地、天然氧吧和养生胜地的特性，突出奇峰、古观、瀑布、飞云、洞天特色，体现罗浮山集风景审美价值、历史文化价值、保健养生价值和生物多样性保护价值于一山的内涵。
-/

/- 总体规划的价值展示要求中的两项。总体规划须同时体现风景审美价值及历史文化价值。 -/
def planReflectsScenicAndCulturalValue (scenicValueReflected culturalValueReflected : Bool) : Bool :=
  scenicValueReflected && culturalValueReflected

theorem planReflectsScenicAndCulturalValue_requires_scenicValueReflected (culturalValueReflected : Bool) : planReflectsScenicAndCulturalValue false culturalValueReflected = false := rfl

example : planReflectsScenicAndCulturalValue true true = true := rfl
example : planReflectsScenicAndCulturalValue true false = false := rfl

/- 原文
第十六条　博罗县人民政府应当建立风景名胜资源保护名录，将下列保护对象纳入保护名录，建立保护档案，制定保护措施，并向社会公布：
（一）飞云顶、玉女峰、双髻峰、飞龙泉、水帘洞、黄龙瀑布、双石楼等自然景观；
（二）冲虚古观、九天观、酥醪观、摩崖石刻、稚川丹灶、洗药池等文物古迹；
（三）东江纵队司令部旧址等革命遗址遗迹；
（四）罗汉松、土沉香、金桂、人面子等古树名木；
（五）云豹、蟒蛇、白鹇、大灵猫、小灵猫等野生动物；
（六）金毛狗、桫椤、水蕨、苏铁、水松、罗浮路蕨、罗浮瓶蕨、罗浮山麟盖蕨等濒危植物、国家重点保护植物、罗浮山特有植物；
（七）巴戟天、沉香、何首乌、甜茶、走马胎、五指毛桃、两面针、过江龙、七叶一枝花、金钥匙等野生中草药植物；
（八）法律、法规规定的和市人民政府、博罗县人民政府确定的其他保护对象。
属于历史文化名城保护对象的罗浮山风景名胜资源，应当同时纳入市人民政府建立的历史文化名城信息管理系统。
-/

/- 历史文化名城保护对象的信息登记。罗浮山风景名胜资源属于历史文化名城保护对象的，还应纳入市人民政府建立的相关信息管理系统。 -/
def requiresCityHeritageRegistration (isScenicResource isHistoricCityProtectedObject : Bool) : Bool :=
  isScenicResource && isHistoricCityProtectedObject

theorem requiresCityHeritageRegistration_requires_isScenicResource (isHistoricCityProtectedObject : Bool) : requiresCityHeritageRegistration false isHistoricCityProtectedObject = false := rfl

example : requiresCityHeritageRegistration true true = true := rfl
example : requiresCityHeritageRegistration true false = false := rfl

/- 原文
第十八条　禁止在罗浮山风景名胜区内从事下列活动：
（一）开山、采石、开矿、开荒、挖砂、取土、围垦、填塘、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）违反风景名胜区规划，在风景名胜区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物；
（四）在景物、设施、林木上刻划、涂污；
（五）乱扔垃圾；
（六）在森林防火区和风景名胜区管理机构划定的禁火区内燃香、野炊、燃放孔明灯、烧纸、点烛、吸烟；
（七）攀折林木花草；
（八）打猎、捕捉野生动物；
（九）放生、引种干扰当地居民正常生产生活、危害他人生命财产安全或者危害生态系统的动、植物；
（十）向水体排放、倾倒未经处理或者处理后未达标的污水和其他污染物；
（十一）占道和在主要景点摆卖，擅自设置和张贴广告；
（十二）法律、法规禁止的其他行为。
-/

/- 第五项乱扔垃圾禁令。在罗浮山风景名胜区内禁止乱扔垃圾。 -/
def litteringProhibited (inScenicArea isLittering : Bool) : Bool :=
  inScenicArea && isLittering

theorem litteringProhibited_requires_inScenicArea (isLittering : Bool) : litteringProhibited false isLittering = false := rfl

example : litteringProhibited true true = true := rfl
example : litteringProhibited true false = false := rfl

end LocalLaw.«广东省».«惠州市».«惠州市罗浮山风景名胜区条例»
