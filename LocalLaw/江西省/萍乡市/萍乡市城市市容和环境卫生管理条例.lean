import Std

/- 《萍乡市城市市容和环境卫生管理条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2019-04-15，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市城市市容和环境卫生管理条例»

/- 原文
第二条　本条例适用于本市城市规划区和县级以上人民政府划定并公布实施城市管理的区域。
-/

/- 条例地域范围。本市城市规划区适用，其他区域须由县级以上政府划定并公布实施城市管理 -/
def ordinanceApplies (cityPlanningArea eligibleGovernment designated published : Bool) : Bool := cityPlanningArea || (eligibleGovernment && designated && published)
theorem ordinanceAppliesPositive : ordinanceApplies false true true true = true := by decide
example : ordinanceApplies false true true true = true := by decide
example : ordinanceApplies false true true false = false := by decide

/- 原文
第三条　城市市容和环境卫生管理遵循以人为本、政府主导、属地管理、公众参与的原则。
-/

/- 政府与公众原则。城市市容和环境卫生管理遵循政府主导及公众参与原则 -/
def managementPrinciples (governmentLeads publicParticipates : Bool) : Bool := governmentLeads && publicParticipates
theorem managementPrinciplesPositive : managementPrinciples true true = true := by decide
example : managementPrinciples true true = true := by decide
example : managementPrinciples true false = false := by decide

/- 原文
第十六条　临街商铺经营者不得超出其经营场地建（构）筑物外墙进行店外经营、作业或者堆放、晾晒物品，不得在城市道路路缘处设置接坡，不得在人行道上设置地锁、水泥墩、栅栏等障碍物。
-/

/- 临街店铺的店外经营。临街商铺经营者不得超出经营场地建构筑物外墙开展经营 -/
def outsideTradeForbidden (streetfrontOperator beyondOuterWall conductsTrade : Bool) : Bool := streetfrontOperator && beyondOuterWall && conductsTrade
theorem outsideTradeForbiddenPositive : outsideTradeForbidden true true true = true := by decide
example : outsideTradeForbidden true true true = true := by decide
example : outsideTradeForbidden true false true = false := by decide

/- 原文
第四十八条　拒绝履行行政处罚决定或者一年以内受到同类行政处罚三次以上的，其违法信息应当纳入行业监管体系和社会信用体系，但是适用简易程序作出的行政处罚除外。
-/

/- 违法信息纳入监管及信用体系。拒绝履行行政处罚决定或一年内受到同类行政处罚至少三次时纳入，简易程序处罚除外 -/
def recordViolation (refused simplified : Bool) (sameTypeWithinYear : Nat) : Bool :=
  !simplified && (refused || decide (3 ≤ sameTypeWithinYear))
theorem threePenaltiesReachThreshold : recordViolation false false 3 = true := by decide
example : recordViolation false false 2 = false := by decide
example : recordViolation true false 0 = true := by decide
example : recordViolation true true 3 = false := by decide

/- 原文
第五十条　本条例中下列用语的含义:
（一）城市公共场地，是指城市道路主次干道两侧、城市水域、人行天桥、地下通道、影剧院、体育场（馆）、公园、广场、车站、公共绿地、人防工程、城市空闲地等供公众从事社会活动的各类室外场所。
（二）城市公共设施，是指设置在城市道路和城市公共场地的交通、电力、通讯、邮政、消防、公益、环卫、生活服务、文体休闲等设施。
（三）海绵城市设施，是指为了落实海绵城市建设理念，在城市公共场地设置的具有对雨水的吸纳、渗蓄和缓释作用，能有效控制雨水径流，实现自然积存、自然渗透和自然净化的透水路面、下沉式绿地、蓄水池、植草沟、生物滞留设备、雨水罐、混凝土水池、绿化屋面、雨水湿地等设施。
（四）市容和环境卫生专项规划，是指环境卫生设施专项规划、停车设施设置专项规划、户外广告设施专项规划、城市照明专项规划、城市绿地专项规划、排水专项规划、地下综合管廊专项规划等。
-/

/- 第一项的公园实例。供公众从事社会活动的室外公园归入城市公共场地 -/
def parkPublicSite (isPark outdoors publicSocialUse : Bool) : Bool := isPark && outdoors && publicSocialUse
theorem parkPublicSitePositive : parkPublicSite true true true = true := by decide
example : parkPublicSite true true true = true := by decide
example : parkPublicSite true true false = false := by decide

/- 原文
第五十一条　本条例自2019年7月1日起施行。
— 2 —
— 3 —
-/

/- 施行日。以 YYYYMMDD 自然数表示有效公历日期，施行起点为2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def afterCommencement (date : Nat) : Bool := decide (20190701 ≤ date)
theorem commencementBoundary :
    afterCommencement 20190701 = true ∧ afterCommencement 20190630 = false := by decide
example : afterCommencement 20190701 = true := by decide
example : afterCommencement 20190630 = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市城市市容和环境卫生管理条例»
