import Std

/- 《抚顺市烟花爆竹燃放管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285910c81870
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保障公共安全和人民群众生命财产安全，营造良好的社会环境，根据国务院《烟花爆竹安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例以加强燃放管理并保障公共安全和人民群众生命财产安全为目的。 -/
inductive Purpose1 where
  | management | publicSafety | lifeAndProperty | unrelated
def namedPurpose1 : Purpose1 → Bool
  | .management | .publicSafety | .lifeAndProperty => true
  | .unrelated => false
theorem protectsLifeAndProperty : namedPurpose1 .lifeAndProperty = true := rfl
example : namedPurpose1 .publicSafety = true := rfl
example : namedPurpose1 .unrelated = false := rfl

/- 原文
第二条　本市行政区域内烟花爆竹燃放管理适用本条例。
-/

/- 适用范围。市行政区域内的烟花爆竹燃放管理适用本条例。 -/
def applies2 (inCity launchManagement : Bool) : Bool := inCity && launchManagement
theorem outsideFailsLocalScope (management : Bool) : applies2 false management = false := rfl
example : applies2 true true = true := rfl
example : applies2 true false = false := rfl

/- 原文
第五条　烟花爆竹零售网点的审批实行统一规划、合理布局、严格审批、确保安全的原则。
零售网点由安全生产监督管理部门会同公安机关、城市管理部门和供销合作社选址、布设。
-/

/- 选址布设。安监部门会同公安、城管、供销合作社选址布设。 -/
def jointSiting5 (workSafety police cityManagement cooperative : Bool) : Bool :=
  workSafety && police && cityManagement && cooperative
theorem cooperativeParticipationRequired (w p c : Bool) :
    jointSiting5 w p c false = false := by
  cases w <;> cases p <;> cases c <;> rfl
example : jointSiting5 true true true true = true := rfl
example : jointSiting5 true false true true = false := rfl

/- 原文
第七条　实行烟花爆竹限时燃放制度。
平时每日20时至次日6时禁止燃放烟花爆竹。
农历腊月二十三至正月十五每日6时至22时允许燃放烟花爆竹。其中，农历除夕和正月初一全天允许燃放烟花爆竹。
-/

/- 限时制度。农历除夕和正月初一为本条全天例外，其余时段分别按节期和平时判断。 -/
inductive Day7 where
  | ordinary | seasonal | eveOrFirst
def meetsTime7 (day : Day7) (hour : Nat) : Bool :=
  (hour < 24) && (match day with
    | .ordinary => (6 ≤ hour) && (hour < 20)
    | .seasonal => (6 ≤ hour) && (hour < 22)
    | .eveOrFirst => true)
theorem allValidHoursOnFestivalException (hour : Nat) (h : hour < 24) :
    meetsTime7 .eveOrFirst hour = true := by simp [meetsTime7, h]
example : meetsTime7 .ordinary 6 = true := by decide
example : meetsTime7 .seasonal 22 = false := by decide

/- 原文
第八条　经营性婚礼承办场所禁止燃放烟花爆竹。
-/

/- 场所禁令。经营性婚礼承办场所适用本条燃放禁令。 -/
def prohibitedAtVenue8 (commercial hostsWeddings : Bool) : Bool := commercial && hostsWeddings
theorem commercialWeddingVenueCovered : prohibitedAtVenue8 true true = true := rfl
example : prohibitedAtVenue8 false true = false := rfl
example : prohibitedAtVenue8 true false = false := rfl

/- 原文
第九条　中、高考考试期间全天禁止燃放烟花爆竹。
-/

/- 考试期间禁令。中考、高考考试期间全天禁止燃放。 -/
def dayBan9 (schoolEntranceExam universityEntranceExam : Bool) : Bool :=
  schoolEntranceExam || universityEntranceExam
theorem entranceExamSufficesForBan (universityExam : Bool) :
    dayBan9 true universityExam = true := rfl
example : dayBan9 false true = true := rfl
example : dayBan9 false false = false := rfl

/- 原文
第十条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、中小学校、敬老院；
（六）山林、草场等重点防火区；
（七）商场、集贸市场等人员密集场所；
（八）阳台、窗口、楼道、屋顶、桥梁、地下通道；
（九）影剧院、歌舞厅等公共娱乐场所室内；
（十）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 文保单位及地方指定地点。文物保护单位和市、县（区）政府规定的其他地点分别触发本条禁令。 -/
def selectedSiteBan10 (culturalRelic cityDesignated countyDesignated : Bool) : Bool :=
  cityDesignated || countyDesignated || culturalRelic
theorem cityDesignationTriggersSiteBan (relic county : Bool) :
    selectedSiteBan10 relic true county = true := rfl
