import Std

/- 《大同市气象设施和探测环境保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
-/

namespace LocalLaw.«山西省».«大同市».«大同市气象设施和探测环境保护条例»

/- 原文
第十二条　禁止实施下列危害气象设施的行为：
（一）侵占、损毁、擅自移动气象设施或者侵占气象设施用地；
（二）在气象设施周边进行危及气象设施安全的爆破、钻探、采石、挖砂、取土等活动；
（三）挤占、干扰依法设立的气象无线电台（站）、频率；
（四）设置影响大型气象专用技术装备使用功能的干扰源；
（五）法律、行政法规和国务院气象主管机构规定的其他危害气象设施的行为。
-/

/- 第一项的气象设施及用地保护。将侵占设施、损毁设施、未经授权移动设施或侵占设施用地列为本项所禁行为 -/
def prohibitedUnderItemOne (occupiesFacility damagesFacility
    movesWithoutAuthorization occupiesFacilityLand : Bool) : Bool :=
  occupiesFacility || damagesFacility || movesWithoutAuthorization || occupiesFacilityLand

theorem landOccupationTriggersProhibition (occupation damage unauthorizedMove : Bool) :
    prohibitedUnderItemOne occupation damage unauthorizedMove true = true := by
  simp [prohibitedUnderItemOne]

example : prohibitedUnderItemOne false false true false = true := by decide
example : prohibitedUnderItemOne false false false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市气象设施和探测环境保护条例»
