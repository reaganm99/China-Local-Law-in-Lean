import Std

/- 《新疆维吾尔自治区妇女权益保障条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区妇女权益保障条例»

/- 原文
第十九条　县级以上人民政府在规划和建设基础设施、开展城市更新，推进新城等重点区域建设时，应当按照规定配建母婴室，提高女性厕位配建比例，在人流集中的场所，女厕位与男厕位的比例不小于二比一。
女职工较多的用人单位或者有条件的用人单位应当根据女职工的需要，配置女职工卫生室、孕妇休息室、母婴室等设施，为女职工提供便利。
鼓励超市、商场、影院等人员聚集的经营场所配备满足妇女需要的公共厕所和母婴室等设施。
-/

/- 第一款所列建设事项中人流集中场所的女厕位配建比例。人流集中场所的女厕位数量至少为男厕位数量的两倍。 -/
def Article19RatioOK (covered crowded : Bool) (female male : Nat) : Prop :=
  covered = true → crowded = true → 2 * male ≤ female

theorem crowdedSiteHasRequiredRatio {covered crowded : Bool} {female male : Nat}
    (h : Article19RatioOK covered crowded female male)
    (hc : covered = true) (hd : crowded = true) : 2 * male ≤ female :=
  h hc hd

example : Article19RatioOK true true 6 3 := by
  unfold Article19RatioOK
  decide
example : ¬ Article19RatioOK true true 5 3 := by
  unfold Article19RatioOK
  decide

/- 原文
第二十八条　农村妇女享有与男子平等的宅基地使用权。妇女离婚后在原居住地生活且无住房，申请建房用地符合条件的，集体经济组织应当安排宅基地，乡镇人民政府应当依照国家和自治区的有关规定予以批准。
-/

/- 离婚后符合条件的农村妇女宅基地安排。仍在原居住地生活、无住房且建房用地申请符合条件时，集体经济组织应安排宅基地。 -/
def Article28AllocationTriggered
    (ruralWoman divorced originalResidence hasHousing eligibleApplication : Bool) : Bool :=
  ruralWoman && divorced && originalResidence && !hasHousing && eligibleApplication

theorem housingPrecludesThisAllocationTrigger
    (ruralWoman divorced originalResidence eligibleApplication : Bool) :
    Article28AllocationTriggered ruralWoman divorced originalResidence true
      eligibleApplication = false := by
  simp [Article28AllocationTriggered]

example : Article28AllocationTriggered true true true false true = true := by decide
example : Article28AllocationTriggered true true false false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区妇女权益保障条例»
