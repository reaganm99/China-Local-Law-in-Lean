import Std

/- 《淮南市舜耕山风景区管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2024-01-11，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市舜耕山风景区管理条例»

/- 原文
第二条　舜耕山风景区（以下简称风景区）的范围，东以大通区九龙岗镇的小东山为界，西以谢家集区望峰岗镇的小火山为界，南北以沿山路为界；具体范围由市人民政府批准的风景区规划确定。
-/

/- 具体边界的确定依据。市政府批准的风景区规划用于确定具体范围 -/
def setsDetailedBoundary (isScenicPlan cityApproved : Bool) : Bool :=
  isScenicPlan && cityApproved

theorem setsDetailedBoundaryAccepts : setsDetailedBoundary true true = true := by decide

example : setsDetailedBoundary true true = true := by decide
example : setsDetailedBoundary true false = false := by decide

/- 原文
第十条　风景区内集体所有的林地由所在地人民政府和村（居）民委员会按照林长制职责，做好植树绿化、林业有害生物防治和环境保护等工作，保护林木植被和野生动物的生长、栖息环境，履行防火安全责任。
-/

/- 集体林地的绿化和环境保护。景区内集体所有林地触发所在地人民政府和村居委会的相关职责 -/
def localGreeningDuty (inArea collectiveForest localAuthority : Bool) : Bool :=
  inArea && collectiveForest && localAuthority

theorem localGreeningDutyAccepts : localGreeningDuty true true true = true := by decide

example : localGreeningDuty true true true = true := by decide
example : localGreeningDuty true false true = false := by decide

/- 原文
第十九条　禁止在风景区内从事下列活动：
（一）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（二）违法捕捞、开垦、烧荒、开矿、采石、挖砂取土等；
（三）非法猎捕野生动物，影响生态环境的放牧、养殖；
（四）野炊，烧纸点烛，燃放烟花爆竹、孔明灯等；
（五）随意倾倒、抛洒或者堆放生活垃圾、建筑垃圾；
（六）破坏景观设施、市政基础设施和公用服务设施；
（七）擅自采挖花草、林木、种籽和药材；
（八）在景物或者设施上刻划、涂污；
（九）在禁止区域游泳、垂钓、攀爬；
（十）携带犬只进入禁止区域；
（十一）在统一布局的经营服务网点以外从事经营活动；
（十二）其他破坏风景区资源和环境的行为。
-/

/- 景区内垃圾、景物和经营网点管理。景区内随意弃置生活或建筑垃圾、在景物设施上刻划涂污或在统一布局网点之外经营，落入对应的禁止事项 -/
def listedParkProhibition (inArea improperWaste defacement tradingOutsideSites : Bool) : Bool :=
  inArea && (improperWaste || defacement || tradingOutsideSites)

theorem listedParkProhibitionAccepts : listedParkProhibition true false false true = true := by decide

example : listedParkProhibition true false false true = true := by decide
example : listedParkProhibition true false false false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市舜耕山风景区管理条例»
