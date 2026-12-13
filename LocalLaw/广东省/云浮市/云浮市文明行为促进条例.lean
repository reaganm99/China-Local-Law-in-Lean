import Std

/- 《云浮市文明行为促进条例》
云浮市人民代表大会常务委员会 · 索引公布日 2022-05-09，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市文明行为促进条例»

/- 原文
第十一条　在维护市容与环境方面，自觉遵守下列规定：
（一）不得违反规定在城市建成区私搭乱建；
（二）维护市容整洁，不得随意涂写、刻画、粘贴、喷涂，不得污损公共场所标示物;
（三）不得擅自占用城市道路、人行过街桥、人行地下过街通道及其他公共场所堆物堆料、摆摊设点；经批准临时占用城市道路、广场等公共场所举办文化、商业等活动的，应当保持公共场所整洁，举办单位应当按照要求设置环境卫生设施，及时清除产生的垃圾等废弃物，活动结束时清除设置的设施；
（四）牌匾、橱窗、条幅、电子屏标语及商业广告等应该用语规范、内容文明；
（五）规范有序停放机动车与非机动车，不得妨碍其他车辆和行人通行；不得使用地锁、地桩、其他物品占用公共停车泊位；
（六）爱护花草树木，未经允许不得采摘花果、攀折树枝；
（七）其他维护市容与环境的文明行为规范。
-/

/- 第三项，经批准临时占用公共场所举办活动。举办单位应按要求设置环卫设施、及时清除废弃物，并在活动结束时撤除设置的设施 -/
def eventCleanupCompliant (facilitiesProvided wasteRemovedOnTime eventEnded facilitiesRemoved : Bool) : Bool :=
  facilitiesProvided && wasteRemovedOnTime && (!eventEnded || facilitiesRemoved)

theorem eventEndRequiresRemoval (provided timely : Bool) :
    eventCleanupCompliant provided timely true false = false := by
  cases provided <;> cases timely <;> decide

example : eventCleanupCompliant true true false false = true := by decide
example : eventCleanupCompliant true true true false = false := by decide

/- 原文
第十二条　在维护住宅小区公共文明方面，自觉遵守下列规定：
（一）合理使用公共区域，不得占用公用设施，不得在楼道等公共区域堆放杂物，不得占用公共绿地种植私人作物，不得占用、堵塞、封闭消防通道和疏散通道；
（二）从事娱乐、健身、装修等活动时，遵守作业、作
息时间和环境噪声管理有关规定；
（三）不得在公共区域内擅自设置地桩、地锁或者其他障碍物；
（四）禁止从建筑物中抛掷物品；
（五）其他住宅小区文明行为规范。
-/

/- 第三项，住宅小区公共区域。禁止在公共区域擅自设置地桩、地锁或其他障碍物 -/
def unauthorizedObstacle (inCommonArea obstacleInstalled authorized : Bool) : Bool :=
  inCommonArea && obstacleInstalled && !authorized

theorem authorizationPreventsObstacleViolation (commonArea installed : Bool) :
    unauthorizedObstacle commonArea installed true = false := by
  cases commonArea <;> cases installed <;> decide

example : unauthorizedObstacle true true false = true := by decide
example : unauthorizedObstacle false true false = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市文明行为促进条例»
