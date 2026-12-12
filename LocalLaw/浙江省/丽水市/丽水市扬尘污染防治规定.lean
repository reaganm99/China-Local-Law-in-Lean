import Std

/- 《丽水市扬尘污染防治规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市扬尘污染防治规定»

/- 原文
第二条　本规定适用于本市行政区域内扬尘污染防治及其监督管理活动。
本规定所称扬尘污染，是指因建设工程施工、建（构）筑物拆除、物料运输和堆放、城市公共场所和城市道路保洁、绿化施工、矿产资源开采和加工等活动以及城市建成区内裸露土地产生的粉尘颗粒物对大气环境造成的污染。
城市建成区外农村村民自行建设活动中的扬尘污染防治，不适用本规定。
-/

/- 第一款与第三款。将市内扬尘防治及监督管理作为一般适用范围，排除建成区外农村村民自行建设活动中的扬尘防治 -/
inductive DustActivity where
  | prevention | supervision | other
  deriving DecidableEq

def coveredDustActivity (inCity inBuiltUp ruralSelfBuild : Bool)
    (activity : DustActivity) : Bool :=
  inCity && (decide (activity = .prevention) || decide (activity = .supervision)) &&
    !(!inBuiltUp && ruralSelfBuild && decide (activity = .prevention))

theorem ruralSelfBuildOutsideExcluded :
    coveredDustActivity true false true .prevention = false := by decide

example : coveredDustActivity true true true .prevention = true := by decide
example : coveredDustActivity false true false .supervision = false := by decide

/- 原文
第十八条　对城市建成区内裸露土地应当依法采取绿化、透水铺装或者遮盖等有效防尘措施，并按照下列规定确定责任人：
（一）用地单位范围内的，由用地单位负责；
（二）聘请物业服务人的住宅小区内的，由物业服务人负责，实行自我管理的住宅小区内的，由业主委员会负责，未聘请物业服务人且未成立业主委员会的住宅小区内的，由村（居）民委员会负责；
（三）城市道路、公共绿地、公园、广场、旅游景点、公共文化设施等公共场所内的，由经营管理单位负责；
（四）国有储备土地内的，由土地储备管理机构负责；
（五）其他区域内的，由所在地街道办事处、乡（镇）人民政府负责。
-/

/- 第二项住宅小区分支。对城市建成区内住宅小区裸露土地，按聘请物业服务人、自我管理与未聘且未成立业主委员会的事实确定防尘责任人 -/
inductive DustResponsibleParty where
  | propertyService | ownersCommittee | neighborhoodCommittee
  deriving DecidableEq

def residentialDustParty (hasService selfManaged hasOwnersCommittee : Bool) :
    Option DustResponsibleParty :=
  if hasService then some .propertyService
  else if !hasOwnersCommittee then some .neighborhoodCommittee
  else if selfManaged then some .ownersCommittee
  else none

theorem neighborhoodCommitteeWithoutServiceOrOwnersCommittee (selfManaged : Bool) :
    residentialDustParty false selfManaged false = some .neighborhoodCommittee := by
  rfl

example : residentialDustParty false true true = some .ownersCommittee := by decide
example : residentialDustParty true false false ≠ some .neighborhoodCommittee := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市扬尘污染防治规定»
