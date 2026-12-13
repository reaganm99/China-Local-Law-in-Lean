import Std

/- 《大同市河道管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
-/

namespace LocalLaw.«山西省».«大同市».«大同市河道管理条例»

/- 原文
第十四条　在河道管理范围内，禁止从事下列活动：
（一）修建厂房、仓库、工业与民用建筑；
（二）修建阻水围堤、阻水道路、阻水渠道；
（三）种植高秆农作物、芦苇和树木（堤防防护林除外）；
（四）存放物料和弃置矿渣、煤灰、泥土、垃圾等阻碍行洪的物体；
（五）烧制土焦、加工预制构件和开展集市贸易活动；
（六）打井、挖窖和葬坟；
（七）其他从事影响河势稳定、危害河岸堤防安全和妨碍河道行洪的活动。
-/

/- 第三项种植。在河道管理范围内禁止种植高秆农作物、芦苇和树木，树木一项排除堤防防护林 -/
def plantingProhibited (inManagedArea tallCrops reeds trees leveeShelterbelt : Bool) : Bool :=
  inManagedArea && (tallCrops || reeds || (trees && !leveeShelterbelt))

theorem listed_crop_or_reed_prohibited_in_managed_area
    (crops reeds trees shelterbelt : Bool) (listed : (crops || reeds) = true) :
    plantingProhibited true crops reeds trees shelterbelt = true := by
  simp [plantingProhibited, listed]

example : plantingProhibited true false false true false = true := by decide
example : plantingProhibited true false false true true = false := by decide
example : plantingProhibited false true false false false = false := by decide

/- 原文
第二十二条　水行政主管部门收取的河道工程维护管理费和采砂、采矿管理费等费用，用于河道堤防工程的建设、管理、维修和设施的更新改造。结余资金可以连年结转使用，任何部门不得截取或者挪用。
-/

/- 费用用途和结余资金。所收费用用于河道堤防工程建设、管理、维修和设施更新改造，结余资金可以连年结转，任何部门不得截取或者挪用 -/
def balanceCarryoverAllowed (hasBalance intercepted diverted : Bool) : Bool :=
  hasBalance && !intercepted && !diverted

theorem balance_carryover_does_not_permit_diversion (hasBalance intercepted : Bool) :
    balanceCarryoverAllowed hasBalance intercepted true = false := by
  simp [balanceCarryoverAllowed]

example : balanceCarryoverAllowed true false false = true := by decide
example : balanceCarryoverAllowed true true false = false := by decide
example : balanceCarryoverAllowed false false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市河道管理条例»
