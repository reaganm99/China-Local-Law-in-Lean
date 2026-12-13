import Std

/- 《吉林市城市园林绿化条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城市园林绿化条例»

/- 原文
第十七条　符合下列条件之一的树木，树木所有者和管理单位须及时申请，经市、区城市园林绿化管理机构鉴定，报市城市园林绿化行政主管部门批准后方可砍伐、更新。
（一）发生严重病虫害已无法挽救或者自然枯死的；
（二）严重枯朽或者倾斜，妨碍交通或者危及人身、建筑物以及其它设施安全的；
（三）已达到更新期的。
-/

/- 树木砍伐和更新。列举情形之一成立时，树木所有者和管理单位须及时申请，市、区园林绿化管理机构鉴定并经市主管部门批准后方可砍伐、更新 -/
def groundsForGardenTreeRenewal (irrecoverablePests naturallyDead severelyDecayed leaning
    obstructsTraffic endangersSafety renewalDue : Bool) : Bool :=
  irrecoverablePests || naturallyDead ||
    ((severelyDecayed || leaning) && (obstructsTraffic || endangersSafety)) || renewalDue

def gardenTreeFellingAndRenewalAllowed (listedGround timelyApplication assessed cityApproved :
    Bool) : Bool :=
  listedGround && timelyApplication && assessed && cityApproved

theorem fellingAndRenewalRequireApproval (ground applied assessed : Bool) :
    gardenTreeFellingAndRenewalAllowed ground applied assessed false = false := by
  simp [gardenTreeFellingAndRenewalAllowed]

example : gardenTreeFellingAndRenewalAllowed
    (groundsForGardenTreeRenewal false false false true true false false)
    true true true = true := by decide
example : gardenTreeFellingAndRenewalAllowed
    (groundsForGardenTreeRenewal false false false true false false false)
    true true true = false := by decide

/- 原文
第十九条　在城市公共绿地、居住区绿地、生产绿地、防护绿地、风景林地内，未经市、区城市园林绿化行政主管部门批准，不得擅自设置广告、进行宿营和动火等活动，不得擅自喂食动物。
-/

/- 指定绿地内未经批准的活动。对城市公共绿地、居住区绿地、生产绿地、防护绿地及风景林地内擅自进行的列举活动应用禁令 -/
inductive GardenGreenSpace where
  | publicGreen | residential | production | protective | scenicWoodland | other

def isListedGardenGreenSpace : GardenGreenSpace → Bool
  | .other => false
  | _ => true

def unauthorizedGardenActivity (space : GardenGreenSpace)
    (advertising camping openFlame feedingAnimals comparableActivity approved : Bool) : Bool :=
  isListedGardenGreenSpace space &&
    (advertising || camping || openFlame || feedingAnimals || comparableActivity) && !approved

theorem approvalPreventsUnauthorizedActivity (space : GardenGreenSpace)
    (advertising camping openFlame feeding comparableActivity : Bool) :
    unauthorizedGardenActivity space advertising camping openFlame feeding comparableActivity
      true = false := by
  simp [unauthorizedGardenActivity]

example : unauthorizedGardenActivity .publicGreen false false false true false false = true := by
  decide
example : unauthorizedGardenActivity .scenicWoodland true false false false false true = false := by
  decide

/- 原文
第二十五条　本条例自公告之日起施行。
-/

/- 施行日。条文以公告日为施行起点。以归档版本所列2025年4月15日和前一日核验，不推定历史首发日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def appliesFromAnnouncementGarden (announcementDay day : Nat) : Bool :=
  decide (announcementDay ≤ day)

theorem announcementBoundaryGarden (previousDay : Nat) :
    appliesFromAnnouncementGarden (previousDay + 1) (previousDay + 1) = true ∧
    appliesFromAnnouncementGarden (previousDay + 1) previousDay = false := by
  simp [appliesFromAnnouncementGarden, Nat.not_succ_le_self]

example : appliesFromAnnouncementGarden 20250415 20250415 = true := by decide
example : appliesFromAnnouncementGarden 20250415 20250414 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市城市园林绿化条例»
