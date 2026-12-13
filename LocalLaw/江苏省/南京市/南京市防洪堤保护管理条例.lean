import Std

/- 《南京市防洪堤保护管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
-/

namespace LocalLaw.«江苏省».«南京市».«南京市防洪堤保护管理条例»

/- 原文
第六条　本市防洪堤的分级管理职责划分如下：
（一）长江（南京段）、马汊河、秦淮新河及秦淮河（东山大桥以下河段）的防洪堤由市水行政主管部门管理。
（二）滁河、朱家山河、岳子河、水阳江、石臼湖、固城湖、溧水河、句容河、秦淮河（东山大桥以上河段）和中型水库的防洪堤由市水行政主管部门负责监督管理，其日常维护管理由市水行政主管部门委托所在区域的区水行政主管部门实施。
（三）其他河道和小型水库的防洪堤由所在区域的区水行政主管部门管理。
-/

/- 防洪堤分级管理中的市级监督和区级受托日常维护。第二项列举的河段、湖泊和中型水库实行市级监督管理，其日常维护由市级委托所在区实施。 -/
inductive DelegatedEmbankmentWater
  | chuRiver | zhujiashanRiver | yueziRiver | shuiyangRiver
  | shijiuLake | guchengLake | lishuiRiver | jurongRiver
  | qinhuaiAboveDongshanBridge | mediumReservoir

inductive EmbankmentWaterGroup
  | cityManaged
  | listedForDelegation (water : DelegatedEmbankmentWater)
  | districtManaged

inductive EmbankmentAdministration
  | cityManagement
  | citySupervisionAndDistrictDelegatedMaintenance
  | districtManagement
  deriving DecidableEq

def embankmentAdministration : EmbankmentWaterGroup → EmbankmentAdministration
  | .cityManaged => .cityManagement
  | .listedForDelegation _ => .citySupervisionAndDistrictDelegatedMaintenance
  | .districtManaged => .districtManagement

theorem listedEmbankmentsHaveDelegatedMaintenance (water : DelegatedEmbankmentWater) :
    embankmentAdministration (.listedForDelegation water) =
      .citySupervisionAndDistrictDelegatedMaintenance := rfl

example : embankmentAdministration (.listedForDelegation .mediumReservoir) =
    .citySupervisionAndDistrictDelegatedMaintenance := rfl

example : embankmentAdministration .districtManaged ≠
    .citySupervisionAndDistrictDelegatedMaintenance := by decide

/- 原文
第十二条　防洪堤管理范围内土地的确权发证工作由土地行政主管部门依法进行。
防洪堤管理范围内属于国家所有的土地，由水利工程管理机构依法进行使用和管理。其中，已经市、区人民政府批准，由其他单位或者个人使用的，可继续由原单位或者个人使用。属于集体所有的土地，其所有权和使用权不变。凡以上所有从事生产经营的单位和个人，必须服从水利工程管理机构的安全监督，不得进行损害防洪堤的任何活动。
-/

/- 防洪堤管理范围内国有土地既有使用的延续例外。在管理范围内，国有土地一般由水利工程管理机构依法使用和管理，曾经市或区人民政府批准由其他单位或者个人使用的，可由原使用者继续使用。 -/
def existingStateLandUseMayContinueWithinEmbankmentArea
    (approvedByCity approvedByDistrict : Bool) : Bool :=
  approvedByCity || approvedByDistrict

theorem eitherGovernmentApprovalSuffices (city district : Bool)
    (approval : city = true ∨ district = true) :
    existingStateLandUseMayContinueWithinEmbankmentArea city district = true := by
  rcases approval with cityApproval | districtApproval
  · simp [existingStateLandUseMayContinueWithinEmbankmentArea, cityApproval]
  · simp [existingStateLandUseMayContinueWithinEmbankmentArea, districtApproval]

example : existingStateLandUseMayContinueWithinEmbankmentArea false true = true := rfl

example : existingStateLandUseMayContinueWithinEmbankmentArea false false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市防洪堤保护管理条例»


/- 《南京市防洪堤保护管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
-/

namespace LocalLaw.«江苏省».«南京市».«南京市防洪堤保护管理条例».Extra15

/- 原文
第十五条　在防洪堤保护范围内，不得从事爆破、打井、钻探、开采、取土、挖筑鱼塘等危及防洪堤安全的活动。
-/

/- 区域和行政禁令。防洪堤保护范围内禁止法定危及堤坝安全活动。 -/
def leveeProtectionBan15 (inLeveeProtectionArea hazardousToLevee listedActivity : Bool) : Bool := inLeveeProtectionArea && hazardousToLevee && listedActivity
theorem leveeProtectionBan15Positive : leveeProtectionBan15 true true true = true := rfl
example : leveeProtectionBan15 true true true = true := rfl
example : leveeProtectionBan15 false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市防洪堤保护管理条例».Extra15
