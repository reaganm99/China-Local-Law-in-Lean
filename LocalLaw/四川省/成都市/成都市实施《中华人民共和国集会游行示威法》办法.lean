import Std

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128838f063bfd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
-/

namespace LocalLaw.«四川省».«成都市».«成都市实施《中华人民共和国集会游行示威法》办法»

/- 原文
第一条　为了保障公民依法行使集会、游行、示威的权利，维护我市社会稳定和公共秩序，根据《中华人民共和国集会游行示威法》和《四川省\<中华人民共和国集会游行示威法\>实施办法》，结合成都市实际，制定本办法。
-/

/- 立法目的。保障依法行使集会、游行、示威权利，并维护社会稳定和公共秩序 -/
def assemblyMeasurePurposes (protectLawfulExercise maintainSocialStability maintainPublicOrder : Bool) : Bool :=
  protectLawfulExercise && maintainSocialStability && maintainPublicOrder

theorem assemblyMeasurePurposesOfAllConditions (protectLawfulExercise maintainSocialStability maintainPublicOrder : Bool) :
    assemblyMeasurePurposes protectLawfulExercise maintainSocialStability maintainPublicOrder = true ↔ protectLawfulExercise = true ∧ maintainSocialStability = true ∧ maintainPublicOrder = true := by
  cases protectLawfulExercise <;> cases maintainSocialStability <;> cases maintainPublicOrder <;> decide

example : assemblyMeasurePurposes true true true = true := rfl
example : assemblyMeasurePurposes true true false = false := rfl

/- 原文
第三条　集会、游行、示威的主管机关，是集会、游行、示威举行地的区（市）县公安机关;游行、示威路线经过两个以上区（市）县的，主管机关为市公安局。
-/

/- 跨辖区主管机关。游行、示威路线经过两个以上区市县时由市公安局主管 -/
def municipalBureauHasJurisdiction (isProcessionOrDemonstration crossesAtLeastTwoDistricts : Bool) : Bool :=
  isProcessionOrDemonstration && crossesAtLeastTwoDistricts

theorem municipalBureauHasJurisdictionOfAllConditions (isProcessionOrDemonstration crossesAtLeastTwoDistricts : Bool) :
    municipalBureauHasJurisdiction isProcessionOrDemonstration crossesAtLeastTwoDistricts = true ↔ isProcessionOrDemonstration = true ∧ crossesAtLeastTwoDistricts = true := by
  cases isProcessionOrDemonstration <;> cases crossesAtLeastTwoDistricts <;> decide

example : municipalBureauHasJurisdiction true true = true := rfl
example : municipalBureauHasJurisdiction true false = false := rfl

/- 原文
第十条　集会、游行、示威在国家机关、军事机关、广播电台、电视台、外国驻本市领事馆等单位所在地举行或者经过的，主管机关为了维护秩序，可以在上述单位所在地周边设置临时警戒线，或者在地面上划定警戒标志线，必要时还可以设置障碍物。未经现场执勤警察许可，任何人不得逾越。
-/

/- 首句的一般授权主体与目的。仅核对首句一般授权的前提。活动和地点须符合该句列明的情形，主体须是主管机关，目的须为维护秩序。满足这些条件仅表明有裁量空间。具体措施、另有必要性要求的事项和后续行为义务另核。 -/
def initialDiscretionScope (qualifyingEventAndPlace competentAuthority orderPurpose : Bool) : Bool :=
  qualifyingEventAndPlace && competentAuthority && orderPurpose

theorem mandateAndPurpose (a p : Bool) :
    initialDiscretionScope true a p = true ↔ a = true ∧ p = true := by
  cases a <;> cases p <;> decide

example : initialDiscretionScope true true true = true := rfl
example : initialDiscretionScope true false true = false := rfl
example : initialDiscretionScope true true false = false := rfl

/- 原文
第十一条　禁止举行集会、游行、示威区域的具体范围，由市人民政府依据《中华人民共和国集会游行示威法》和《四川省\<中华人民共和国集会游行示威法\>实施办法》的相关规定确定。
-/

/- 范围确定机关及依据。具体范围由市人民政府依据法律及省实施办法相关规定确定 -/
def determinationMatchesArticle11 (byMunicipalGovernment followsNationalLaw followsProvincialMeasures : Bool) : Bool :=
  byMunicipalGovernment && followsNationalLaw && followsProvincialMeasures

theorem determinationMatchesArticle11OfAllConditions (byMunicipalGovernment followsNationalLaw followsProvincialMeasures : Bool) :
    determinationMatchesArticle11 byMunicipalGovernment followsNationalLaw followsProvincialMeasures = true ↔ byMunicipalGovernment = true ∧ followsNationalLaw = true ∧ followsProvincialMeasures = true := by
  cases byMunicipalGovernment <;> cases followsNationalLaw <;> cases followsProvincialMeasures <;> decide

