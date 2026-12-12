import Std

/- 《江苏省耕地质量管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2011-11-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
-/

namespace LocalLaw.«江苏省».«本级».«江苏省耕地质量管理条例»

/- 原文
第八条　对在耕地质量建设、保护以及相关工作中取得显著成绩的单位和个人，由县级以上地方人民政府及其有关部门给予表彰。
-/

/- 表彰对象。单位或个人须在相关工作中取得显著成绩。 -/
def qualifiesForFarmlandRecognition (unit individual significant : Bool) : Bool :=
  (unit || individual) && significant

theorem recognition_depends_on_achievement (unit individual : Bool) :
    qualifiesForFarmlandRecognition unit individual false = false := by
  simp [qualifiesForFarmlandRecognition]

example : qualifiesForFarmlandRecognition true false true = true := by decide
example : qualifiesForFarmlandRecognition false false true = false := by decide

/- 原文
第十五条　耕地使用者应当保护和合理利用耕地，保持和培肥地力。土地承包经营权流转后，受让方应当承担耕地质量保护的义务。
-/

/- 流转后的义务承担。土地承包经营权流转后，受让方承担耕地质量保护义务。 -/
def owesProtectionUnderTransferClause (transferCompleted isTransferee : Bool) : Bool :=
  transferCompleted && isTransferee

theorem transfer_duty_requires_transferee (transferCompleted : Bool) :
    owesProtectionUnderTransferClause transferCompleted false = false := by
  simp [owesProtectionUnderTransferClause]

example : owesProtectionUnderTransferClause true true = true := by decide
example : owesProtectionUnderTransferClause false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省耕地质量管理条例»
