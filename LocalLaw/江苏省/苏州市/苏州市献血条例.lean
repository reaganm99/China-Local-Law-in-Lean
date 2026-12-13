import Std

/- 《苏州市献血条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-03-11，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市献血条例»

/- 原文
第十一条　报刊、广播、电视和网络等媒体单位应当每年有计划地开展献血公益宣传，免费刊播献血公益广告，普及献血科学知识和献血法律、法规，宣传献血先进事迹、典型人物。
-/

/- 媒体单位的年度公益宣传职责。媒体单位每年有计划地组织公益宣传，免费刊播公益广告，普及科学知识和法律法规，并宣传先进事迹和典型人物 -/
structure DonationMediaReport where
  annualPlanImplemented : Bool
  freePublicAdsPublished : Bool
  sciencePublicized : Bool
  lawPublicized : Bool
  achievementsPublicized : Bool
  exemplaryPeoplePublicized : Bool

def fulfillsDonationMediaDuty (report : DonationMediaReport) : Bool :=
  report.annualPlanImplemented && report.freePublicAdsPublished &&
    report.sciencePublicized && report.lawPublicized &&
    report.achievementsPublicized && report.exemplaryPeoplePublicized

theorem paidAdvertisingDoesNotSatisfyMediaDuty :
    fulfillsDonationMediaDuty ⟨true, false, true, true, true, true⟩ = false := by decide

example : fulfillsDonationMediaDuty ⟨true, true, true, true, true, true⟩ = true := by decide
example : fulfillsDonationMediaDuty ⟨false, true, true, true, true, true⟩ = false := by decide

/- 原文
第十二条　车站、码头、广场、公园、医院等公共场所和公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。
-/

/- 公共场所和公共交通工具运营管理单位的宣传职责。公共场所或公共交通工具的管理、运营单位，应通过其设置或管理的宣传设施开展宣传 -/
def owesDonationPublicity (publicPlace publicTransport manages operates : Bool) : Bool :=
  (publicPlace || publicTransport) && (manages || operates)

def fulfillsDonationPublicityDuty (publicPlace publicTransport manages operates
    setUpFacility managesFacility publicizedThroughFacility : Bool) : Bool :=
  !owesDonationPublicity publicPlace publicTransport manages operates ||
    ((setUpFacility || managesFacility) && publicizedThroughFacility)

theorem operatorMayUseManagedPublicityFacility :
    fulfillsDonationPublicityDuty false true false true false true true = true := by decide

example : fulfillsDonationPublicityDuty true false true false true false true = true := by decide
example : fulfillsDonationPublicityDuty true false true false false false true = false := by decide
example : fulfillsDonationPublicityDuty false true false true true false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市献血条例»


/- 《苏州市献血条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-03-11，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市献血条例».Extra2

/- 原文
第二条　本市行政区域内的献血、采血、供血、用血及其监督管理活动，适用本条例。
-/

/- 条例适用范围。本市行政区域内的献血、采血、供血、用血及其监督管理活动适用条例 -/
inductive BloodActivity where
  | donation | collection | supply | use | oversight | unrelated

def ordinanceApplies (withinCity : Bool) : BloodActivity → Bool
  | .donation | .collection | .supply | .use | .oversight => withinCity
  | .unrelated => false

theorem local_oversight_is_covered : ordinanceApplies true .oversight = true := rfl

example : ordinanceApplies true .donation = true := rfl
example : ordinanceApplies false .oversight = false := rfl
example : ordinanceApplies true .unrelated = false := rfl

/- 原文
第二十三条　献血者献全血的，每次可以选择献四百毫升、三百毫升或者二百毫升血液，献血间隔期不少于六个月。
献血者献成分血的，每次献血量及献血间隔期按照国家有关规定执行。
禁止对献血者超量、频繁采血。
-/

/- 合规义务。保留成分献血适用国家规定以及禁止超量和频繁采血的规则，不建模具体操作参数 -/
def componentDonationObeysNationalRules (quantityCompliant intervalCompliant : Bool) :
    Bool :=
  quantityCompliant && intervalCompliant

def collectionProhibited (exceedsLimit tooFrequent : Bool) : Bool :=
  exceedsLimit || tooFrequent

theorem excess_or_frequency_triggers_prohibition (excess frequent : Bool)
    (violation : excess = true ∨ frequent = true) :
    collectionProhibited excess frequent = true := by
  cases violation with
  | inl h => simp [collectionProhibited, h]
  | inr h => simp [collectionProhibited, h]

example : collectionProhibited false true = true := rfl
example : collectionProhibited false false = false := rfl
example : componentDonationObeysNationalRules true false = false := rfl

/- 原文
第二十四条　血站采血时应当由具备采血资格的医务人员按照采血技术规范和操作规程进行，并使用符合国家标准的一次性采血器材。
血站采血后，应当按照《献血者健康检查要求》对采集的血液进行检测。未经检测或者检测不合格的血液，不得向医疗机构提供。对血液的分离、包装、储存、运输，以及检测不合格或者报废的血液处置，应当符合国家规定的标准和要求。
-/

/- 供给限制。抽象建模人员资格及机构合规职责，以及供给医疗机构的检测合规前提 -/
def facilityCompliesWithCollectionDuties
    (qualifiedPersonnel collectionStandards equipmentStandards testingStandards
      handlingStandards : Bool) : Bool :=
  qualifiedPersonnel && collectionStandards && equipmentStandards &&
    testingStandards && handlingStandards

theorem unqualified_personnel_breach_collection_duty
    (collection equipment testing handling : Bool) :
    facilityCompliesWithCollectionDuties false collection equipment testing handling =
      false := rfl

example : facilityCompliesWithCollectionDuties true true true true true = true := rfl
example : facilityCompliesWithCollectionDuties true true false true true = false := rfl

def institutionalSupplyProhibited (tested passed : Bool) : Bool :=
  !tested || !passed

theorem untested_or_failed_supply_is_prohibited (tested passed : Bool)
    (defect : tested = false ∨ passed = false) :
    institutionalSupplyProhibited tested passed = true := by
  cases defect with
  | inl h => simp [institutionalSupplyProhibited, h]
  | inr h => simp [institutionalSupplyProhibited, h]

example : institutionalSupplyProhibited false true = true := rfl
example : institutionalSupplyProhibited true false = true := rfl
example : institutionalSupplyProhibited true true = false := rfl

/- 原文
第二十七条　无偿献血的血液应当用于临床，不得买卖。
-/

/- 用途及交易限制。无偿献血所得血液应供临床使用并禁止买卖 -/
def meetsDonatedBloodRestrictions (unpaidDonation clinicalUse traded : Bool) : Bool :=
  !unpaidDonation || (clinicalUse && !traded)

theorem clinical_use_does_not_allow_sale :
    meetsDonatedBloodRestrictions true true true = false := rfl

example : meetsDonatedBloodRestrictions true true false = true := rfl
example : meetsDonatedBloodRestrictions true false false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市献血条例».Extra2
