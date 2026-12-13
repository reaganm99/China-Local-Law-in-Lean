import Std

/- 《温州市销售燃放烟花爆竹管理规定》
温州市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
-/

namespace LocalLaw.«浙江省».«温州市».«温州市销售燃放烟花爆竹管理规定»

/- 原文
第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处非法销售和经营性储存烟花爆竹等行为。
公安机关负责烟花爆竹的公共安全管理，依法查处非法燃放和非经营性储存烟花爆竹等行为。
-/

/- 部门职责分工。区分两类非法行为以及经营性与非经营性储存对应的查处机关 -/
inductive EnforcementMatter where
  | illegalSale | illegalSettingOff | storage (commercial : Bool)

inductive EnforcementAuthority where
  | emergencyManagement | publicSecurity
  deriving DecidableEq

def enforcementAuthority : EnforcementMatter → EnforcementAuthority
  | .illegalSale | .storage true => .emergencyManagement
  | .illegalSettingOff | .storage false => .publicSecurity

theorem storageAuthoritiesDiffer (commercial : Bool) :
    enforcementAuthority (.storage commercial) ≠
      enforcementAuthority (.storage (!commercial)) := by
  cases commercial <;> decide

example : enforcementAuthority .illegalSale = .emergencyManagement := by decide
example : enforcementAuthority .illegalSettingOff ≠ .emergencyManagement := by decide

/- 原文
第五条　本市下列区域（地点）禁止销售、燃放烟花爆竹：
（一）鹿城区、龙湾区、瓯海区行政区域；
（二）洞头区所辖洞头岛、霓屿岛、状元岙岛、大门岛、小门岛，灵昆街道、昆鹏街道；
（三）乐清市、瑞安市、龙港市城市建成区，永嘉县、文成县、平阳县、泰顺县、苍南县人民政府所在地镇（街道）建成区，具体范围由相关县（市）人民政府确定并向社会公布；
（四）市、县（市、区）人民政府确定并公布的其他区域（地点）。
因重大传统节日、重要民俗活动、重大公共活动需要在本条第一款所列区域（地点）内销售、燃放烟花爆竹的，市、县（市、区）人民政府可以确定销售、燃放的具体情形、时间、区域（地点）以及烟花爆竹的产品类别、产品级别、规格和数量，并向社会公布。
-/

/- 第一款第三项的行政公布。相关县或县级市人民政府应确定具体范围，并向社会公布 -/
def boundaryPublicationComplete (boundaryDetermined publiclyAnnounced : Bool) : Bool :=
  boundaryDetermined && publiclyAnnounced

theorem boundaryPublicationRequiresBoth (boundaryDetermined publiclyAnnounced : Bool) :
    boundaryPublicationComplete boundaryDetermined publiclyAnnounced = true ↔
      boundaryDetermined = true ∧ publiclyAnnounced = true := by
  cases boundaryDetermined <;> cases publiclyAnnounced <;> decide

example : boundaryPublicationComplete true true = true := by decide
example : boundaryPublicationComplete true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市销售燃放烟花爆竹管理规定»


/- 《温州市销售燃放烟花爆竹管理规定》
温州市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
-/

namespace LocalLaw.«浙江省».«温州市».«温州市销售燃放烟花爆竹管理规定».Extra6

/- 原文
第六条　任何单位和个人不得在禁止销售、燃放烟花爆竹区域（地点）储存烟花爆竹制品，但是根据本规定第五条第二款销售、燃放而临时储存的除外。
在允许燃放烟花爆竹区域（地点），除烟花爆竹经营者和大型焰火燃放活动的组织者外，任何单位和个人储存烟花爆竹制品不得超过三十千克。
在允许销售烟花爆竹地点从事烟花爆竹零售的经营者储存烟花爆竹制品不得超过许可证载明的限制量。
-/

/- 零售经营者许可证限制。在允许销售地点开展零售的经营者仍受许可证载明的限制量约束。 -/
def licenseStorageLimitApplies (retailer permittedSalesPlace : Bool) : Bool :=
  retailer && permittedSalesPlace

theorem retailerBoundByLicense : licenseStorageLimitApplies true true = true := rfl

example : licenseStorageLimitApplies true false = false := rfl
example : licenseStorageLimitApplies false true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市销售燃放烟花爆竹管理规定».Extra6
