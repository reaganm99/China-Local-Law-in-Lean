import Std

/- 《曲靖市会泽历史文化名城保护条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2019-03-27，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市会泽历史文化名城保护条例»

/- 原文
第十三条　名城保护范围由核心保护区、建设控制区、风貌协调区构成，具体区域由会泽县人民政府根据国务院批准的名城保护规划划定并公布。
-/

/- 名城保护范围的划定公布。会泽县人民政府根据国务院批准的名城保护规划划定并公布具体区域。 -/
def meetsDesignationProcedure
    (byHuizeGovernment basedOnApprovedPlan published : Bool) : Bool :=
  byHuizeGovernment && basedOnApprovedPlan && published

theorem approvedPlanRequired (published : Bool) :
    meetsDesignationProcedure true false published = false := by
  cases published <;> decide

example : meetsDesignationProcedure true true true = true := by decide
example : meetsDesignationProcedure true true false = false := by decide

/- 原文
第十五条　名城保护重点：历史城区东至翠屏直街，南至金钟山顶，西至大佛寺牛家祠堂，北至通宝路，总面积2.51平方千米；白雾名村东至沙坝口铁塔，南至白雾村田园机耕路，西至马家沙沟，北至后公共路上延20米，面积0.53平方千米。
-/

/- 重点保护区域面积。历史城区面积为二点五一平方千米，白雾名村面积为零点五三平方千米。 -/
inductive KeyProtectionArea where
  | historicCity | BaiwuVillage

def keyAreaSquareMeters : KeyProtectionArea → Nat
  | .historicCity => 2510000
  | .BaiwuVillage => 530000

theorem historicCityAreaGreater :
    keyAreaSquareMeters .BaiwuVillage < keyAreaSquareMeters .historicCity := by decide

example : keyAreaSquareMeters .BaiwuVillage = 530000 := by decide
example : keyAreaSquareMeters .historicCity ≠ 530000 := by decide

/- 原文
第二十三条　会泽县人民政府公安机关交通管理部门可以根据道路和交通流量的具体情况对进入核心保护区内的机动车、非机动车、行人采取疏导、限制通行、禁止通行等措施。
-/

/- 核心保护区通行管理权限。由会泽县公安机关交通管理部门对进入核心保护区的交通参与者依道路和交通流量具体情况采取措施。 -/
def withinTrafficManagementAuthority (countyTrafficDepartment enteringCoreZone basedOnRoadAndTraffic : Bool) : Bool := countyTrafficDepartment && enteringCoreZone && basedOnRoadAndTraffic

theorem coreZoneEntryRequired (basedOnRoadAndTraffic : Bool) : withinTrafficManagementAuthority true false basedOnRoadAndTraffic = false := by
  cases basedOnRoadAndTraffic <;> decide

example : withinTrafficManagementAuthority true true true = true := by decide
example : withinTrafficManagementAuthority false true true = false := by decide

/- 原文
第二十七条　鼓励、支持单位、个人和其他组织依法取得历史建筑的所有权或者使用权，依法开展以旅游业、铜商文化产业、传统手工业、特色商贸业等为主的经营活动。
-/

/- 历史建筑合法权利。鼓励支持依法取得历史建筑所有权或使用权的单位、个人、其他组织依法经营。 -/
def eligibleForBusinessEncouragement (lawfulOwnership lawfulUseRight lawfulBusiness : Bool) : Bool := (lawfulOwnership || lawfulUseRight) && lawfulBusiness

theorem lawfulUseRightSufficesForRights (lawfulOwnership : Bool) : eligibleForBusinessEncouragement lawfulOwnership true true = true := by
  cases lawfulOwnership <;> decide

example : eligibleForBusinessEncouragement true false true = true := by decide
example : eligibleForBusinessEncouragement true true false = false := by decide

/- 原文
第三十八条　本条例下列用语含义：
历史建筑，是指经会泽县人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
传统民居，是指会泽县历史城区、白雾村内各个历史时期建成，体现会泽传统风貌，反映会泽传统建造技艺、社会伦理和审美观念等文化要素的民用建筑物，已被列为文物保护单位、尚未核定公布为文物保护单位的不可移动文物、古建筑的除外。
历史街巷，是指会泽县历史城区、白雾村内存有较多文物古迹或者成片的传统民居，能够完整、真实的体现会泽传统街巷特色，并具有一定规模的地段。
-/

/- 历史建筑定义。历史建筑须为县政府确定公布的具有保护价值、反映历史风貌和地方特色的建筑物或构筑物，并符合两项文物排除条件。 -/
def qualifiesAsHistoricBuilding
    (builtStructure announcedByCounty hasConservationValue reflectsHistoricStyle
      reflectsLocalCharacter protectedRelicUnit registeredImmovableRelic : Bool) : Bool :=
  !protectedRelicUnit && !registeredImmovableRelic && builtStructure &&
    announcedByCounty && hasConservationValue && reflectsHistoricStyle && reflectsLocalCharacter

theorem protectedRelicUnitExcluded (built announced valuable historic localCharacter registered : Bool) :
    qualifiesAsHistoricBuilding built announced valuable historic localCharacter true registered = false := by
  rfl

example : qualifiesAsHistoricBuilding true true true true true false false = true := by decide
example : qualifiesAsHistoricBuilding true true true true true false true = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市会泽历史文化名城保护条例»
