import Std

/- 《萍乡市燃气管理条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2020-05-26，施行日 2020-05-26
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市燃气管理条例»

/- 原文
第十七条　燃气经营者应当遵守下列规定：
1.  建立并实施安全管理制度；
2.  建立健全燃气用户服务档案，对燃气用户的燃气设施定期进行安全检查，按照国家有关燃气服务标准向用户提供服务，在服务营业场所公告业务流程、服务承诺、服务项目、收费标准和服务热线等信息;
3.  建立健全燃气质量检测制度，供气质量符合国家标准;
4.  不得倒卖、抵押、出租、出借、转让、涂改燃气经营许可证;
5.  不得向未取得燃气经营许可证的经营者提供用于经营的燃气;
6.  不得强制用户购买其指定的产品或者接受其提供的服务;
7.  法律、法规作出的其他规定。
-/

/- 服务与许可管理。燃气经营者维护用户服务档案，公开服务信息，为用户按服务标准提供服务，并不得强制购买产品或接受服务。 -/
def operatorServiceCompliance
    (keepsRecords meetsStandards postsInformation forcesProduct forcesService : Bool) : Bool :=
  keepsRecords && meetsStandards && postsInformation && !forcesProduct && !forcesService

theorem forcedServiceViolatesOperatorDuty :
    operatorServiceCompliance true true true false true = false := by decide

example : operatorServiceCompliance true true true false false = true := by decide
example : operatorServiceCompliance true true false false false = false := by decide

/- 原文
第十九条　瓶装液化石油气经营者除遵守本条例第十七条规定外，还应当遵守下列规定：
1.  建立气瓶管理台账制度，对自有气瓶应当设置权属单位标记，对进出站气瓶实行登记管理;
2.  液化石油气充装重量符合国家标准，实行残液计量和退还制度；
3.  做好气瓶充装前的检查，按照安全操作规程进行充装，并做好充装记录；不得为未经检验或者检验不合格的气瓶充气；
4.  负责气瓶的维护、保养，并按照国家规定将气瓶送检验机构进行检验；
5.  不得在不具备安全条件的场所储存燃气；
6.  不得超过供应站等级规定的容积存放瓶装燃气;
7.  配有符合规定的送气车辆和经培训合格的送气人员；
8.  不得超出经营许可规定的范围经营；
9.  不得销售违反国家有关气瓶安全监察规定充装的瓶装燃气。
-/

/- 瓶装液化石油气经营范围。瓶装液化石油气经营者还须在经营许可规定的范围内经营。 -/
def licenseScopeCompliance (meetsArticle17 exceedsPermission : Bool) : Bool :=
  meetsArticle17 && !exceedsPermission

theorem licenseScopeRequiredInAddition :
    licenseScopeCompliance true true = false := by decide

example : licenseScopeCompliance true false = true := by decide
example : licenseScopeCompliance false false = false := by decide

/- 原文
第二十一条　车用燃气经营者除遵守本条例第十七条规定外，还应当遵守下列规定：
1.  制定安全操作规程，指导用户遵守安全规定；
2.  气瓶车或者槽车应当在划定的固定车位内停放，不得超过固定车位核定的容量;
3.  定期检验燃气泄漏报警系统，不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业;
4.  不得向无压力容器使用证或者与压力容器使用证登记信息不一致的汽车储气瓶(罐)加气;
5.  不得向机动车储气瓶以外的其他气瓶或者装置加气。
-/

/- 车用燃气经营者的证件核对。车用燃气经营者不得向没有压力容器使用证或与证件登记信息不符的汽车储气瓶加气。 -/
def vehicleCylinderRefuelingBarred (hasUseCertificate registrationMatches : Bool) : Bool :=
  !hasUseCertificate || !registrationMatches

theorem mismatchedRegistrationBarsRefueling :
    vehicleCylinderRefuelingBarred true false = true := by decide

example : vehicleCylinderRefuelingBarred false true = true := by decide
example : vehicleCylinderRefuelingBarred true true = false := by decide

/- 原文
第二十三条　管道燃气设施的维修费用按照下列规定承担：
1.  居民用户：以计量表的表前阀为界，表前阀前（含表前阀）的由燃气经营者承担，表前阀后的由用户承担；
2.  非居民用户：中压管道供气用户以城市燃气中压管道支线阀门为界，自燃气供应厂（站）至支线阀门以前的（含支线阀门）由燃气经营者承担，支线阀门以后的（含调压室、调压器）由用户承担；低压管道供气用户以围墙或者建筑物外缘为界，围墙或者建筑物以内的由用户承担。
-/

/- 管道燃气设施维修费用。居民及中压非居民用户的界阀及其上游由经营者承担、下游由用户承担；低压非居民用户承担围墙或建筑物以内部分。 -/
inductive RepairParty where
  | operator | user
  deriving DecidableEq

inductive RepairLocation where
  | upstream | valve | downstream | inside | outside

inductive SupplyType where
  | residential | nonResidentialMedium | nonResidentialLow

def repairPayer (supply : SupplyType) (location : RepairLocation) : Option RepairParty :=
  match supply, location with
  | .nonResidentialLow, .inside => some .user
  | .nonResidentialLow, _ => none
  | _, .upstream | _, .valve => some .operator
  | _, .downstream => some .user
  | _, _ => none

theorem mediumPressureBranchValveOperatorPays :
    repairPayer .nonResidentialMedium .valve = some .operator := by decide

example : repairPayer .residential .downstream = some .user := by decide
example : repairPayer .nonResidentialLow .inside = some .user := by decide
example : repairPayer .nonResidentialLow .outside = none := by decide

/- 原文
第二十五条　燃气用户应当遵守法律、法规的规定和安全用气规则，不得有下列行为：
1.  初装管道燃气用户未经燃气经营者验收合格自行开通点火；
2.  使用不合格或者使用年限已届满的燃气燃烧器具、连接管等；
3.  将安装有燃气设施的场所改为卧室、浴室等违反安全用气规定的场所；
4.  在同一室内同时使用其他燃料；
5.  将管道燃气设施砌入墙体或者采取可能影响管道燃气设施安全的其他方式遮盖、隐蔽管道燃气设施；
6.  加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、权属标志、钢印、漆色；
7.  排放气瓶内燃气、残液；
8.  改变燃气用途或者转供燃气；
9.  擅自安装、改装、拆除户内燃气设施和燃气计量装置；
10. 使用明火检查泄漏。
非居民用户应当遵守燃气安全管理制度，操作人员、管理人员应当接受安全生产教育和培训。
-/

/- 燃气用途及转供限制。燃气用户不得改变燃气用途或者转供燃气。 -/
def prohibitedGasUseChange (changesPurpose resupplies : Bool) : Bool :=
  changesPurpose || resupplies

theorem resupplyProhibited : prohibitedGasUseChange false true = true := by decide

example : prohibitedGasUseChange true false = true := by decide
example : prohibitedGasUseChange false false = false := by decide

/- 原文
第三十二条　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
（一）建设占压地下燃气管道的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）其他危及燃气设施安全的活动。
-/

/- 保护范围内的种植限制。在燃气设施保护范围内禁止种植深根植物。 -/
def deepRootPlantingProhibited (insideProtectionArea plantingDeepRoots : Bool) : Bool :=
  insideProtectionArea && plantingDeepRoots

theorem deepRootPlantingInProtectionAreaProhibited :
    deepRootPlantingProhibited true true = true := by decide

example : deepRootPlantingProhibited true false = false := by decide
example : deepRootPlantingProhibited false true = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市燃气管理条例»