example : determinationMatchesArticle11 true true true = true := rfl
example : determinationMatchesArticle11 true true false = false := rfl

/- 原文
第十二条　经许可举行集会、游行、示威的，应当按照许可的目的、方式、时间、地点、路线和其他事项进行，禁止从事下列行为:
（一）使用任何暴力或者煽动使用暴力;
（二）携带武器、管制刀具和易燃易爆等危险物品;
（三）沿途涂写、刻画、张贴标语或者散发与许可目的不相符合的宣传品;
（四）使用与集会、游行、示威目的不相符合的横幅和标语牌;
（五）发表、呼喊与集会、游行、示威目的不相符合的演说、口号;
（六）造谣惑众或者诽谤、侮辱他人;
（七）扰乱社会秩序、生产秩序、工作秩序、教学科研秩序和人民群众的生活秩序;
（八）拦截、损坏车辆，阻碍交通;
（九）使用音量超过国家标准的音响设备;
（十）侵占、损毁公共设施、园林绿地;
（十一）影响市容环境卫生;
（十二）阻碍、抗拒人民警察依法执行公务;
（十三）进行其他违法犯罪活动或者煽动他人违法犯罪。
-/

/- 许可事项。经许可举行的活动应遵照许可载明的目的、方式、时间、地点、路线及其他事项 -/
def conformsToPermit (purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch : Bool) : Bool :=
  purposeMatches && mannerMatches && timeMatches && placeMatches && routeMatches && otherTermsMatch

theorem conformsToPermitOfAllConditions (purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch : Bool) :
    conformsToPermit purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch = true ↔ purposeMatches = true ∧ mannerMatches = true ∧ timeMatches = true ∧ placeMatches = true ∧ routeMatches = true ∧ otherTermsMatch = true := by
  cases purposeMatches <;> cases mannerMatches <;> cases timeMatches <;> cases placeMatches <;> cases routeMatches <;> cases otherTermsMatch <;> decide

example : conformsToPermit true true true true true true = true := rfl
example : conformsToPermit true true true true true false = false := rfl

/- 原文
第十四条　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止:
（一）未依照本办法规定申请或者申请未获许可的;
（二）未按照主管机关许可的目的、方式、起止时间、地点、路线进行的;
（三）未按照主管机关的许可使用标语、呼喊口号的;
（四）在进行中出现危害公共安全或者严重破坏社会秩序的;
（五）未经现场执勤警察许可，逾越警戒线的。
有前款所列各项情形之一，且不听制止的，人民警察现场负责人有权命令解散;拒不解散的，由公安机关依法处理。
-/

/- 申请及许可条件。仅以第一项判断是否存在因欠缺合规申请或许可而应予制止的情形 -/
def firstGroundForIntervention (coveredEvent lacksRequiredApplicationOrPermission : Bool) : Bool :=
  coveredEvent && lacksRequiredApplicationOrPermission

theorem firstGroundForInterventionOfAllConditions (coveredEvent lacksRequiredApplicationOrPermission : Bool) :
    firstGroundForIntervention coveredEvent lacksRequiredApplicationOrPermission = true ↔ coveredEvent = true ∧ lacksRequiredApplicationOrPermission = true := by
  cases coveredEvent <;> cases lacksRequiredApplicationOrPermission <;> decide

example : firstGroundForIntervention true true = true := rfl
example : firstGroundForIntervention true false = false := rfl

/- 原文
第十五条　违反本办法第十二条规定的，由公安机关依法处理;造成他人人身损害、财产损失的，依法承担赔偿责任。
-/

/- 赔偿责任。违反第十二条且造成他人人身损害或财产损失的，依法承担赔偿责任 -/
def compensationForArticle12Violation (violatesArticle12 causesAnothersPersonalOrPropertyDamage : Bool) : Bool :=
  violatesArticle12 && causesAnothersPersonalOrPropertyDamage

theorem compensationForArticle12ViolationOfAllConditions (violatesArticle12 causesAnothersPersonalOrPropertyDamage : Bool) :
    compensationForArticle12Violation violatesArticle12 causesAnothersPersonalOrPropertyDamage = true ↔ violatesArticle12 = true ∧ causesAnothersPersonalOrPropertyDamage = true := by
  cases violatesArticle12 <;> cases causesAnothersPersonalOrPropertyDamage <;> decide

example : compensationForArticle12Violation true true = true := rfl
example : compensationForArticle12Violation true false = false := rfl

end LocalLaw.«四川省».«成都市».«成都市实施《中华人民共和国集会游行示威法》办法»
