import Std

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法»

/- 原文
第六条　代表大组和小组的活动，按照市、县、区人民代表大会常务委员会主任会议的安排或本组较多数代表的意见进行。代表大组每半年，代表小组每季度至少活动一次。
-/

/- 代表大组和小组活动安排及频次。活动可依据适用的主任会议安排或本组较多数代表的意见进行，同时大组每半年和小组每季度均至少活动一次 -/
def groupActivityRequirement (fromDirectorsMeeting fromGroupOpinion : Bool)
    (activitiesInApplicablePeriod : Nat) : Prop :=
  (fromDirectorsMeeting = true ∨ fromGroupOpinion = true) ∧ 1 ≤ activitiesInApplicablePeriod

theorem groupActivitiesRequireFrequency (count : Nat) :
    (groupActivityRequirement true false count ↔ 1 ≤ count) ∧
    (groupActivityRequirement false true count ↔ 1 ≤ count) := by
  simp [groupActivityRequirement]

example : groupActivityRequirement true false 1 := by
  unfold groupActivityRequirement
  decide
example : groupActivityRequirement false true 1 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement true false 0 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement false false 1 := by
  unfold groupActivityRequirement
  decide

/- 原文
第十四条　市人民代表大会代表参加由本级人民代表大会或者其常务委员会安排的代表活动，代表所在单位按正常出勤对待，享受所在单位的工资和其他待遇；无固定收入的代表，根据实际情况由本级财政给予适当补贴。代表的活动经费，应当列入本级财政预算。
-/

/- 参加本级人大或其常委会安排活动的代表待遇。以参加活动和安排主体判断正常出勤待遇，对无固定收入者另外适用本级财政按实际情况给予适当补贴的规定 -/
def qualifyingRepresentativeActivity (participated legislature standingCommittee : Bool) : Bool :=
  participated && (legislature || standingCommittee)

def representativeSubsidyApplies
    (participated legislature standingCommittee hasFixedIncome : Bool) : Bool :=
  qualifyingRepresentativeActivity participated legislature standingCommittee && !hasFixedIncome

theorem eligibleRepresentativeSubsidy (legislature standingCommittee : Bool) :
    representativeSubsidyApplies true legislature standingCommittee false =
      (legislature || standingCommittee) := by
  simp [representativeSubsidyApplies, qualifyingRepresentativeActivity]

example : representativeSubsidyApplies true false true false = true := by decide
example : representativeSubsidyApplies true true false true = false := by decide
example : representativeSubsidyApplies false true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法»


/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法».Extra1

/- 原文
第一条　根据《[中华人民共和国宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)》《[中华人民共和国全国人民代表大会和地方各级人民代表大会代表法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)》《山西省实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》的有关规定，结合我市实际，制定本办法。
-/

/- 制定依据和地方实际。列举宪法、代表法及山西省实施办法，并结合本市实际。 -/
def hasEnactmentBasis (constitution representativeLaw provincialMeasures localCircumstances : Bool) : Bool := constitution && representativeLaw && provincialMeasures && localCircumstances
theorem hasEnactmentBasisRequiresConstitution (constitution representativeLaw provincialMeasures localCircumstances : Bool) (h : hasEnactmentBasis constitution representativeLaw provincialMeasures localCircumstances = true) :
    constitution = true := by
  cases constitution <;> simp_all [hasEnactmentBasis]
example : hasEnactmentBasis true true true true = true := by decide
example : hasEnactmentBasis false true true true = false := by decide

/- 原文
第三条　为便于组织、便于活动，市人民代表大会代表按每个选举单位编一个大组，市直单位下派代表另编一个大组。各大组根据代表工作单位或者居住情况划编若干小组。
-/

