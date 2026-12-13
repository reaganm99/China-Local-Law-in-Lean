import Std

/- 《汉中市青木川历史文化名镇保护条例》
汉中市人民代表大会常务委员会 · 索引公布日 2026-01-20，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市青木川历史文化名镇保护条例»

/- 原文
第五条　公民、法人和其它组织对违反本条例的行为，有权投诉和举报。相关部门接到投诉和举报后，应按规定进行处理并反馈处理结果。
-/

/- 部门接到投诉举报后的义务。相关部门接到投诉或者举报后须按规定处理并反馈处理结果 -/
def complaintResponse (handledAsRequired resultCommunicated : Bool) : Bool :=
  handledAsRequired && resultCommunicated
theorem complaintResponseRejectsMissingResultcommunicated (handledAsRequired : Bool) :
    complaintResponse handledAsRequired false = false := by
  simp [complaintResponse]
example : complaintResponse true true = true := by decide
example : complaintResponse true false = false := by decide

/- 原文
第十条　在青木川名镇环境协调区保护范围内，禁止下列活动：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用或者破坏保护规划确定保留的园林绿地、河湖水系、道路桥梁、古树名木、古井泉水及其他历史环境要素等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等。
-/

/- 环境协调区第二项保护对象。禁止占用或破坏保护规划确定保留的历史环境要素 -/
def environmentFeatureProhibited
    (coordinationZone retainedInPlan occupied damaged : Bool) : Bool :=
  coordinationZone && retainedInPlan && (occupied || damaged)
theorem unlistedFeatureOutsideClause (zone occupied damaged : Bool) :
    environmentFeatureProhibited zone false occupied damaged = false := by
  simp [environmentFeatureProhibited]
example : environmentFeatureProhibited true true true false = true := by decide
example : environmentFeatureProhibited false true true false = false := by decide

/- 原文
第十一条　在青木川名镇建设控制地带保护范围内，禁止下列活动：
（一）本条例第十条所列的行为；
（二）在历史建筑上刻划、涂污；
（三）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
（四）拆卸、转让、损毁历史建筑的构件；
（五）擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
（六）修建损害传统格局和历史风貌的建筑物、构筑物或其他设施；
（七）随意更改老地名，擅自设置、拆除、移动、涂改、遮挡、损毁地名标志；
（八）未经批准在建筑物屋顶或者外立面擅自使用反光材料，或安装使用影响名镇历史风貌的太阳能、水箱、水塔、烟囱、卷闸门（窗）、幕墙、遮阳棚、通信和电力设备等设施；
（九）在街巷道路两侧安装和设置不符合规划要求的户外广告设施、店铺招牌；
（十）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出噪声的方法进行广告宣传；
-/

/- 建设控制地带第九项广告及招牌。禁止在街巷道路两侧设置不符合规划要求的户外广告设施或店铺招牌 -/
def roadsideSignProhibited
    (controlZone besideStreet advertisingOrShopSign compliesWithPlan : Bool) : Bool :=
  controlZone && besideStreet && advertisingOrShopSign && !compliesWithPlan
theorem plannedSignsOutsideClause (zone besideStreet sign : Bool) :
    roadsideSignProhibited zone besideStreet sign true = false := by
  simp [roadsideSignProhibited]
example : roadsideSignProhibited true true true false = true := by decide
example : roadsideSignProhibited true true true true = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市青木川历史文化名镇保护条例»
