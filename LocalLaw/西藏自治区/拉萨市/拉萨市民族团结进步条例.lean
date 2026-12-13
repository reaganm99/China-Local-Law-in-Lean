import Std

/- 《拉萨市民族团结进步条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市民族团结进步条例»

/- 原文
第一条　为了全面深入推进民族团结进步事业，巩固和发展平等团结互助和谐的社会主义民族关系，铸牢中华民族共同体意识，在着力创建全国民族团结进步模范区上当好排头兵，根据宪法以及《西藏自治区民族团结进步模范区创建条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举民族团结进步、民族关系、中华民族共同体意识和模范区创建目的。 -/
def unityPurpose (item : String) : Bool :=
  ["全面深入推进民族团结进步事业", "巩固和发展平等团结互助和谐的社会主义民族关系", "铸牢中华民族共同体意识", "在着力创建全国民族团结进步模范区上当好排头兵"].contains item

theorem unityPurposeRecognizes : unityPurpose "铸牢中华民族共同体意识" = true := by decide

example : unityPurpose "铸牢中华民族共同体意识" = true := by decide
example : unityPurpose "调整会议日程" = false := by decide

/- 原文
第五条　推进民族团结进步事业，实行党委统一领导、人大依法监督、政府全面负责、民族事务主管部门履职尽责、各部门通力合作、全社会共同参与的工作机制。
-/

/- 工作机制。按条文列举各方在工作机制中的作用。 -/
def unityMechanism (item : String) : Bool :=
  ["党委统一领导", "人大依法监督", "政府全面负责", "民族事务主管部门履职尽责", "各部门通力合作", "全社会共同参与"].contains item

theorem unityMechanismRecognizes : unityMechanism "政府全面负责" = true := by decide

example : unityMechanism "政府全面负责" = true := by decide
example : unityMechanism "人大全面负责" = false := by decide

/- 原文
第十条　市、县（区）人民政府一般每三年召开一次民族团结进步表彰大会，对在民族团结进步事业中作出显著成绩的单位（集体）和个人给予表彰奖励。
-/

/- 表彰大会及对象。市、县（区）政府一般每三年召开一次表彰大会，对显著成绩的单位、集体和个人予以表彰奖励。 -/
def commendationSchedule (intervalYears : Nat) : Bool :=
  intervalYears == 3

def commendationEligible (recipient : String) (notableAchievement : Bool) : Bool :=
  ["单位", "集体", "个人"].contains recipient && notableAchievement

theorem ordinaryCommendationInterval : commendationSchedule 3 = true := by decide

example : commendationEligible "集体" true = true := by decide
example : commendationEligible "个人" false = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市民族团结进步条例»
