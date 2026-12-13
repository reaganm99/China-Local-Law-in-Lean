import Std

/- 《济南市城乡规划条例》
济南市人民代表大会常务委员会 · 索引公布日 2017-03-29，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
-/

namespace LocalLaw.«山东省».«济南市».«济南市城乡规划条例»

/- 原文
第十六条　村庄规划的强制性内容包括：禁止和限制建设的地域范围，规划建设用地规模，交通设施、基础设施和公共服务设施用地，自然与历史文化遗产保护等。
-/

/- 全文。村庄规划强制内容包含限禁建范围、用地规模、设施用地和遗产保护。 -/
def villagePlanMandatory16 (prohibitionAndRestrictions landScale facilityLand naturalAndCulturalHeritage : Bool) : Bool := prohibitionAndRestrictions && landScale && facilityLand && naturalAndCulturalHeritage
theorem villagePlanMandatory16Positive : villagePlanMandatory16 true true true true = true := rfl
example : villagePlanMandatory16 true true true true = true := rfl
example : villagePlanMandatory16 true false true true = false := rfl

/- 原文
第二十一条　修建性详细规划内容包括：建设条件分析、空间布局、日照分析、景观设计、交通组织方案和设计、市政工程管线规划设计、管线综合和竖向规划设计等。
-/

/- 全文。修建性详规包括条件分析、布局日照景观、交通和管线及竖向设计。 -/
def detailedConstructionPlanning21 (conditions layout daylight landscape traffic utilities verticalDesign : Bool) : Bool := conditions && layout && daylight && landscape && traffic && utilities && verticalDesign
theorem detailedConstructionPlanning21Positive : detailedConstructionPlanning21 true true true true true true true = true := rfl
example : detailedConstructionPlanning21 true true true true true true true = true := rfl
example : detailedConstructionPlanning21 true true false true true true true = false := rfl

/- 原文
第九十七条　本条例规定的行政机关实施行政审批管理的期限以工作日计算，不含法定节假日。本条例规定的公示公告期限，按照自然日连续计算。
-/

/- 全文。审批期限以工作日计，公示公告以连续自然日计。 -/
def statutoryDayCounts97 (approvalDeadline workingDay legalHoliday : Bool) : Bool :=
  !approvalDeadline || (workingDay && !legalHoliday)
theorem noticeCountsHoliday97 : statutoryDayCounts97 false false true = true := rfl
example : statutoryDayCounts97 true true false = true := rfl
example : statutoryDayCounts97 true false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市城乡规划条例»
