import Std

/- 《泉州市晋江洛阳江流域水环境保护条例》
泉州市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市晋江洛阳江流域水环境保护条例»

/- 原文
第二条　本条例适用于本市行政区域内晋江、洛阳江流域的规划、保护和污染防治。法律、法规对流域水生态环境保护另有规定的，从其规定。
本条例所称晋江流域，系指晋江源头至虫寻埔枪城出海口所有干支流的集水范围，包含外引工程龙门滩水库流域；所称洛阳江流域，系指洛阳江源头至洛阳桥闸出海口所有干支流的集水范围。
本条例所称晋江流域上游地区，系指晋江金鸡拦河闸以上地区。
-/

/- 本市行政区域内流域规划、保护及污染防治。市域内的晋江或洛阳江流域相关事项纳入适用范围，另有规定时优先适用 -/
inductive Catchment where
  | jinjiang | longmentan | luoyang | other
def localRuleApplies (inCity coveredActivity overridingRule : Bool) (area : Catchment) : Bool :=
  inCity && coveredActivity && !overridingRule &&
    (match area with | .other => false | _ => true)
theorem reservoirHasPriorityRule (inCity coveredActivity : Bool) :
    localRuleApplies inCity coveredActivity true .longmentan = false := by
  simp [localRuleApplies]
example : localRuleApplies true true false .longmentan = true := by decide
example : localRuleApplies true true false .other = false := by decide

/- 原文
第六条　晋江、洛阳江流域水生态环境保护实行河湖长制，健全市、县、乡三级河湖长责任体系，分级分段组织领导本行政区域内晋江、洛阳江流域的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
健全河湖长巡河制度，定期开展河湖长巡河活动，协调解决涉河湖重大问题。
-/

/- 河湖长责任体系与巡河制度。覆盖市、县、乡三级责任并安排定期巡河 -/
def completesRiverChiefSystem (city county township regularPatrol : Bool) : Bool :=
  city && county && township && regularPatrol
theorem townshipRequired (city county regularPatrol : Bool) :
    completesRiverChiefSystem city county false regularPatrol = false := by
  simp [completesRiverChiefSystem]
example : completesRiverChiefSystem true true true true = true := by decide
example : completesRiverChiefSystem true true true false = false := by decide

/- 原文
第十五条　在饮用水水源准保护区内禁止从事下列行为：
（一）设置排污口；
（二）破坏湿地、毁林开荒、损害植被等破坏水环境生态平衡的行为；
（三）设置易溶性、有毒有害废弃物暂存和转运站；
（四）新建、扩建其他对水体污染严重或者改建增加排污量的建设项目；
（五）使用含磷洗涤剂、高残留农药，滥用化肥；
（六）法律、法规禁止的其他行为。
在饮用水水源二级保护区内除准保护区规定的禁止行为外，还禁止从事下列行为：
（一）新建、改建、扩建其他排放污染物的建设项目；
（二）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（三）设立装卸垃圾、粪便、油类和有毒有害物品的码头；
（四）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（五）建设畜禽养殖场、养殖小区；
（六）修建墓地；
（七）法律、法规禁止的其他行为。
在饮用水水源一级保护区内除准保护区、二级保护区规定的禁止行为外，还禁止从事下列行为：
（一）网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）堆置、存放和填埋工业废渣、城乡垃圾、粪便或者其他废弃物；
（四）法律、法规禁止的其他行为。
-/

/- 饮用水水源保护区禁止行为的累加。准保护区禁止设置排污口，二级追加修建墓地，一级追加游泳 -/
inductive WaterZone where
  | quasi | secondary | primary
inductive WaterActivity where
  | installOutlet | buildCemetery | swim
def selectedActivityProhibited : WaterZone → WaterActivity → Bool
  | _, .installOutlet => true
  | .secondary, .buildCemetery => true
  | .primary, _ => true
  | _, _ => false
theorem outletBannedInEveryZone (zone : WaterZone) :
    selectedActivityProhibited zone .installOutlet = true := by
  cases zone <;> rfl
example : selectedActivityProhibited .primary .buildCemetery = true := by decide
example : selectedActivityProhibited .secondary .swim = false := by decide

/- 原文
第三十条　本条例自2020年1月1日起施行。
-/

/- 施行日。以年月日编码比较2020年1月1日施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterOriginalStart (year month day : Nat) : Bool :=
  decide (20200101 ≤ year * 10000 + month * 100 + day)
theorem startDateIncluded : onOrAfterOriginalStart 2020 1 1 = true := by decide
example : onOrAfterOriginalStart 2020 1 2 = true := by decide
example : onOrAfterOriginalStart 2019 12 31 = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市晋江洛阳江流域水环境保护条例»
