import Std

/- 《济南市城市轨道交通条例》
济南市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
-/

namespace LocalLaw.«山东省».«济南市».«济南市城市轨道交通条例»

/- 原文
第二十九条　除下列工程外，特别保护区内不得进行其他建设活动：
（一）市政公用、交通、绿化、环境卫生、人民防空、水利等公共设施的新建、改建、扩建或者拆除工程，及其应急抢修建设；
（二）特别保护区划定前已经取得规划许可的建设工程及已有的建（构）筑物的改建、扩建或者拆除工程；
（三）与城市轨道交通相关的工程建设。
-/

/- 全文。特殊保护区禁止其余建设，公共设施工程、已有许可或建筑改扩拆及轨道相关工程除外。 -/
def railSpecialZoneBan29 (specialZone construction publicFacilitiesOrEmergency priorPermitOrExistingModification railProject : Bool) : Bool := specialZone && construction && !(publicFacilitiesOrEmergency || priorPermitOrExistingModification || railProject)
theorem railSpecialZoneBan29Positive : railSpecialZoneBan29 true true false false false = true := rfl
example : railSpecialZoneBan29 true true false false false = true := rfl
example : railSpecialZoneBan29 true true false false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市城市轨道交通条例»
