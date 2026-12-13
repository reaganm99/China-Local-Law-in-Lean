import Std

/- 《阳泉市城市供水和节约用水管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2025-08-06，施行日 2025-08-06
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市城市供水和节约用水管理条例»

/- 原文
第十八条　城市公共供水水源输水管道及其附属设施两侧各十五米、城市配水管道及其附属设施两侧各五米、水源架空线路垂直地面两侧各五米为城市公共供水设施的安全保护范围。
在城市公共供水设施安全保护范围内，不得从事爆破、打井、采石、取土、挖掘、修建建（构）筑物等影响城市供水设施安全的活动。
因工程建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当依照程序报经规划行政主管部门和城市供水行政主管部门批准后实施。
-/

/- 第三款的工程变更审批。对工程建设确需进行的改装、拆除或者迁移，检查两部门是否均已批准。 -/
def supplyChangeApprovalsComplete (planningApproved waterApproved : Bool) : Bool :=
  planningApproved && waterApproved

theorem dualApprovalPasses : supplyChangeApprovalsComplete true true = true := by
  decide

example : supplyChangeApprovalsComplete true false = false := by decide
example : supplyChangeApprovalsComplete false true = false := by decide

/- 原文
第四十三条　本条例中有关专业用语的含义：
（一）二次供水，是指当民用建筑生活用水对水压、水量的要求超过城市公共供水或者自建设施供水管网能力时，通过储存、加压等设施经管道供给用水单位和个人或者自用的供水方式。
（二）二次供水设施，是指为二次供水设置的系统及附属设施，包括泵房、水池（箱）、水泵、阀门、电控设备、消毒设备、供水管道等。
-/

/- 第一项的二次供水定义。检查民用建筑生活用水需求超出管网能力、经相应设施处理并通过管道供给三个条件。 -/
def secondarySupply
    (domesticBuildingUse exceedsNetworkCapacity usesSupplyFacilities pipesDelivery : Bool) : Bool :=
  domesticBuildingUse && exceedsNetworkCapacity && usesSupplyFacilities && pipesDelivery

theorem capacityNotExceededExcludesSecondarySupply (facilities delivery : Bool) :
    secondarySupply true false facilities delivery = false := by
  rfl

example : secondarySupply true true true true = true := by decide
example : secondarySupply true true true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市城市供水和节约用水管理条例»
