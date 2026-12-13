import Std

/- 《南京市预防职务犯罪条例》
南京市人民代表大会常务委员会 · 索引公布日 2004-05-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
-/

namespace LocalLaw.«江苏省».«南京市».«南京市预防职务犯罪条例»

/- 原文
第十条　国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位应当成立预防职务犯罪工作领导小组或者确定有关机构，负责预防职务犯罪工作，结合本单位实际制定并组织实施本单位预防职务犯罪的计划、制度和措施。
前款规定单位的主要负责人对本单位预防职务犯罪工作负总责，其他负责人根据分工负直接领导责任。
-/

/- 第十条列举单位的预防职务犯罪内部安排。列举单位须设领导小组或指定有关机构，并结合本单位实际制定和组织实施预防计划、制度和措施。 -/
def preventionArrangementsComplete
    (hasLeadershipGroup designatedOffice tailoredPlan organizedImplementation : Bool) : Bool :=
  (hasLeadershipGroup || designatedOffice) && tailoredPlan && organizedImplementation

theorem measuresMustBeImplemented (group office plan : Bool) :
    preventionArrangementsComplete group office plan false = false := by
  simp [preventionArrangementsComplete]

example : preventionArrangementsComplete false true true true = true := by decide
example : preventionArrangementsComplete false false true true = false := by decide

/- 原文
第十八条　社区居民委员会、村民委员会应当实行社务公开、村务公开制度，落实预防职务犯罪措施，在管理、使用国有资金活动时，应当接受检查、监督。
-/

/- 社区居民委员会、村民委员会的公开、预防和监督义务。社区居民委员会和村民委员会须公开相应事务并落实预防措施。管理或使用国有资金时还须接受检查监督。 -/
def committeeDutiesSatisfied
    (affairsDisclosed preventionImplemented handlesStateFunds acceptsOversight : Bool) : Bool :=
  affairsDisclosed && preventionImplemented && (!handlesStateFunds || acceptsOversight)

theorem publicFundsRequireOversight :
    committeeDutiesSatisfied true true true false = false := by
  rfl

example : committeeDutiesSatisfied true true false false = true := by decide
example : committeeDutiesSatisfied true false true true = false := by decide
example : committeeDutiesSatisfied true true true true = true := by decide

end LocalLaw.«江苏省».«南京市».«南京市预防职务犯罪条例»


/- 《南京市预防职务犯罪条例》
南京市人民代表大会常务委员会 · 索引公布日 2004-05-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
-/

namespace LocalLaw.«江苏省».«南京市».«南京市预防职务犯罪条例».Extra3

/- 原文
第三条　预防职务犯罪应当贯彻标本兼治、综合治理的方针，实行教育、法制、监督相结合，特殊预防与一般预防相结合，专门工作与群众路线相结合的原则。
-/

/- 全文。预防工作同时满足综合治理方针和三项结合原则。 -/
def preventionPrinciples3 (addressesCausesAndSymptoms integratedGovernance educationLawOversight specialAndGeneral professionalAndPublic : Bool) : Bool := addressesCausesAndSymptoms && integratedGovernance && educationLawOversight && specialAndGeneral && professionalAndPublic
theorem preventionPrinciples3Positive : preventionPrinciples3 true true true true true = true := rfl
example : preventionPrinciples3 true true true true true = true := rfl
example : preventionPrinciples3 true true false true true = false := rfl

/- 原文
第二十一条　指导委员会根据需要检查重点单位、行业履行预防职务犯罪职责的情况。
-/

/- 全文。指导委员会根据需要检查重点单位或行业履职情况。 -/
def committeeInspection21 (guidanceCommittee needed keyUnit keySector concernsDuty : Bool) : Bool := guidanceCommittee && needed && (keyUnit || keySector) && concernsDuty
theorem committeeInspection21Positive : committeeInspection21 true true false true true = true := rfl
example : committeeInspection21 true true false true true = true := rfl
example : committeeInspection21 true false false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市预防职务犯罪条例».Extra3
