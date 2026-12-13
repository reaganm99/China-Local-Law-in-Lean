import Std

/- 《朔州市森林资源管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例»

/- 原文
第二十三条　在符合公益林生态区位保护要求和不影响公益林生态功能的前提下，经科学论证，可以适度开展林下种植、养殖、采集加工以及森林旅游等非木质资源开发利用，法律法规规定禁止开发的区域除外。
县（市、区）人民政府应当根据本行政区域公益林林地资源状况和农民种养传统，制定林下经济发展负面清单，合理确定林下经济发展的产业类别、规模以及利用强度。
-/

/- 公益林非木质资源适度开发利用。建模生态区位保护要求、生态功能不受影响、科学论证、适度开发和禁止开发区域例外。 -/
def moderateDevelopmentAllowed (locationProtected functionUnaffected scientificallyReviewed moderate prohibitedArea : Bool) : Bool :=
  locationProtected && functionUnaffected && scientificallyReviewed && moderate && !prohibitedArea

theorem prohibitedAreaExcludesDevelopment (locationProtected functionUnaffected scientificallyReviewed moderate : Bool) :
    moderateDevelopmentAllowed locationProtected functionUnaffected scientificallyReviewed moderate true = false := by
  simp [moderateDevelopmentAllowed]

example : moderateDevelopmentAllowed true true true true false = true := by decide
example : moderateDevelopmentAllowed true true false true false = false := by decide
example : moderateDevelopmentAllowed true true true true true = false := by decide

/- 原文
第四十二条　违反本条例规定，未完成更新造林任务的，由市、县（市、区）人民政府林业主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 未完成更新造林任务的罚款。建模责令限期完成后逾期未完成时可处的罚款上限，金额与费用采用相同单位。 -/
def fineWithinProvision (unfinishedAfterDeadline : Bool) (cost fine : Nat) : Bool :=
  unfinishedAfterDeadline && decide (fine ≤ 2 * cost)

theorem twiceCostIsWithinFineCeiling (cost : Nat) :
    fineWithinProvision true cost (2 * cost) = true := by
  simp [fineWithinProvision]

example : fineWithinProvision true 100 200 = true := by decide
example : fineWithinProvision true 100 201 = false := by decide
example : fineWithinProvision false 100 100 = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例»


/- 《朔州市森林资源管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例».Extra28

/- 原文
第二十八条　禁止对公益林进行抚育、更新和改造以外的采伐，因科研或者实验、防治林业有害生物、建设护林防火设施、营造生物防火隔离带、遭受自然灾害等需要的除外。
-/

/- 公益林采伐的禁止和例外。抚育更新改造以外的公益林采伐禁止，法定特殊需求除外 -/
def publicBenefitForestLoggingBan (publicBenefitForest logging tendingRenewalOrTransformation statutoryException : Bool) : Bool :=
  publicBenefitForest && logging && !tendingRenewalOrTransformation && !statutoryException

theorem publicBenefitForestLoggingBanBoundary :
    publicBenefitForestLoggingBan true true false false = true ∧ publicBenefitForestLoggingBan true true true false = false := by decide

example : publicBenefitForestLoggingBan true true false false = true := by decide
example : publicBenefitForestLoggingBan true true true false = false := by decide

/- 原文
第二十九条　禁止采伐自然保护区的林木，因防治林业有害生物、森林防火、维护主要保护对象生存环境、遭受自然灾害等特殊情况必须采伐的除外。
-/

/- 自然保护区林木采伐的禁止和例外。保护区林木禁止采伐，法定特殊情况必须采伐的除外 -/
def natureReserveLoggingBan (treeInNatureReserve logging statutoryEmergency necessaryHarvest : Bool) : Bool :=
  treeInNatureReserve && logging && !(statutoryEmergency && necessaryHarvest)

theorem natureReserveLoggingBanBoundary :
    natureReserveLoggingBan true true true false = true ∧ natureReserveLoggingBan true true true true = false := by decide

example : natureReserveLoggingBan true true true false = true := by decide
example : natureReserveLoggingBan true true true true = false := by decide

/- 原文
第三十四条　除开展林业有害生物防治、森林防火、生态保护和修复重大工程、科学研究、公共安全隐患整治等特殊需要，以及经依法批准使用林地外，禁止采挖以下区域或者类型的林木：
（一）古树名木；
（二）名胜古迹和革命纪念地的林木；
（三）国家和省设立的林木种质资源保存库和良种基地内的林木；
（四）坡度35度以上林地上的林木；
（五）法律、法规和国务院林业主管部门规定禁止采挖的其他林木。
-/

/- 古树名木等采挖限制。对古树名木等条列对象禁止采挖，法定特殊需要和依法批准使用林地除外 -/
def protectedTreeExcavationBan (coveredTree excavation specialStatutoryNeed approvedForestLandUse : Bool) : Bool :=
  coveredTree && excavation && !specialStatutoryNeed && !approvedForestLandUse

theorem protectedTreeExcavationBanBoundary :
    protectedTreeExcavationBan true true false false = true ∧ protectedTreeExcavationBan true true true false = false := by decide

example : protectedTreeExcavationBan true true false false = true := by decide
example : protectedTreeExcavationBan true true true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例».Extra28
