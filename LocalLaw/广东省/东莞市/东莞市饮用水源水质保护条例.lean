import Std

/- 《东莞市饮用水源水质保护条例》
东莞市人民代表大会常务委员会 · 索引公布日 2022-08-29，施行日 2022-08-29
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市饮用水源水质保护条例»

/- 原文
第十四条　饮用水源所在地镇人民政府（街道办事处）负责辖区内的水污染防治和饮用水源水质保护工作。
-/

/- 饮用水源所在地镇人民政府和街道办事处。按水源所在地和事项是否在辖区内确定属地负责机关。 -/
def localSourceProtectionRule (town street sourceLocated matterInJurisdiction : Bool) : Bool :=
  (town || street) && sourceLocated && matterInJurisdiction

theorem localSourceProtection : localSourceProtectionRule true false true true = true := by
  decide

example : localSourceProtectionRule false true true true = true := by decide
example : localSourceProtectionRule true false true false = false := by decide

/- 原文
第十九条　饮用水源一级保护区内的水质，适用国家《地表水环境质量标准》Ⅱ类标准；饮用水源二级保护区内的水质，适用国家《地表水环境质量标准》Ⅲ类标准。
-/

/- 饮用水源一级和二级保护区。一级适用国家地表水环境质量Ⅱ类标准，二级适用Ⅲ类标准。 -/
def sourceZoneStandardRule (zone waterClass : Nat) : Bool :=
  (zone == 1 && waterClass == 2) || (zone == 2 && waterClass == 3)

theorem sourceZoneStandard : sourceZoneStandardRule 1 2 = true := by
  decide

example : sourceZoneStandardRule 2 3 = true := by decide
example : sourceZoneStandardRule 2 2 = false := by decide

/- 原文
第二十二条　饮用水源所在地镇人民政府（街道办事处）应当在辖区内的饮用水源保护区边界设置明确的地理界标、明显的警示标志，在饮用水源一级保护区人类活动频繁区域设置隔离防护措施，在取水口周围安装监控设备，防止人为活动对饮用水源水质造成影响。
禁止任何单位和个人拆除、覆盖、擅自移动、涂改和损坏饮用水源保护区地理界标、警示标志、隔离防护措施或者监控设备。
-/

/- 饮用水源保护区边界的地理界标和警示标志。属地镇街须同时设置明确的地理界标和明显的警示标志。 -/
def sourceBoundarySignsRule (atProtectedBoundary clearMarker visibleWarning : Bool) : Bool :=
  !atProtectedBoundary || (clearMarker && visibleWarning)

theorem sourceBoundarySigns : sourceBoundarySignsRule true true false = false := by
  decide

example : sourceBoundarySignsRule true true true = true := by decide
example : sourceBoundarySignsRule true false true = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市饮用水源水质保护条例»
