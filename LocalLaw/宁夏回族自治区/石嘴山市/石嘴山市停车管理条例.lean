import Std

/- 《石嘴山市停车管理条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2025-11-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市停车管理条例»

/- 原文
第二条　本市行政区域内停车设施的规划、建设、使用以及停车管理与服务活动适用本条例。
法律、法规对公共交通、道路客货运输、危险化学品运输等专用车辆的停车管理另有规定的，从其规定。
-/

/- 属地适用及专用车辆例外。本市停车设施和管理服务活动适用条例，另有专用车辆规定时从其规定。 -/
def parkingScopeRule (inCity activity specialRules : Bool) : Bool := inCity && activity && !specialRules
theorem parkingScope (l a : Bool) : parkingScopeRule l a true = false := by simp [parkingScopeRule]
example : parkingScopeRule true true false = true := by decide
example : parkingScopeRule true true true = false := by decide

/- 原文
第十七条　住宅小区现有停车泊位不能满足业主停车需求的，在不影响道路通行、消防安全、应急救援且不侵占绿地的前提下，按照物业管理相关法律法规的规定，经业主共同决定，可以统筹利用共有的道路、场地设置停车泊位。
-/

/- 共有场地停车泊位决定程序。泊位不足、满足法定前提且经业主共同决定时，可以使用共有道路场地增设。 -/
def sharedParkingRule (shortage statutoryConditions ownersDecision : Bool) : Bool := shortage && statutoryConditions && ownersDecision
theorem sharedParking (s c : Bool) : sharedParkingRule s c false = false := by simp [sharedParkingRule]
example : sharedParkingRule true true true = true := by decide
example : sharedParkingRule true true false = false := by decide

/- 原文
第三十二条　国家机关、社会团体以及其他公益、公用企业事业单位面向社会公众开放的停车设施不得收费，确需收费的，报经所在地人民政府批准同意后，实行政府定价管理。
-/

/- 公益单位公众停车收费审批。确需收费且获所在地人民政府批准时实行政府定价。 -/
def publicParkingPriceRule (necessary governmentApproved : Bool) : Bool := necessary && governmentApproved
theorem publicParkingPrice (n : Bool) : publicParkingPriceRule n false = false := by simp [publicParkingPriceRule]
example : publicParkingPriceRule true true = true := by decide
example : publicParkingPriceRule true false = false := by decide

/- 原文
第三十七条　违反本条例规定，机动车驾驶人停车或者临时停车，妨碍其他车辆、行人通行的，由公安机关交通管理部门责令其立即驶离；拒不驶离或者机动车驾驶人不在现场的，可以将其车辆拖离停放地，并及时告知当事人停放地点，处一百元罚款。
-/

/- 妨碍通行停车的驶离命令。停车或者临时停车妨碍其他车辆或行人通行时，责令立即驶离。 -/
def leaveImmediatelyRule (parked temporaryParked obstructs : Bool) : Bool := (parked || temporaryParked) && obstructs
theorem leaveImmediately (p t : Bool) : leaveImmediatelyRule p t false = false := by simp [leaveImmediatelyRule]
example : leaveImmediatelyRule false true true = true := by decide
example : leaveImmediatelyRule true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市停车管理条例»
