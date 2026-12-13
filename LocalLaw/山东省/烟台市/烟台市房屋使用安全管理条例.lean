import Std

/- 《烟台市房屋使用安全管理条例》
烟台市人民代表大会常务委员会 · 索引公布日 2022-12-21，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市房屋使用安全管理条例»

/- 原文
第十五条　使用建筑幕墙的房屋，房屋使用安全责任人应当加强对建筑幕墙的安全检查和维修、养护，发现建筑幕墙存在破损、脱落等安全隐患的，应当及时设置明显的警示标志，并采取相应防护措施。
-/

/- 建筑幕墙发现安全隐患后的责任。发现隐患后须及时设置明显警示标志并采取相应防护措施 -/
def meetsCurtainWallResponse (hazard timelyVisibleWarning protectiveMeasures : Bool) : Bool :=
  !hazard || (timelyVisibleWarning && protectiveMeasures)

theorem warningAloneInsufficient : meetsCurtainWallResponse true true false = false := rfl

example : meetsCurtainWallResponse true true true = true := rfl
example : meetsCurtainWallResponse true false true = false := rfl

/- 原文
第三十条　经鉴定属于停止使用、整体拆除的危险房屋不得用于居住或者作为生产经营场所。
-/

/- 危险房屋的使用限制。鉴定为停止使用或整体拆除的危险房屋禁止用于居住或生产经营 -/
def triggersDangerousBuildingBan (stopUse demolish residence business : Bool) : Bool :=
  (stopUse || demolish) && (residence || business)

theorem demolitionBusinessProhibited :
    triggersDangerousBuildingBan false true false true = true := rfl

example : triggersDangerousBuildingBan true false true false = true := rfl
example : triggersDangerousBuildingBan false false true true = false := rfl

end LocalLaw.«山东省».«烟台市».«烟台市房屋使用安全管理条例»
