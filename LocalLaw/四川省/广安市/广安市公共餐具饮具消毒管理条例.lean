import Std

/- 《广安市公共餐具饮具消毒管理条例》
广安市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
-/

namespace LocalLaw.«四川省».«广安市».«广安市公共餐具饮具消毒管理条例»

/- 原文
第一条　为了规范公共餐具、饮具清洗消毒管理，保障食品安全和公众身体健康、安全，根据《中华人民共和国食品安全法》《中华人民共和国传染病防治法》《四川省食品小作坊、小经营店及摊贩管理条例》等法律法规，结合广安市实际，制定本条例。
-/

/- 立法目的。规范管理、保障食品安全及公众健康安全作为并列目标。 -/
def art1 (standardizesManagement protectsFoodSafety protectsPublicHealthAndSafety : Bool) : Bool :=
  standardizesManagement && protectsFoodSafety && protectsPublicHealthAndSafety
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide

/- 原文
第四条　市、县级人民政府统一领导、组织、协调本行政区域的公共餐具饮具清洗消毒监督管理工作及其突发公共卫生事件应对工作，建立健全监督管理协调机制和信息共享机制。
市、县级人民政府应当将餐具饮具集中消毒服务行业发展纳入国民经济和社会发展规划、健康产业专项规划，在选址、用地、入驻产业园区等方面给予支持，指导、协调、扶持其优先发展。
-/

/- 监管协调。市县统一协调工作应建立协调及信息共享机制。 -/
def art4 (municipalOrCountyCoordination mechanismsEstablished : Bool) : Bool :=
  !municipalOrCountyCoordination || mechanismsEstablished
theorem art4TriggeredDuty : art4 true false = false := by decide
example : art4 true true = true := by decide
example : art4 true false = false := by decide

/- 原文
第六条　本条例规定的本市行政区域内公共餐具、饮具清洗消毒管理工作及其突发公共卫生事件应对工作所需经费，由同级人民政府予以保障，依法列入同级预算。
-/

/- 同级预算。管理和应对经费由同级政府保障并依法列入同级预算。 -/
def art6 (coveredExpense sameLevelBudget : Bool) : Bool :=
  !coveredExpense || sameLevelBudget
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide

/- 原文
第二十三条　市、县级卫生行政、食品安全监督管理部门应当按照年度监督管理计划，制定实施方案，组织开展公共餐具、饮具清洗消毒监督检查工作，加强日常监督检查，对清洗、消毒卫生安全风险较高的餐具饮具集中消毒服务单位和餐饮服务提供者进行重点监督，依法查处违法行为。
-/

/- 年度监督管理。市县相关部门依年度计划制定实施方案并组织监督检查。 -/
def art23 (annualOversight planImplementedAndChecksOrganized : Bool) : Bool :=
  !annualOversight || planImplementedAndChecksOrganized
theorem art23TriggeredDuty : art23 true false = false := by decide
example : art23 true true = true := by decide
example : art23 true false = false := by decide

/- 原文
第二十八条　市、县级卫生行政、食品安全监督管理部门应当建立公共餐具饮具清洗消毒卫生安全信用档案，记录日常监督检查结果、违法行为查处等情况，依法向社会公布并实时更新；对有不良信用记录的餐具饮具集中消毒服务单位、餐饮服务提供者增加监督检查频次。
-/

/- 信用档案。不良信用记录触发增加监督检查频次。 -/
def art28 (adverseCreditRecord increasedChecks : Bool) : Bool :=
  !adverseCreditRecord || increasedChecks
theorem art28TriggeredDuty : art28 true false = false := by decide
example : art28 true true = true := by decide
example : art28 true false = false := by decide

/- 原文
第三十条　国家机关及其工作人员违反本条例规定，有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和其他直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任：
（一）依法应当受理的指导、登记、投诉、举报不受理，或者不依法处理的；
（二）未将公共餐具、饮具清洗消毒的监督管理纳入食品安全年度监督管理计划，或者未将公共餐具、饮具清洗消毒突发公共卫生事件应对纳入食品安全事故应急预案的；
（三）未制定食品安全实施方案，或者未组织开展监督检查工作的；
（四）未建立抽查考核制度，或者未开展随机抽查考核的；
（五）未对监督检查有关技术资料进行保密，造成失密、泄密的；
（六）未履行卫生安全教育和管理职责，或者对餐具、饮具集中消毒服务单位和餐饮服务提供者免检的；
（七）未建立抽样检验制度，或者未组织开展抽样检验的；
（八）未建立安全信用档案的；
（九）未建立协调配合机制，或者未实现信息互通、共享的；
（十）在开展指导工作、抽查考核、抽样检验中违规收取费用的；
（十一）未按规定进行信息公开的；
（十二）故意损坏、擅自处理或者侵占当事人财物的；
（十三）其他滥用职权、玩忽职守或者徇私舞弊的。
-/

/- 机关履职。不依法受理依法应当受理的事项时由有权机关责令改正。 -/
def art30 (requiredIntakeUnlawfullyRefused orderedCorrection : Bool) : Bool :=
  !requiredIntakeUnlawfullyRefused || orderedCorrection
theorem art30TriggeredDuty : art30 true false = false := by decide
example : art30 true true = true := by decide
example : art30 true false = false := by decide

/- 原文
第三十五条　违反本条例规定，公共餐具饮具清洗消毒活动中餐厨垃圾处理、污水处理不符合规定的，对违法行为人依照《广安市市容环境卫生条例》《广安市城乡污水处理条例》有关规定处罚。
-/

