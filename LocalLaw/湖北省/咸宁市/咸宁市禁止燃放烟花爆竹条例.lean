import Std

/- 《咸宁市禁止燃放烟花爆竹条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2017-11-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市禁止燃放烟花爆竹条例»

/- 原文
第一条　为了保障公共安全和人身、财产安全，保护生态环境，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例兼顾公共、人身、财产安全和生态环境。 -/
def listedPurpose (n : Nat) : Bool := n < 4
theorem purposes_include_environment : listedPurpose 3 = true := by decide
example : listedPurpose 0 = true := by decide
example : listedPurpose 4 = false := by decide

/- 原文
第二条　本条例所称烟花爆竹，是指能产生烟、光、声的各种烟花、鞭炮及礼花弹等具有易燃易爆危险的物品。
-/

/- 法定定义。以产生烟、光、声且具有易燃易爆危险作为所列物品的特征。 -/
def listedCharacteristics (smoke light sound hazard : Bool) : Bool := smoke && light && sound && hazard
theorem definition_requires_hazard : listedCharacteristics true true true false = false := by decide
example : listedCharacteristics true true true true = true := by decide
example : listedCharacteristics true false true true = false := by decide

/- 原文
第三条　本市下列区域禁止燃放烟花爆竹：
（一）咸安区泉都大道、太乙大道、嫦娥大道、巨宁大道、107国道和常横线围合的区域，以及区人民政府确定并公告的其他区域；
（二）嘉鱼县、赤壁市、通城县、崇阳县、通山县人民政府在各自行政区域内确定并公告的区域。
在禁止燃放烟花爆竹的区域，县（市、区）人民政府应当统一设置警示标识。
-/

/- 禁放区域的认定与警示。法定围合区及主管县级政府依法确定并公告的区域属于禁放区，应统一设警示标识。 -/
def requiresWarningSign (withinStatutoryBoundary determinedByCompetentGovernment announced : Bool) : Bool := withinStatutoryBoundary || (determinedByCompetentGovernment && announced)
theorem designation_requires_notice : requiresWarningSign false true false = false := by decide
example : requiresWarningSign false true true = true := by decide
example : requiresWarningSign false false true = false := by decide

/- 原文
第四条　任何单位或者个人不得在禁止燃放烟花爆竹的区域生产、经营、储存烟花爆竹。
-/

/- 区域内的行为禁止。禁放区内禁止单位和个人从事生产、经营或储存。 -/
def prohibitedActivity (inZone production sale storage : Bool) : Bool := inZone && (production || sale || storage)
theorem storage_in_zone_prohibited : prohibitedActivity true false false true = true := by decide
example : prohibitedActivity true true false false = true := by decide
example : prohibitedActivity false true true true = false := by decide

/- 原文
第五条　本条例由市人民政府组织实施。
县（市、区）人民政府、咸宁高新技术产业开发区管理委员会负责管辖区域的禁止燃放烟花爆竹工作。
公安部门是禁止燃放烟花爆竹工作的主管部门。安全生产监督管理、工商行政管理、质量技术监督、环境保护、城市管理、民政等部门和供销合作社按照各自职责，做好禁止燃放烟花爆竹的相关工作。
-/

/- 实施和主管职责。市人民政府组织实施，公安部门主管禁放工作。 -/
inductive Authority5 where
  | city | police | other
def organizes : Authority5 → Bool
  | .city => true
  | _ => false
def supervises : Authority5 → Bool
  | .police => true
  | _ => false
theorem city_organizes_police_supervises : organizes .city = true ∧ supervises .police = true := by decide
example : supervises .police = true := by decide
example : organizes .police = false := by decide

/- 原文
第六条　镇（乡）人民政府、街道办事处负责管理所辖区域的禁止燃放烟花爆竹工作。
居（村）民委员会、物业服务企业做好禁止燃放烟花爆竹的宣传、巡查、告知、劝阻等工作。
-/

/- 基层属地管理。镇乡政府和街道办事处负责管理所辖区域的禁放工作。 -/
inductive Authority6 where
  | township | street | committee
def managesLocally (within : Bool) : Authority6 → Bool
  | .township | .street => within
  | .committee => false
theorem street_management_is_territorial : managesLocally false .street = false := by decide
example : managesLocally true .township = true := by decide
example : managesLocally true .committee = false := by decide

