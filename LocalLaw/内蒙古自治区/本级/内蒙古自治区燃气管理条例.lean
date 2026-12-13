import Std

/- 《内蒙古自治区燃气管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-03-29，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区燃气管理条例»

/- 原文
第二十一条　燃气经营者应当建立健全用户服务制度，规范服务行为，并遵守下列规定：
（一）与用户签订供用气合同，明确双方的权利与义务;
（二）建立健全用户服务信息系统，完善用户服务档案，依法处理、保护个人信息;
（三）对供应范围内的燃气用户进行技术指导和服务;
（四）经营燃气符合法律、法规和国家、自治区价格管理的有关规定;
（五）在业务受理场所公示业务流程、服务项目、服务承诺、作业标准、收费标准等内容，向社会公布服务受理及投诉电话;
（六）按照规定标准收取费用，并向燃气用户出具票据，不得有未受用户委托自行提供服务的收费行为;
（七）建立健全燃气用户安全用气检查制度，定期免费对用户的用气场所、燃气设施、燃气燃烧器具和安全用气进行安全检查，作好记录并建立完整的检查档案，管道燃气经营者对非居民用户的安全检查每六个月不得少于一次，对居民用户的安全检查每年不得少于一次;
（八）不得对用户投资建设的燃气工程指定设计单位或者施工单位，不得限定或者变相限定燃气用户购买本单位或者指定的燃气设备和相关产品，不得限定或者变相限定燃气用户委托本单位或者指定的安装单位安装燃气设备。
-/

/- 第六项服务收费。按规定标准收费并出具票据，自行提供的服务未经用户委托不得收费 -/
def serviceChargeMeetsListedRules
    (compliesWithStandard issuesReceipt selfProvided commissioned : Bool) : Bool :=
  compliesWithStandard && issuesReceipt && (!selfProvided || commissioned)

theorem uncommissionedServiceChargeFails (rate receipt : Bool) :
    serviceChargeMeetsListedRules rate receipt true false = false := by
  cases rate <;> cases receipt <;> decide

example : serviceChargeMeetsListedRules true true true true = true := by decide
example : serviceChargeMeetsListedRules true true true false = false := by decide

/- 原文
第二十八条　瓶装燃气经营者在气瓶充装、瓶装燃气经营过程中，应当遵守下列安全规定：
（一）按照国家标准和规定检验燃气气瓶，不得为过期未检验的气瓶、不合格气瓶和报废气瓶充装燃气;
（二）按照国家标准和规定充装燃气、抽取残液;
（三）对出站的燃气气瓶进行复检，复检合格的粘贴符合安全技术规范及国家标准规定的警示标签、充装标签，并发放安全使用说明。没有警示标签和充装标签或者标签不清晰、不规范的气瓶不得出站;
（四）置备满足供气需求的自有燃气气瓶，保证所充装的气瓶经营、运输、使用全过程可追溯，对超过使用期的气瓶进行回收并按照相关规定处理，不得擅自为非自有气瓶充装燃气;
（五）充装符合国家安全标准的燃气，不得在民用液化石油气中掺入二甲醚或者擅自加入其他危险化学品;
（六）不得从燃气槽车直接向燃气气瓶充装燃气、向其他燃气槽车倒气或者使用气瓶相互倒灌燃气;
（七）不得销售未经许可的充装单位充装的瓶装燃气或者充装单位擅自为非自有燃气气瓶充装的瓶装燃气;
（八）不得冒用其他企业名称或者标识从事瓶装燃气经营、服务活动;
（九）不得向未取得燃气经营许可证的单位或者个人提供用于经营的瓶装燃气;
（十）不得向地下室、半地下室或者高层民用建筑供应瓶装燃气，不得使用电梯运输瓶装燃气;
（十一）法律、法规的其他规定。
-/

/- 第八项经营及服务标识。瓶装燃气经营者从事经营或服务时，不得冒用其他企业的名称或标识 -/
def bottledGasIdentityMisuseProhibited
    (bottledGasOperator conductingBusiness providingService misusesName misusesMark : Bool) :
    Bool :=
  bottledGasOperator && (conductingBusiness || providingService) && (misusesName || misusesMark)

theorem misusedMarkInServiceIsProhibited (conductingBusiness : Bool) :
    bottledGasIdentityMisuseProhibited true conductingBusiness true false true = true := by
  cases conductingBusiness <;> decide

example : bottledGasIdentityMisuseProhibited true true false true false = true := by decide
example : bottledGasIdentityMisuseProhibited true false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区燃气管理条例»
