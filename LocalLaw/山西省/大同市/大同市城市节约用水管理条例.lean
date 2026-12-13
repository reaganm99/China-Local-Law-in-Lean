import Std

/- 《大同市城市节约用水管理条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287659fe3444
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市节约用水管理条例»

/- 原文
第十七条　用水单位和个人未经市城市节约用水行政主管部门审核批准不得擅自增加、转让用水计划指标和改变用水计划规定的用水性质。
-/

/- 用水计划限制。未经审核批准，不得擅自增加或转让指标或改变用水性质 -/
def prohibitedPlanChange (approved increase transfer changeUse : Bool) : Bool :=
  !approved && (increase || transfer || changeUse)

theorem unapprovedTransferProhibited (increase changeUse : Bool) :
    prohibitedPlanChange false increase true changeUse = true := by
  simp [prohibitedPlanChange]

example : prohibitedPlanChange false false false true = true := by decide
example : prohibitedPlanChange true true true true = false := by decide

/- 原文
第二十五条　积极开展污水资源化的研究和开发，加强对不同层次净化污水处理设施的建设，提高净化污水利用率。
符合以下条件的单位，应当建设中水设施，积极利用中水：
（一）宾（旅）馆、饭店、商店、公寓、综合服务楼及高层住宅等建筑面积在二万平方米以上的；
（二）机关、科研单位、大专院校和大型综合型文化、体育设施的建筑面积在三万平方米以上的；
（三）住宅小区规划人口在三万人以上（或者中水回用量每日在七百五十立方米以上）的；
（四）其他具备使用中水条件的。
-/

/- 第三项住宅小区中水设施。住宅小区规划人口达到三万人或每日中水回用量达到七百五十立方米即触发设施建设和利用要求 -/
def residentialReuseRequired (population dailyReuse : Nat) : Bool :=
  decide (30000 ≤ population) || decide (750 ≤ dailyReuse)

theorem dailyReuseSuffices (population dailyReuse : Nat) (threshold : 750 ≤ dailyReuse) :
    residentialReuseRequired population dailyReuse = true := by
  simp [residentialReuseRequired, threshold]

example : residentialReuseRequired 30000 749 = true := by decide
example : residentialReuseRequired 29999 749 = false := by decide

end LocalLaw.«山西省».«大同市».«大同市城市节约用水管理条例»
