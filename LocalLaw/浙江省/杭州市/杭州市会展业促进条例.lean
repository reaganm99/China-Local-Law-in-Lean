import Std

/- 《杭州市会展业促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2017-10-16，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市会展业促进条例»

/- 原文
第八条　会展行业协会在会展业主管部门指导下发挥积极作用，提高行业自律水平，主要做好以下工作：
（一）制定行业服务规范，引导会员规范经营；
（二）建立会展业评估体系和诚信体系；
（三）建立会展业统计监测分析体系，统计分析会展业数据，研究会展业发展动态；
（四）建立会展业信息发布平台，及时发布有关信息；
（五）开展会展业人才培训；
（六）协助引进品牌会展企业和会展项目；
（七）协助举办会展活动，协调处理会展活动投诉，维护会展企业合法权益；
（八）其他促进会展业发展的工作。
-/

/- 第三项。统计监测分析工作包括建体系、分析行业数据和研究发展动态 -/
def monitoringWorkComplete (system dataAnalysis trendStudy : Bool) : Bool :=
  system && dataAnalysis && trendStudy

theorem monitoringNeedsTrendStudy (system dataAnalysis : Bool) :
    monitoringWorkComplete system dataAnalysis false = false := by
  cases system <;> cases dataAnalysis <;> decide

example : monitoringWorkComplete true true true = true := by decide
example : monitoringWorkComplete true true false = false := by decide

/- 原文
第二十九条　会展活动期间，公安、市场监管、城市管理、卫生、质量监督等部门应当加强对会展活动的巡查，监督、指导举办单位加强现场及周边的管理和秩序维护，及时处置突发事件或者灾害事故，保护会展各方合法权益。
会展活动期间，市容环卫主管部门可以在会展场馆周边符合设置条件的公共场所划定一定数量宣传品的放置位，用于举办单位临时设置宣传品。
重大会展活动期间，市场监管、知识产权、会展业等部门派员进驻会展场馆，提供服务，加强监管，接受并处理投诉。
-/

/- 第二款。会展期间，市容环卫主管部门可在场馆周边符合条件的公共场所划定临时宣传品放置位 -/
def mayDesignateDisplaySites (eventActive nearVenue publicPlace meetsConditions : Bool) : Bool :=
  eventActive && nearVenue && publicPlace && meetsConditions

theorem displaySitesRequireActiveEvent (nearVenue publicPlace meetsConditions : Bool) :
    mayDesignateDisplaySites false nearVenue publicPlace meetsConditions = false := by
  rfl

example : mayDesignateDisplaySites true true true true = true := by decide
example : mayDesignateDisplaySites true true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市会展业促进条例»