/- 代表编组。每选举单位一个大组，市直下派代表另组，大组按工作单位或居住情况分小组。 -/
def compliesGrouping (onePerElectoralUnit separateAssignedGroup workplaceOrResidence : Bool) : Bool := onePerElectoralUnit && separateAssignedGroup && workplaceOrResidence
theorem compliesGroupingRequiresOnePerElectoralUnit (onePerElectoralUnit separateAssignedGroup workplaceOrResidence : Bool) (h : compliesGrouping onePerElectoralUnit separateAssignedGroup workplaceOrResidence = true) :
    onePerElectoralUnit = true := by
  cases onePerElectoralUnit <;> simp_all [compliesGrouping]
example : compliesGrouping true true true = true := by decide
example : compliesGrouping false true true = false := by decide

/- 原文
第四条　代表大组的任务和活动内容主要是：安排、组织代表小组的活动；组织代表小组长学习[宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)、法律、法规和党的政策，宣传市人民代表大会及其常务委员会的决议、决定；了解、掌握代表小组活动情况；总结交流代表活动经验；反映代表建议、批评和意见。
-/

/- 代表大组主要职责。代表大组主要职责 -/
def coversLargeGroupDuties (organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback : Bool) : Bool := organizesSmallGroups && trainsLeaders && publicizesDecisions && tracksActivities && sharesExperience && conveysFeedback
theorem coversLargeGroupDutiesRequiresOrganizesSmallGroups (organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback : Bool) (h : coversLargeGroupDuties organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback = true) :
    organizesSmallGroups = true := by
  cases organizesSmallGroups <;> simp_all [coversLargeGroupDuties]
example : coversLargeGroupDuties true true true true true true = true := by decide
example : coversLargeGroupDuties false true true true true true = false := by decide

/- 原文
第五条　代表小组的任务和活动内容主要是：组织代表学习[宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)、法律、法规和党的政策；宣传市人民代表大会及其常务委员会的决议、决定；组织代表就地、就近开展视察工作，了解法律、法规和市人民代表大会及其常务委员会决议、决定的贯彻实施情况；交流代表活动经验；了解群众的意见和要求，向代表大组或市人民代表大会常务委员会反映。
-/

/- 代表小组主要职责。群众意见和要求向大组或市人大常委会反映。 -/
def coversSmallGroupDuties (organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback : Bool) : Bool := organizesStudy && publicizesDecisions && inspectsLocally && sharesExperience && collectsAndConveysFeedback
theorem coversSmallGroupDutiesRequiresOrganizesStudy (organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback : Bool) (h : coversSmallGroupDuties organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback = true) :
    organizesStudy = true := by
  cases organizesStudy <;> simp_all [coversSmallGroupDuties]
example : coversSmallGroupDuties true true true true true = true := by decide
example : coversSmallGroupDuties false true true true true = false := by decide

/- 原文
第八条　市人民代表大会常务委员会编印的《人大工作信息》《大同人大工作》寄发市人民代表大会代表。
-/

/- 向市人大代表寄发两种刊物。向市人大代表寄发两种刊物 -/
def completesMailing (workInformation datongWork : Bool) : Bool := workInformation && datongWork
theorem completesMailingRequiresWorkInformation (workInformation datongWork : Bool) (h : completesMailing workInformation datongWork = true) :
    workInformation = true := by
  cases workInformation <;> simp_all [completesMailing]
example : completesMailing true true = true := by decide
example : completesMailing false true = false := by decide

/- 原文
第十五条　市人民代表大会常务委员会人事代表工作委员会承办联系代表工作的具体事务。
-/

/- 代表联系事务承办机关。由市人大常委会人事代表工作委员会承办。 -/
inductive ContactOffice where
  | personnelAndDeputies | generalOffice

def handlesDeputyContact : ContactOffice → Bool
  | .personnelAndDeputies => true
  | .generalOffice => false
theorem generalOfficeNotAssigned : handlesDeputyContact .generalOffice = false := rfl
example : handlesDeputyContact .personnelAndDeputies = true := rfl
example : handlesDeputyContact .generalOffice = false := rfl

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法».Extra1