/- 处罚转介。垃圾或污水处理违规适用所列市容环境卫生及城乡污水处理条例的有关规定。 -/
def art35 (wasteOrWastewaterViolation referredToRelevantOrdinances : Bool) : Bool :=
  !wasteOrWastewaterViolation || referredToRelevantOrdinances
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide

/- 原文
第三十七条　本条例所称群体性聚餐的专业加工服务者，是指应举办者要求上门提供宴席加工服务活动以及承办者采取远程制作加工与现场加工相结合从事群体性聚餐加工服务活动的团队或者个人，如"坝坝宴一条龙"、"家宴服务队"、流动厨师等。
-/

/- 服务者认定。上门加工与远程制作结合现场加工分别为条文列明的服务方式。 -/
def art37 (onSiteAtRequest remoteAndOnSite : Bool) : Bool :=
  onSiteAtRequest || remoteAndOnSite
theorem groupMealServiceModes : art37 false true = true := by decide
example : art37 true false = true := by decide
example : art37 false false = false := by decide

end LocalLaw.«四川省».«广安市».«广安市公共餐具饮具消毒管理条例»


/- 《广安市公共餐具饮具消毒管理条例》
广安市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
-/

namespace LocalLaw.«四川省».«广安市».«广安市公共餐具饮具消毒管理条例».Extra8

/- 原文
第八条　本条例所称集中消毒，是指取得营业执照的餐具、饮具集中消毒服务单位对公共餐具饮具进行集中清洗消毒经营服务的活动。
-/

/- 全文。集中消毒是持照单位对公共餐饮具集中清洗消毒的经营服务。 -/
def centralizedServiceDefinition8 (licensedProvider publicTableware centralizedCleaning centralizedDisinfection commercialService : Bool) : Bool := licensedProvider && publicTableware && centralizedCleaning && centralizedDisinfection && commercialService
theorem centralizedServiceDefinition8Positive : centralizedServiceDefinition8 true true true true true = true := rfl
example : centralizedServiceDefinition8 true true true true true = true := rfl
example : centralizedServiceDefinition8 false true true true true = false := rfl

/- 原文
第十三条　餐具、饮具集中消毒服务单位应当设立卫生质量检验室，配备相应的仪器、设备及检验人员，按照国家有关标准和规定，对消毒后的公共餐具、饮具逐批进行检验，检验合格后方可出厂，并应当随附消毒合格证明。
集中消毒服务单位消毒后公共餐具饮具的批次检验记录、检验报告和消毒合格证明应当真实、完整、有效。
-/

/- 全文。逐批合格后方可出厂，须附证明，检验记录、报告及证明真实完整有效。 -/
def batchReleaseAllowed13 (qualityLab appropriateResources testedBatch passedTest certificateAttached trueCompleteValidRecords : Bool) : Bool := qualityLab && appropriateResources && testedBatch && passedTest && certificateAttached && trueCompleteValidRecords
theorem batchReleaseAllowed13Positive : batchReleaseAllowed13 true true true true true true = true := rfl
example : batchReleaseAllowed13 true true true true true true = true := rfl
example : batchReleaseAllowed13 true true true true false true = false := rfl

/- 原文
第十九条　群体性聚餐的专业加工服务者和从事餐饮服务的食品小作坊、小经营店、摊贩等，自行对公共餐具、饮具清洗消毒的，应当做到无毒、无害、清洁、卫生。
-/

/- 全文。所列持餐服务者自行清洗消毒公共餐饮具，应满足无毒无害和清洁卫生。 -/
def selfCleaningCompliance19 (coveredFoodProvider selfCleans publicTableware nontoxic harmless clean sanitary : Bool) : Bool := coveredFoodProvider && selfCleans && publicTableware && nontoxic && harmless && clean && sanitary
theorem selfCleaningCompliance19Positive : selfCleaningCompliance19 true true true true true true true = true := rfl
example : selfCleaningCompliance19 true true true true true true true = true := rfl
example : selfCleaningCompliance19 true true true true false true true = false := rfl

/- 原文
第三十四条　违反本条例规定，集中消毒后的公共餐具、饮具不符合食品安全国家标准的，由卫生行政部门责令改正，给予警告，并处二万元罚款；情节严重的，责令停产停业，并处五万元罚款。
违反本条例规定，餐具、饮具集中消毒服务单位安排未取得健康证明的人员从事清洗消毒作业的，由卫生行政部门责令改正，处五千元罚款；情节严重的，责令停产停业，并处五万元罚款。
-/

/- 全文。集中消毒餐饮具不达国标，罚2万元并责令改正、警告；安排无健康证明人员作业罚5000元并责令改正；严重者均罚5万元并责令停产停业。 -/
inductive DisinfectionViolation34 where
  | productBelowStandard | uncertifiedWorker
def fineYuan34 (violation : DisinfectionViolation34) (serious : Bool) : Nat :=
  if serious then 50000
  else match violation with
    | .productBelowStandard => 20000
    | .uncertifiedWorker => 5000

def orderCorrection34 (serious : Bool) : Bool := !serious
def orderSuspension34 (serious : Bool) : Bool := !orderCorrection34 serious

theorem foodStandardFine34 : fineYuan34 .productBelowStandard false = 20000 := rfl
example : fineYuan34 .uncertifiedWorker false = 5000 := rfl
example : fineYuan34 .uncertifiedWorker true ≠ 5000 := by decide
example : orderSuspension34 true = true := rfl
example : orderSuspension34 false = false := rfl

end LocalLaw.«四川省».«广安市».«广安市公共餐具饮具消毒管理条例».Extra8
