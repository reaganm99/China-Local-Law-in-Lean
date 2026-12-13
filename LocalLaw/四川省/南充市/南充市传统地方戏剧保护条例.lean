import Std

/- 《南充市传统地方戏剧保护条例》
南充市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
-/

namespace LocalLaw.«四川省».«南充市».«南充市传统地方戏剧保护条例»

/- 原文
第十八条　鼓励和支持高等院校、中等职业教育学校与地方戏剧院（团、班）合作，建立学生实践基地及人才培养基地，开设传统地方戏剧传习班和创作、评论培训班，培养传统地方戏剧专业人才。
-/

/- 院校与地方戏剧院团班合作的鼓励和支持范围。本条鼓励和支持高等院校或中等职业教育学校与地方戏剧院团班合作建设实践及人才培养基地或开办所列培训班。 -/
inductive Art18School where
  | higherEducation | secondaryVocational | other

inductive Art18Activity where
  | studentPractice | talentDevelopment | traditionTraining | creationTraining | criticismTraining

def art18SupportsCooperation (school : Art18School) (localOperaPartner : Bool)
    (activity : Art18Activity) : Bool :=
  match school, localOperaPartner, activity with
  | .other, _, _ => false
  | _, false, _ => false
  | _, true, _ => true

theorem art18_supported_activity_requires_troupe (school : Art18School) :
    art18SupportsCooperation school false .studentPractice = false := by
  cases school <;> rfl

example : art18SupportsCooperation .secondaryVocational true .criticismTraining = true := rfl
example : art18SupportsCooperation .other true .traditionTraining = false := rfl

end LocalLaw.«四川省».«南充市».«南充市传统地方戏剧保护条例»
