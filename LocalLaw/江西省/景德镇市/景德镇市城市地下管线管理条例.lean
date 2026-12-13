import Std

/- 《景德镇市城市地下管线管理条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2021-04-13，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市城市地下管线管理条例»

/- 原文
第三十二条　禁止下列行为:
1.  擅自占压地下管线及其养护管理通道进行建设活动;
2.  损坏或者擅自占用、挪移、接驳地下管线;
（三）损坏或者擅自覆盖、涂改、拆除、移动地下管线的安全保护警示标志;
（四）堆放、排放易燃、易爆、有腐蚀性的物质影响地下管线安全;
（五）擅自向管沟、井室内倾倒垃圾、排放污水;
（六）其他危及地下管线安全、妨碍地下管线正常使用的行为。
-/

/- 第一项、第五项。按第一项识别擅自占压地下管线或其养护管理通道进行的建设活动，按第五项识别擅自向管沟或井室倾倒垃圾、排放污水。 -/
def prohibitedConstructionOrDisposal
    (constructionAuthorized disposalAuthorized construction
     occupiesPipeline occupiesMaintenancePassage inTrench inChamber
     dumpsGarbage dischargesSewage : Bool) : Bool :=
  (!constructionAuthorized && construction &&
    (occupiesPipeline || occupiesMaintenancePassage)) ||
  (!disposalAuthorized && (inTrench || inChamber) &&
    (dumpsGarbage || dischargesSewage))

theorem unauthorizedConstructionOrDisposal
    (construction occupiesPipeline occupiesMaintenancePassage inTrench
     inChamber dumpsGarbage dischargesSewage : Bool) :
    prohibitedConstructionOrDisposal false false construction occupiesPipeline
      occupiesMaintenancePassage inTrench inChamber dumpsGarbage dischargesSewage =
    ((construction && (occupiesPipeline || occupiesMaintenancePassage)) ||
      ((inTrench || inChamber) && (dumpsGarbage || dischargesSewage))) := by
  rfl

example : prohibitedConstructionOrDisposal
    false true true false true false false false false = true := by decide
example : prohibitedConstructionOrDisposal
    true false false false false false true false true = true := by decide
example : prohibitedConstructionOrDisposal
    true true true true false true false true false = false := by decide
example : prohibitedConstructionOrDisposal
    false false false true false false false false true = false := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市城市地下管线管理条例»
