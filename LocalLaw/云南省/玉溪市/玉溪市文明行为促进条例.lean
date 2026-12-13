import Std

/- 《玉溪市文明行为促进条例》
玉溪市人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市文明行为促进条例»

/- 原文
第二十三条　传承红色基因，倡导下列文明行为：
（一）尊崇、铭记英雄烈士，宣传、弘扬其事迹和精神，讲好聂耳和国歌故事；
（二）参加红色教育、红色研学和红色旅游，传唱红色歌曲；
（三）爱护红色文物和革命遗址，抵制、劝导、举报污损破坏红色文物和革命遗址的行为；
（四）向相关部门捐献红色文史资料或者红色文物。
-/

/- 传承红色基因的文明行为。倡导尊崇铭记英雄烈士及宣传其事迹、精神与聂耳和国歌故事，参与红色教育研学旅游及传唱红歌，爱护红色文物和革命遗址及抵制劝导举报破坏行为，并向相关部门捐献红色文史资料或红色文物。 -/
inductive A23Behavior where
  | commemorateHeroes | promoteDeedsAndSpirit | tellNieErAndAnthemStories
  | attendRedEducation | joinRedStudy | joinRedTourism | singRedSongs
  | careForRelicsAndSites | resistDamage | discourageDamage | reportDamage
  | donateHistoricalMaterials (toRelevantDepartment : Bool)
  | donateRedRelics (toRelevantDepartment : Bool)

def a23Advocated : A23Behavior → Bool
  | .donateHistoricalMaterials relevant | .donateRedRelics relevant => relevant
  | _ => true

theorem donationOfRedRelicRequiresRelevantDepartment (relevant : Bool) :
    a23Advocated (.donateRedRelics relevant) = relevant := by rfl
example : a23Advocated .reportDamage = true := by decide
example : a23Advocated (.donateRedRelics false) = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市文明行为促进条例»
