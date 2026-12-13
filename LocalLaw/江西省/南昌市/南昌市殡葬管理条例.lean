import Std

/- 《南昌市殡葬管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286b3a5829bb
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市殡葬管理条例»

/- 原文
第六条　本市行政区域按照省人民政府的划定，分为实行火葬的地区和土葬改革的地区。
-/

/- 省级划定的殡葬地区分类。以省人民政府的划定确定属于火葬地区还是土葬改革地区。 -/
inductive ProvincialDesignation where
  | cremation
  | burialReform

def isBurialReformDistrict : ProvincialDesignation → Bool
  | .cremation => false
  | .burialReform => true

theorem cremationDesignationExcludesBurialReform :
    isBurialReformDistrict .cremation = false := rfl

example : isBurialReformDistrict .burialReform = true := rfl
example : isBurialReformDistrict .cremation = false := rfl

/- 原文
第二十一条　殡葬服务人员应当遵守操作规程和职业道德，实行文明服务，不得刁难丧主或者向丧主索取财物。
-/

/- 殡葬服务人员的职业义务。应遵守操作规程和职业道德，实行文明服务，不得刁难丧主或者索取财物。操作规程本身作为外部事实。 -/
def serviceComplies (followsRules professionalEthics courteous harasses solicits : Bool) :
    Bool :=
  followsRules && professionalEthics && courteous && !harasses && !solicits

theorem solicitationDefeatsCompliance (followsRules professionalEthics courteous harasses : Bool) :
    serviceComplies followsRules professionalEthics courteous harasses true = false := by
  simp [serviceComplies]

example : serviceComplies true true true false false = true := rfl
example : serviceComplies true true true true false = false := rfl

/- 原文
第三十八条　违反本条例规定，在市和县（区）人民政府所在地的镇城市规划区范围内有下列行为之一的，由民政主管部门或者有管理职权的其他行政部门责令改正，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处罚：
1.  在公共场所搭设灵棚、停放遗体、摆设花圈挽幛的；
（二）在殡仪馆、火葬场、公墓、骨灰堂以外吹奏丧事鼓乐的；
（三）摆路祭、出水的。
-/

/- 规划区内列举行为的责令改正与处罚。以已处于指定镇城市规划区为前提，区分公共场所殡葬布置、指定场所外吹奏、摆路祭或出水。责令改正由民政主管部门或其他有职权行政部门作出；违反治安管理处罚法时由公安机关依法处罚。 -/
def requiresCorrection (inPlanningArea publicFuneralSetup musicOutsideSites roadsideRites : Bool) :
    Bool :=
  inPlanningArea && (publicFuneralSetup || musicOutsideSites || roadsideRites)

def requiresPolicePenalty (correctionTriggered publicSecurityLawViolation : Bool) : Bool :=
  correctionTriggered && publicSecurityLawViolation

theorem listedConductRequiresCorrection (musicOutsideSites roadsideRites : Bool) :
    requiresCorrection true true musicOutsideSites roadsideRites = true := rfl

example : requiresCorrection false true true true = false := rfl
example : requiresPolicePenalty (requiresCorrection true false true false) false = false := rfl
example : requiresPolicePenalty (requiresCorrection true false false true) true = true := rfl

end LocalLaw.«江西省».«南昌市».«南昌市殡葬管理条例»
