import Std

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-07-30
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第四条　居民委员会根据居民居住状况，按照便于居民自治的原则设立，其规模一般应在一百户至七百户之间。
居民委员会的设立、撤销、规模调整，由不设区的市、市辖区人民政府决定，并向上一级人民政府的民政部门备案。
-/

/- 居民委员会通常户数区间。以一百户至七百户为通常规模区间，上下限均含 -/
def ordinaryCommitteeSize (households : Nat) : Prop :=
  100 ≤ households ∧ households ≤ 700

theorem ordinarySizeDifferenceBound {first second : Nat}
    (hFirst : ordinaryCommitteeSize first) (hSecond : ordinaryCommitteeSize second) :
    first - second ≤ 600 := by
  unfold ordinaryCommitteeSize at hFirst hSecond
  omega

example : ordinaryCommitteeSize 100 ∧ ordinaryCommitteeSize 700 := by
  unfold ordinaryCommitteeSize
  decide
example : ¬ ordinaryCommitteeSize 99 ∧ ¬ ordinaryCommitteeSize 701 := by
  unfold ordinaryCommitteeSize
  decide

/- 原文
第九条　居民委员会成员缺额时，应当在不设区的市、市辖区人民政府或者它的派出机关指导下，由居民会议进行补选。
-/

/- 缺额时补选的主体及指导关系。由居民会议补选，接受不设区的市、市辖区人民政府或者其派出机关指导 -/
def fillsVacancyUnderGuidance (residentMeeting governmentGuidance dispatchedGuidance : Bool) :
    Bool :=
  residentMeeting && (governmentGuidance || dispatchedGuidance)

theorem residentMeetingAloneLacksGuidance :
    fillsVacancyUnderGuidance true false false = false := rfl

example : fillsVacancyUnderGuidance true true false = true := rfl
example : fillsVacancyUnderGuidance true false true = true := rfl
example : fillsVacancyUnderGuidance false true true = false := rfl

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国城市居民委员会组织法》办法»
