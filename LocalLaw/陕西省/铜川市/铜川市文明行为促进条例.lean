import Std

/- 《铜川市文明行为促进条例》
铜川市人民代表大会常务委员会 · 索引公布日 2020-08-11，施行日 2020-08-11
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市文明行为促进条例»

/- 原文
第四条　市、区（县）精神文明建设指导委员会统一领导、统筹推进本区域内的文明行为促进工作，其所属的精神文明建设工作机构负责组织实施、指导协调、督促检查、评估考核等工作。
-/

/- 指导委员会的统筹职责。市或区县指导委员会对本区域文明行为促进工作负有统一领导和统筹推进职责。 -/
def districtCommitteeCoordinatesLocalWorkRule (cityCommittee districtOrCountyCommittee withinJurisdiction : Bool) : Bool :=
  (cityCommittee || districtOrCountyCommittee) && withinJurisdiction

theorem districtCommitteeCoordinatesLocalWork  : districtCommitteeCoordinatesLocalWorkRule false true true = true := by rfl

example : districtCommitteeCoordinatesLocalWorkRule true false true = true := by decide
example : districtCommitteeCoordinatesLocalWorkRule true false false = false := by decide

/- 原文
第十一条　公民应当自觉维护社区文明，遵守下列规定：
不得乱搭乱建，不得在建筑物的阳台外、窗外、屋顶、楼道等空间吊挂、堆放物品；
（二）有序停放车辆，不得占用、堵塞消防通道和车库出入口；
（三）在室内进行装修装饰作业、使用电器乐器、健身娱乐等活动时，合理安排时间、采取有效措施，避免干扰他人正常生活；
（四）夜间出入楼宇，应当控制声响，降低对他人的影响。
-/

/- 社区停车。有序停放且未占用、堵塞消防通道或车库出入口，才符合停车项要求。 -/
def garageObstructionViolatesParkingRuleRule (orderly obstructsFireLane obstructsGarageAccess : Bool) : Bool :=
  orderly && !(obstructsFireLane || obstructsGarageAccess)

theorem garageObstructionViolatesParkingRule (a b : Bool) : garageObstructionViolatesParkingRuleRule a b true = false := by
  simp [garageObstructionViolatesParkingRuleRule]

example : garageObstructionViolatesParkingRuleRule true false false = true := by decide
example : garageObstructionViolatesParkingRuleRule true false true = false := by decide

/- 原文
第十八条　公民应当文明饲养宠物，不得干扰他人正常生活，不得虐待、遗弃宠物，依法处理因宠物引起的纠纷。
携带犬只出户应当妥善管理，避免伤害或者影响他人，并遵守下列规范：
由完全民事行为能力人用牵引带牵领；
（二）乘坐电梯或者上下楼梯，主动避让他人；
（三）即时清理犬只排放的粪便；
（四）不得携带宠物犬乘坐公共交通工具或者进入明令禁止宠物入内的场所。
-/

/- 犬只出户的牵领。牵领人须有完全民事行为能力，并须使用牵引带。 -/
def leashRequiredWhenLeadingDogRule (fullCivilCapacity usesLeash : Bool) : Bool :=
  fullCivilCapacity && usesLeash

theorem leashRequiredWhenLeadingDog (a : Bool) : leashRequiredWhenLeadingDogRule a false = false := by
  simp [leashRequiredWhenLeadingDogRule]

example : leashRequiredWhenLeadingDogRule true true = true := by decide
example : leashRequiredWhenLeadingDogRule false true = false := by decide

/- 原文
第二十条　公民应当文明使用互联网，遵德守法、理性表达，不得攻击谩骂、污蔑、歧视他人，自觉维护良好网络秩序。
-/

/- 互联网文明表达禁止行为。攻击谩骂、污蔑或歧视他人均属于本条禁止行为。 -/
def defamationFallsUnderOnlineProhibitionRule (online abuse defamation discrimination : Bool) : Bool :=
  online && (abuse || defamation || discrimination)

theorem defamationFallsUnderOnlineProhibition (a b : Bool) : defamationFallsUnderOnlineProhibitionRule true a true b = true := by
  simp [defamationFallsUnderOnlineProhibitionRule]

example : defamationFallsUnderOnlineProhibitionRule true false false true = true := by decide
example : defamationFallsUnderOnlineProhibitionRule true false false false = false := by decide

/- 原文
第二十一条　倡导下列文明生活方式：
文明用餐，实行分餐制、使用公勺公筷，不浪费食物，不酗酒；
（二）健康生活，锻炼身体、讲究卫生；
（三）绿色出行，优先乘坐、使用公共交通工具；
（四）节约水、电、气、油等公共资源；
（五）分类投放生活垃圾；
（六）文明、节俭办理喜庆或者丧葬祭扫事宜，减少对他人正常生活的干扰；
（七）培养日常阅读习惯。
-/

/- 绿色出行倡导。优先乘坐或使用公共交通工具属于本条倡导的绿色出行方式。 -/
def priorityPublicTransitIsEncouragedRule (prioritizesTransit ridesTransit usesTransit : Bool) : Bool :=
  prioritizesTransit && (ridesTransit || usesTransit)

theorem priorityPublicTransitIsEncouraged  : priorityPublicTransitIsEncouragedRule true false true = true := by rfl

example : priorityPublicTransitIsEncouragedRule true true false = true := by decide
example : priorityPublicTransitIsEncouragedRule false true true = false := by decide

/- 原文
第三十九条　违反本条例规定应当受到行政罚款处罚的，违法行为人通过自愿参加与文明行为促进工作相关的社会服务等方式，主动消除或者减轻违法行为危害后果的，行政执法部门可以依法从轻或者减轻罚款处罚。
-/

/- 罚款裁量。应受行政罚款处罚且违法行为人以规定方式主动消除或减轻危害后果时，行政执法部门可以依法从轻或减轻罚款。 -/
def mitigationRequiresActiveRemediationRule (fineApplicable throughRelevantMeans eliminated reduced : Bool) : Bool :=
  fineApplicable && throughRelevantMeans && (eliminated || reduced)

theorem mitigationRequiresActiveRemediation (a b : Bool) : mitigationRequiresActiveRemediationRule a b false false = false := by
  simp [mitigationRequiresActiveRemediationRule]

example : mitigationRequiresActiveRemediationRule true true false true = true := by decide
example : mitigationRequiresActiveRemediationRule true true false false = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市文明行为促进条例»