example : selectedSiteBan10 true false false = true := rfl
example : selectedSiteBan10 false false false = false := rfl

/- 原文
第十一条　禁止以下列方式燃放烟花爆竹：
（一）向他人、车辆、船舶、航空器、建筑物、市政设施、公共绿化地抛掷；
（二）妨碍行人、车辆、船舶、航空器安全通行的方式；
（三）其他危害公共安全和人身、财产安全的方式。
-/

/- 第三项兜底禁令。其他危害公共安全和人身、财产安全的燃放方式适用本项禁令。 -/
def residualModeBan11 (other publicSafety personalSafety propertySafety : Bool) : Bool :=
  other && publicSafety && (personalSafety || propertySafety)
theorem publicAndPropertyDangerTriggersBan (personalSafety : Bool) :
    residualModeBan11 true true personalSafety true = true := by
  cases personalSafety <;> rfl
example : residualModeBan11 true true true false = true := rfl
example : residualModeBan11 false true true true = false := rfl

/- 原文
第十二条　禁止销售和燃放拉炮、划炮、摔炮、纸炮等摩擦类烟花爆竹。
-/

/- 销售禁令。本条禁止销售摩擦类烟花爆竹。 -/
def saleBan12 (isSale frictionClass : Bool) : Bool := isSale && frictionClass
theorem saleOfFrictionClassProhibited : saleBan12 true true = true := rfl
example : saleBan12 true false = false := rfl
example : saleBan12 false true = false := rfl

/- 原文
第十五条　烟花爆竹指定燃放地点由县（区）人民政府设立并向社会公告。
-/

/- 指定地点设立及公告。由县（区）政府设立指定地点并向社会公告。 -/
def designationProcedure15 (countyGovernment publicNotice : Bool) : Bool :=
  countyGovernment && publicNotice
theorem establishmentDoesNotSubstituteForNotice : designationProcedure15 true false = false := rfl
example : designationProcedure15 true true = true := rfl
example : designationProcedure15 false true = false := rfl

/- 原文
第十八条　未成年人燃放烟花爆竹，应当在其监护人或者其他成年人指导下燃放。
-/

/- 未成年人指导要求。未成年人燃放应由监护人或者其他成年人指导。 -/
def meetsGuidance18 (minor guardianGuidance otherAdultGuidance : Bool) : Bool :=
  !minor || guardianGuidance || otherAdultGuidance
theorem adultGuidanceSatisfiesRequirement (g : Bool) :
    meetsGuidance18 true g true = true := by cases g <;> rfl
example : meetsGuidance18 true true false = true := rfl
example : meetsGuidance18 true false false = false := rfl

/- 原文
第十九条　违反本条例第七条、第八条、第九条、第十条、第十一条规定燃放烟花爆竹的，由公安机关责令其停止燃放，并处五百元罚款；构成违反治安管理行为的，依法给予治安管理处罚。
-/

/- 责令停止和罚款。违反第七至十一条燃放，由公安责令停止并处五百元罚款。 -/
def policeMeasures19 (violatedArticle : Nat) : Option (Bool × Nat) :=
  if 7 ≤ violatedArticle && violatedArticle ≤ 11 then some (true, 500) else none
theorem articleTwelveOutsidePenaltyList : policeMeasures19 12 = none := by decide
example : policeMeasures19 7 = some (true, 500) := by decide
example : policeMeasures19 6 = none := by decide

/- 原文
第二十条　违反本条例第十二条规定，国家机关、社会团体、企业事业单位及个体工商户举办庆典活动燃放焰火未经批准的，由公安机关责令停止燃放，对责任单位处一万元罚款。
-/

/- 庆典审批及执法。对本条所列主体在庆典未经批准燃放焰火的情形，公安责令停止燃放，对责任单位罚款一万元。 -/
def celebrationMeasures20 (coveredOrganizer celebrationDisplay approved : Bool) :
    Option (Bool × Nat) :=
  if coveredOrganizer && celebrationDisplay && !approved then some (true, 10000) else none
theorem approvalDefeatsUnapprovedElement :
    celebrationMeasures20 true true true = none := rfl
example : celebrationMeasures20 true true false = some (true, 10000) := rfl
example : celebrationMeasures20 false true false = none := rfl

/- 原文
第二十一条　本条例自2012年1月1日起施行。
-/

/- 施行日。自2012年1月1日起施行，以年月日整数编码比较合法日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced21 (date : Nat) : Bool := decide (20120101 ≤ date)
theorem effectiveDateBoundary :
    hasCommenced21 20120101 = true ∧ hasCommenced21 20111231 = false := by decide
example : hasCommenced21 20120102 = true := by decide
example : hasCommenced21 20111230 = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市烟花爆竹燃放管理条例»
