import Std

/- 《沧州市文明行为促进条例》
沧州市人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市文明行为促进条例»

/- 原文
第十条　公民不得实施下列不文明行为：
（一）酗酒滋事；
（二）从建筑物、构筑物、车窗内向外抛掷物品；
（三）饲养宠物不遵守相关法律法规，干扰他人生活；
（四）开展娱乐、健身、宣传、经营、婚丧喜庆等活动时，违反规定使用场地、设施或电子视听产品、音响器材，噪声值超过社会生活环境噪声排放标准；
（五）每日早七点之前、中午十二点至下午两点、晚七点之后，在已竣工交付使用的居民住宅楼、商住综合楼内进行产生环境噪声污染的装修活动； 
（六）在医院、学校等公共场所扰乱正常秩序，聚众闹事、侮辱、恐吓、谩骂、威胁、殴打医务人员、教职工或其他工作人员；
（七）在禁止吸烟的场所（区域）吸烟；
（八）擅自遮挡、毁损、移动、拆除、盗窃公共座椅、健身器材、地名标志等公共设施；
（九）在公共场所、城市道路、市政公用设施、树木等非法张贴、涂写、刻画及挂置宣传物品，乱发小广告、传单；
（十）违反规定燃放烟花爆竹，在禁止的区域内焚烧生产、生活垃圾或露天烧烤；
（十一）在城市建成区河道、湖泊、水库以及其他景观水体内洗涤、游泳；
（十二）不遵守乘车秩序，干扰驾驶人安全驾驶；
（十三）在驾驶机动车时违反规定接打电话、浏览电子设备、使用远光灯、鸣笛、变更车道；
（十四）违反规定占用无障碍停车位；
（十五）出租车拒载、甩客，载客时故意绕道行驶，在火车站、长途客运站出口、景区景点等人流密集地区喊站揽客；
（十六）其他法律法规规定的不文明行为。
-/

/- 第五项所列装修活动的明确时段内部。在已竣工交付的居民住宅楼或商住综合楼内，明确时段内部产生环境噪声污染的装修满足本项禁止条件 -/
inductive RenovationBuilding where
  | residential
  | mixedCommercialResidential
  | other

def protectedRenovationBuilding : RenovationBuilding → Bool
  | .residential | .mixedCommercialResidential => true
  | .other => false

-- 从午夜起计分钟，限同一日；只涵盖明确处于所列时段内部的时间。
def withinArticle10RenovationHours (minute : Nat) : Bool :=
  decide (minute < 1440 ∧
    (minute < 420 ∨ (720 < minute ∧ minute < 840) ∨ 1140 < minute))

def renovationInProhibitedInterior
    (building : RenovationBuilding) (completedAndDelivered causesNoisePollution : Bool)
    (minute : Nat) : Bool :=
  protectedRenovationBuilding building && completedAndDelivered && causesNoisePollution &&
    withinArticle10RenovationHours minute

theorem pollutingRenovationBeforeSevenMeetsProhibitionConditions
    (building : RenovationBuilding) (minute : Nat)
    (protectedBuilding : protectedRenovationBuilding building = true)
    (beforeSeven : minute < 420) :
    renovationInProhibitedInterior building true true minute = true := by
  have sameDay : minute < 1440 := by omega
  simp [renovationInProhibitedInterior, withinArticle10RenovationHours,
    protectedBuilding, sameDay, beforeSeven]

example : renovationInProhibitedInterior .mixedCommercialResidential true true 780 = true := by
  decide
example : renovationInProhibitedInterior .residential false true 390 = false := by decide
example : renovationInProhibitedInterior .residential true true 960 = false := by decide

/- 原文
第二十三条　公民违反本条例的规定实施不文明行为，情节严重、社会影响恶劣的，有关行政执法部门可以向其所在单位、居住社区通报或者采取适当方式、在适当范围和时限内向社会公布其行为事实、证据等信息，但涉及国家秘密、商业秘密、个人隐私的信息及未成年人的个人信息除外。
-/

/- 向社会公布的门槛和信息排除项。有关执法部门向社会公布须有违反本条例的行为、严重情节、恶劣社会影响和适当的方式、范围及时限。四类受保护信息排除 -/
def publicDisclosureMeetsArticle23Conditions
    (relevantEnforcementAgency violatesOrdinance seriousFlag adverseSocialImpact
      suitableMethod suitableScope suitableDuration
      stateSecret tradeSecret personalPrivacy minorsPersonalInformation : Bool) : Bool :=
  relevantEnforcementAgency && violatesOrdinance && seriousFlag && adverseSocialImpact &&
    suitableMethod && suitableScope && suitableDuration &&
    !(stateSecret || tradeSecret || personalPrivacy || minorsPersonalInformation)

theorem minorsPersonalInformationExcludedFromPublicDisclosure
    (agency violation seriousFlag adverseImpact method scope duration state trade privacy : Bool) :
    publicDisclosureMeetsArticle23Conditions agency violation seriousFlag adverseImpact
      method scope duration state trade privacy true = false := by
  simp [publicDisclosureMeetsArticle23Conditions]

example : publicDisclosureMeetsArticle23Conditions true true true true
    true true true false false false false = true := by decide
example : publicDisclosureMeetsArticle23Conditions true true true true
    true true true false false false true = false := by decide
example : publicDisclosureMeetsArticle23Conditions true true false true
    true true true false false false false = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市文明行为促进条例»
