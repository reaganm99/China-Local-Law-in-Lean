import Std

/- 《天津市老年人教育条例》
天津市人民代表大会常务委员会 · 索引公布日 2002-07-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
-/

namespace LocalLaw.«天津市».«天津市老年人教育条例»

/- 原文
第六条　老年人教育工作的重点在社区、在基层。
各街道、乡、镇及有条件的居民委员会、村民委员会应当有老年人学校。
各街道、乡、镇及居民委员会、村民委员会应当举办各种形式的老年人文化、体育等教育活动。
-/

/- 第二、三款基层教育。街道、乡、镇应当有老年人学校，居委会、村委会在有条件时也负有此义务；条文所列各类主体均应当举办教育活动 -/
inductive CommunityBody where
  | subdistrict
  | township
  | town
  | residentsCommittee
  | villagersCommittee

def communityEducationDuties (body : CommunityBody) (hasCapacity : Bool) : Bool × Bool :=
  let schoolRequired := match body with
    | .subdistrict | .township | .town => true
    | .residentsCommittee | .villagersCommittee => hasCapacity
  (schoolRequired, true)

theorem committeeCapacityDeterminesSchoolDuty (hasCapacity : Bool) :
    communityEducationDuties .residentsCommittee hasCapacity = (hasCapacity, true) ∧
    communityEducationDuties .villagersCommittee hasCapacity = (hasCapacity, true) :=
  ⟨rfl, rfl⟩

example : communityEducationDuties .town false = (true, true) := rfl
example : communityEducationDuties .villagersCommittee false = (false, true) := rfl

end LocalLaw.«天津市».«天津市老年人教育条例»
