import Std

/- 《中山市供水用水条例》
中山市人民代表大会常务委员会 · 索引公布日 2016-12-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
-/

namespace LocalLaw.«广东省».«中山市».«中山市供水用水条例»

/- 原文
第二十二条　住宅二次供水设施移交的范围包括居民家庭水表前与二次供水相关的全部设施、结构设备竣工图、地下管网竣工图、设备的安装使用维护资料以及相关产品的有效证件。
-/

/- 住宅二次供水设施移交中的实物范围。居民家庭水表前且与二次供水相关的设施属于移交范围。 -/
def facilityInTransferScope (beforeHouseholdMeter servesSecondarySupply : Bool) : Bool :=
  beforeHouseholdMeter && servesSecondarySupply

theorem upstreamSecondarySupplyFacilityTransferred :
    facilityInTransferScope true true = true := by decide

example : facilityInTransferScope true true = true := by decide
example : facilityInTransferScope false true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市供水用水条例»
