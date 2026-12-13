import Std

/- 《济南市禁止燃放烟花爆竹的规定》
济南市人民代表大会常务委员会 · 索引公布日 2019-02-12，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
-/

namespace LocalLaw.«山东省».«济南市».«济南市禁止燃放烟花爆竹的规定»

/- 原文
第三条　市、县（区）人民政府负责对禁止燃放烟花爆竹工作的组织领导，建立禁止燃放烟花爆竹工作联席会议制度，综合协调相关重大事项。
镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入社会治安综合治理范围，负责宣传引导和督促本辖区单位和个人遵守本规定，配合有关部门做好禁止燃放烟花爆竹工作。
-/

/- 政府组织与属地协作。市县区负责组织领导、联席会议与重大事项协调，镇街负责纳入治理、宣传督促及部门配合 -/
def coversFireworksGovernance (lead jointMeeting coordination integration outreach supervision
    cooperation : Bool) : Bool :=
  lead && jointMeeting && coordination && integration && outreach && supervision && cooperation

theorem fireworksGovernance (l j c i o s d : Bool) :
    coversFireworksGovernance l j c i o s d = true ↔
      l = true ∧ j = true ∧ c = true ∧ i = true ∧ o = true ∧ s = true ∧ d = true := by
  simp [coversFireworksGovernance, Bool.and_eq_true, and_assoc]

example : coversFireworksGovernance true true true true true true true = true := by decide
example : coversFireworksGovernance true true true false true true true = false := by decide

/- 原文
第六条　市、县（区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域，并向社会公布。
-/

/- 增划区域及公布。市县区政府按需要划定的其他区域须向社会公布 -/
def hasPendingAreaPublication (designated publiclyAnnounced : Bool) : Bool :=
  designated && !publiclyAnnounced

theorem additionalAreaPublication (d p : Bool) :
    hasPendingAreaPublication d p = true ↔ d = true ∧ p = false := by
  cases d <;> cases p <;> decide

example : hasPendingAreaPublication true false = true := by decide
example : hasPendingAreaPublication true true = false := by decide

/- 原文
第七条　本规定第五条、第六条所述区域之外的下列场所，禁止燃放烟花爆竹：
（一）机关办公场所；
（二）文物保护单位；
（三）车站、码头、飞机场等交通枢纽，高速公路、隧道、高架路、立交桥，轨道交通设施以及铁路线路安全保护区；
（四）易燃易爆危险物品生产、经营、储存场所；
（五）输变电设施安全保护区；
（六）医疗机构、幼儿园、中小学校、福利院、敬老院；
（七）山林等重点防火区，大中型水库管理区；
（八）商场、集贸市场、风景名胜区、公园、室内公共娱乐场所、公共文化设施、宗教活动场所；
（九）高层建筑物、地下建筑物、在建高层建筑物施工现场；
（十）县（区）人民政府划定并公布的其他场所。
前款所列场所，县（区）人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
-/

/- 区域外所列场所与警示义务。第五六条区域外，命中前九类或由县区政府划定并公布的场所，触发本条禁放及警示管理 -/
def coveredVenue (inEarlierArea listedVenue countyDesignated countyPublished : Bool) : Bool :=
  !inEarlierArea && (listedVenue || (countyDesignated && countyPublished))

def meetsVenueWarningDuty (covered uniformSigns safetyNotices prevention : Bool) : Bool :=
  !covered || (uniformSigns && safetyNotices && prevention)

theorem venueWarningDuties (s n p : Bool) :
    meetsVenueWarningDuty true s n p = true ↔ s = true ∧ n = true ∧ p = true := by
  simp [meetsVenueWarningDuty, Bool.and_eq_true, and_assoc]

example : coveredVenue false false true true = true := by decide
example : coveredVenue false false true false = false := by decide
example : meetsVenueWarningDuty true true false true = false := by decide

/- 原文
第九条　本规定第五条、第六条、第七条所列的区域、场所（以下统称禁止燃放烟花爆竹区域），不得销售（储存）烟花爆竹。
-/

/- 禁放区域销售储存。第五六七条所列区域内禁止销售或储存 -/
def isProhibitedSaleOrStorage (article5 article6 article7 sale storage : Bool) : Bool :=
  (article5 || article6 || article7) && (sale || storage)

theorem saleOrStorageInRestrictedArea (a b c s t : Bool) :
    isProhibitedSaleOrStorage a b c s t = true ↔
      (a = true ∨ b = true ∨ c = true) ∧ (s = true ∨ t = true) := by
  simp [isProhibitedSaleOrStorage, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : isProhibitedSaleOrStorage false true false false true = true := by decide
example : isProhibitedSaleOrStorage false false false true true = false := by decide

/- 原文
第十四条　违反本规定第九条规定，在禁止燃放烟花爆竹区域销售（储存）烟花爆竹的，由安全生产监督管理部门依法予以处理。
-/

/- 第九条违规处理职责。安监部门依法处理禁放区域内销售储存行为 -/
def triggersSafetySupervision (a5 a6 a7 sale storage : Bool) : Bool :=
  isProhibitedSaleOrStorage a5 a6 a7 sale storage

theorem saleStorageEnforcement (a b c : Bool) :
    triggersSafetySupervision a b c false false = false := by
  simp [triggersSafetySupervision, isProhibitedSaleOrStorage]

example : triggersSafetySupervision true false false true false = true := by decide
example : triggersSafetySupervision true false false false false = false := by decide

/- 原文
第十六条　燃放烟花爆竹引起火灾的，由公安部门依照《中华人民共和国消防法》等法律、法规予以处理。
-/

/- 燃放引发火灾的处理职责。公安部门依法处理燃放烟花爆竹引起的火灾 -/
def triggersPoliceFireResponse (fire occurredFromFireworks : Bool) : Bool :=
  fire && occurredFromFireworks

theorem fireworksFireEnforcement (f c : Bool) :
    triggersPoliceFireResponse f c = true ↔ f = true ∧ c = true := by
  simp [triggersPoliceFireResponse, Bool.and_eq_true]

example : triggersPoliceFireResponse true true = true := by decide
example : triggersPoliceFireResponse true false = false := by decide

end LocalLaw.«山东省».«济南市».«济南市禁止燃放烟花爆竹的规定»