/- 原文
第七条　国家机关、社会团体、企业事业单位及其他组织，负责本单位禁止燃放烟花爆竹的宣传教育和管理工作。
烟花爆竹相关行业协会应当加强行业自律，配合政府及相关部门做好禁止燃放烟花爆竹工作。
学校应当将禁止燃放烟花爆竹的规定纳入宣传教育的内容。
广播、电视、报刊、网络等媒体应当开展禁止燃放烟花爆竹的公益宣传。
未成年人的监护人对未成年人遵守本条例负有管理和教育责任。
-/

/- 学校宣传教育。学校应当将禁放规定纳入宣传教育内容。 -/
def schoolEducationOmission (isSchool includesRules : Bool) : Bool := isSchool && !includesRules
theorem school_must_include_rules : schoolEducationOmission true false = true := by decide
example : schoolEducationOmission true false = true := by decide
example : schoolEducationOmission true true = false := by decide

/- 原文
第八条　禁止燃放烟花爆竹工作纳入社会治安综合治理目标管理。
-/

/- 目标管理。禁放工作纳入社会治安综合治理目标管理。 -/
inductive Matter8 where
  | fireworksBan | unrelated
def includedByArt8 : Matter8 → Bool
  | .fireworksBan => true
  | .unrelated => false
theorem ban_in_management_targets : includedByArt8 .fireworksBan = true := by decide
example : includedByArt8 .fireworksBan = true := by decide
example : includedByArt8 .unrelated = false := by decide

/- 原文
第十条　在禁止燃放烟花爆竹的区域，从事婚庆、宴席、殡仪等服务的经营者应当告知服务对象禁止燃放烟花爆竹的规定，不得为其提供燃放烟花爆竹的服务，对其燃放烟花爆竹的行为应当予以劝阻，劝阻无效的，应当及时向公安部门报告。
-/

/- 经营者报告程序。禁放区域内的相关服务经营者劝阻燃放无效后，应及时向公安部门报告。 -/
def mustReportToPolice (inZone coveredOperator failedDissuasion : Bool) : Bool := inZone && coveredOperator && failedDissuasion
theorem report_requires_failed_dissuasion : mustReportToPolice true true false = false := by decide
example : mustReportToPolice true true true = true := by decide
example : mustReportToPolice false true true = false := by decide

/- 原文
第十三条　在禁止燃放烟花爆竹的区域，生产、经营、储存烟花爆竹的，由安全生产监督管理、公安等部门依法处理。
-/

/- 行政处理触发条件。在禁放区域内有生产、经营或储存行为的，由有关部门依法处理。 -/
def triggersDepartmentHandling (inZone production business storage : Bool) : Bool := inZone && (production || business || storage)
theorem storage_triggers_handling : triggersDepartmentHandling true false false true = true := by decide
example : triggersDepartmentHandling true false true false = true := by decide
example : triggersDepartmentHandling true false false false = false := by decide

/- 原文
第十四条　负有禁止燃放烟花爆竹管理职责的单位及其工作人员，有下列行为之一的，由其主管单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:
（一）不履行禁止燃放烟花爆竹管理职责的；
（二）对举报不受理、不及时调查处理的；
（三）违法实施行政处罚的；
（四）其他滥用职权、玩忽职守、徇私舞弊的。
-/

/- 责令改正。负有管理职责的主体存在条列违法失职行为时，由主管单位或监察机关责令改正。 -/
def correctionRequired (hasDuty nonperformance reportMismanagement unlawfulPenalty misconduct : Bool) : Bool := hasDuty && (nonperformance || reportMismanagement || unlawfulPenalty || misconduct)
theorem management_failure_triggers_correction : correctionRequired true true false false false = true := by decide
example : correctionRequired true false true false false = true := by decide
example : correctionRequired false true false false false = false := by decide

/- 原文
第十六条　在禁止燃放烟花爆竹的区域，使用电子鞭炮、电子礼炮的，参照本条例执行。
-/

/- 区域内参照执行。禁放区内使用电子鞭炮或电子礼炮时参照执行。 -/
def appliesByReference (inZone electronicFirecracker electronicSalute : Bool) : Bool := inZone && (electronicFirecracker || electronicSalute)
theorem electronic_salute_covered_in_zone : appliesByReference true false true = true := by decide
example : appliesByReference true true false = true := by decide
example : appliesByReference false true true = false := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市禁止燃放烟花爆竹条例»
