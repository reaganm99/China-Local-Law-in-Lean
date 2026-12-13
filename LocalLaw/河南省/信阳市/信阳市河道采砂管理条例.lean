import Std

/- 《信阳市河道采砂管理条例》
信阳市人民代表大会常务委员会 · 索引公布日 2019-11-01，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市河道采砂管理条例»

/- 原文
第十二条　下列区域为禁采区：
（一）饮用水水源保护区、自然保护区、风景名胜区、湿地公园、森林公园、地质公园；
（二）水产种质资源保护区的核心区；
（三）河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、航道设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围；
（四）河道顶冲段、险工、险段、护堤地；
（五）公路、铁路、桥梁、码头、浮桥、渡口、航道、过河电缆、管道、隧道等工程及其附属设施安全保护范围；
（六）其他依法禁止采砂的区域。
-/

/- 禁采区域的六类条件。符合列举类型或其他依法禁采区域条件之一，即归入禁采区。 -/
def sandClosedArea (protectedArea aquaticCore waterworksBuffer riverRiskZone transportBuffer otherLaw : Bool) : Bool :=
  protectedArea || aquaticCore || waterworksBuffer || riverRiskZone || transportBuffer || otherLaw

theorem aquatic_core_is_closed (a w r t o : Bool) :
    sandClosedArea a true w r t o = true := by
  simp [sandClosedArea]

example : sandClosedArea false false false false true false = true := by decide
example : sandClosedArea false false false false false false = false := by decide

/- 原文
第十三条　下列时段为禁采期：
（一）主汛期；
（二）河道达到或者超过警戒水位时，水库达到或者超过汛期限制水位时；
（三）其他依法禁止采砂的时段。
-/

/- 禁采时段及水位临界值。主汛期、河道水位不低于警戒水位、水库水位不低于汛期限制水位或其他依法禁采时段均触发禁采。 -/
def sandClosedPeriod (mainFlood otherLaw : Bool) (river warning reservoir floodLimit : Int) : Bool :=
  mainFlood || decide (warning ≤ river) || decide (floodLimit ≤ reservoir) || otherLaw

theorem river_at_warning_closes (mainFlood otherLaw : Bool) (warning reservoir floodLimit : Int) :
    sandClosedPeriod mainFlood otherLaw warning warning reservoir floodLimit = true := by
  simp [sandClosedPeriod]

example : sandClosedPeriod false false 9 10 20 20 = true := by decide
example : sandClosedPeriod false false 9 10 19 20 = false := by decide

/- 原文
第三十八条　违反本条例第二十八条规定，未及时对采砂作业过程中产生的砂石堆料、弃料清理平复，修复河床岸滩、河道堤防及道路等，由市、县（区）人民政府水行政主管部门责令限期改正；逾期不改正的，由市、县（区）人民政府水行政主管部门组织现场清理、平整、修复，处所需费用二至三倍罚款。
-/

/- 限期改正及逾期处置。以第二十八条所涉未及时清理平复或修复为前提，水行政主管部门先责令限期改正。在逾期未改正时组织现场处置，罚款为必要费用的二至三倍。以最小货币单位表示金额。 -/
def sandRestoreOrder (lateCleanupOrRestoration : Bool) : Bool :=
  lateCleanupOrRestoration

def sandOverdueRemedy (lateCleanupOrRestoration deadlineExpired corrected : Bool) : Bool :=
  sandRestoreOrder lateCleanupOrRestoration && deadlineExpired && !corrected

def sandRestoreFine (lateCleanupOrRestoration deadlineExpired corrected : Bool) (cost fine : Nat) : Bool :=
  sandOverdueRemedy lateCleanupOrRestoration deadlineExpired corrected &&
    decide (2 * cost ≤ fine ∧ fine ≤ 3 * cost)

theorem no_overdue_remedy_before_deadline (late corrected : Bool) :
    sandOverdueRemedy late false corrected = false := by
  simp [sandOverdueRemedy]

example : sandRestoreFine true true false 100 200 = true := by decide
example : sandRestoreFine true true false 100 301 = false := by decide
example : sandRestoreFine true true true 100 200 = false := by decide

/- 原文
第三十九条　本条例所称采砂机具，包括挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具。
-/

/- 采砂机具的范围。以机械或工具的性质及其与采运砂石的关联为判断条件，挖掘机械、吊杆机械和分离机械属于列举类别。 -/
inductive SandEquipmentKind where
  | excavating | boom | separating | otherMachine | tool | neither

def isSandEquipment (kind : SandEquipmentKind) (relatedToExtractionOrTransport : Bool) : Bool :=
  match kind with
  | .neither => false
  | _ => relatedToExtractionOrTransport

theorem related_tool_is_sand_equipment : isSandEquipment .tool true = true := rfl

example : isSandEquipment .separating true = true := by decide
example : isSandEquipment .excavating false = false := by decide
example : isSandEquipment .neither true = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市河道采砂管理条例»
