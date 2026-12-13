import Std

/- 《毕节市物业管理条例》
毕节市人民代表大会常务委员会 · 索引公布日 2024-11-20，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市物业管理条例»

/- 原文
第十五条　依法取得建筑物专有部分所有权的人为业主。
基于与建设单位之间的商品房买卖民事法律行为，已经合法占有建筑物专有部分，但尚未依法办理所有权登记的人，在物业管理活动中享有业主权利，承担业主义务。
-/

/- 物业管理中的业主资格。区分依法取得专有部分所有权与基于商品房买卖合法占有但未登记的路径 -/
def treatedAsOwnerInManagement
    (lawfulExclusiveOwnership saleWithDeveloper lawfulPossession registered : Bool) : Bool :=
  lawfulExclusiveOwnership || (saleWithDeveloper && lawfulPossession && !registered)

theorem lawful_buyer_has_owner_rights_and_duties :
    treatedAsOwnerInManagement false true true false = true := rfl

example : treatedAsOwnerInManagement true false false true = true := rfl
example : treatedAsOwnerInManagement false true false false = false := rfl

/- 原文
第二十八条　物业服务人应当在物业管理区域内采取动态巡查、安装监控设备、设置警示标识等安全保障措施，防止从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害。
-/

/- 物业管理区域内警示标识。将物业服务人在物业管理区域内设置警示标识表达为本条列举的措施之一 -/
def hasListedWarningSignMeasure
    (isPropertyServiceProvider withinManagementArea warningSignInstalled : Bool) : Bool :=
  isPropertyServiceProvider && withinManagementArea && warningSignInstalled

theorem property_manager_signage_is_listed_measure :
    hasListedWarningSignMeasure true true true = true := rfl

example : hasListedWarningSignMeasure true true true = true := rfl
example : hasListedWarningSignMeasure true false true = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市物业管理条例»
