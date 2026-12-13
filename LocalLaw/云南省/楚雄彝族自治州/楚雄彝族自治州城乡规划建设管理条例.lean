import Std

/- 《楚雄彝族自治州城乡规划建设管理条例》
楚雄彝族自治州人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d9f36318da
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡规划建设管理条例»

/- 原文
第二十八条　城市、县城各类绿地面积占建设用地总面积比率应当符合国家城市绿化规划建设指标的规定，并在规划条件中予以明确。
园林绿化项目建设应当因地制宜，乔、灌、花、草相结合，采用地方特色树种的比例应当占70%以上。
-/

/- 园林绿化项目建设。地方特色树种比例应当达到70%以上 -/
def localTreeShareMeetsMinimum (localCount totalCount : Nat) : Prop :=
  0 < totalCount ∧ localCount ≤ totalCount ∧ 70 * totalCount ≤ 100 * localCount

theorem localTreeShareAtThreshold (localCount totalCount : Nat)
    (positive : 0 < totalCount)
    (exactShare : 100 * localCount = 70 * totalCount) :
    localTreeShareMeetsMinimum localCount totalCount := by
  unfold localTreeShareMeetsMinimum
  omega

example : localTreeShareMeetsMinimum 7 10 := by
  unfold localTreeShareMeetsMinimum
  decide

example : ¬ localTreeShareMeetsMinimum 69 100 := by
  unfold localTreeShareMeetsMinimum
  decide

/- 原文
第三十七条　高考等国家考试和举办民族传统节日、重大活动期间，县（市）人民政府或者乡（镇）人民政府可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前3日向社会公告。
-/

/- 临时限制噪声活动。特定区域内可能产生环境噪声污染的活动，在国家考试、民族传统节日或者重大活动期间，可由规定政府临时限制，并提前三日公告 -/
def temporaryNoiseRestrictionMeetsConditions
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) : Prop :=
  eligiblePeriod = true ∧ designatedArea = true ∧ potentiallyNoisy = true ∧
    eligibleGovernment = true ∧ 3 ≤ advanceDays

theorem shortNoticeFailsNoiseRestrictionCondition
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) (short : advanceDays < 3) :
    ¬ temporaryNoiseRestrictionMeetsConditions eligiblePeriod designatedArea
      potentiallyNoisy eligibleGovernment advanceDays := by
  intro conditions
  exact Nat.not_lt_of_ge conditions.2.2.2.2 short

example : temporaryNoiseRestrictionMeetsConditions true true true true 3 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide

example : ¬ temporaryNoiseRestrictionMeetsConditions true true true true 2 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡规划建设管理条例»


/- 《楚雄彝族自治州城乡规划建设管理条例》
楚雄彝族自治州人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d9f36318da
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡规划建设管理条例».Extra16

/- 原文
第十六条　城乡规划区原则上不再建设封闭住宅小区，已建成的住宅小区根据需要依法逐步打开。
-/

/- 既建住宅小区依法逐步打开。城乡规划区原则不再建封闭小区，既建小区按需依法逐步开放 -/
def existingCommunityOpeningCondition (urbanRuralPlanningArea existingResidentialCommunity demonstratedNeed lawfulGradualOpening : Bool) : Bool :=
  urbanRuralPlanningArea && existingResidentialCommunity && demonstratedNeed && lawfulGradualOpening

theorem existingCommunityOpeningConditionBoundary :
    existingCommunityOpeningCondition true true true true = true ∧ existingCommunityOpeningCondition true true true false = false := by decide

example : existingCommunityOpeningCondition true true true true = true := by decide
example : existingCommunityOpeningCondition true true true false = false := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡规划建设管理条例».Extra16
