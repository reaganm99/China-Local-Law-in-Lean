import Std

/- 《淮安市乡村人居环境改善促进条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市乡村人居环境改善促进条例»

/- 原文
第十五条　村（居）民委员会可以推动下列内容纳入村规民约：
（一）自家庭院、房前屋后清洁卫生的行为规范；
（二）生产垃圾、生活垃圾、生活污水和废弃物的处理以及秸秆禁烧和利用的行为规范；
（三）公共环境卫生的行为规范；
（四）法律、法规规定以外的公序良俗方面的行为规范；
（五）维护村容村貌的表扬激励措施；
（六）损害村容村貌的惩戒措施。
-/

/- 村规民约纳入范围。村（居）民委员会可推动纳入六类内容，公序良俗行为规范限于法律、法规规定以外的事项。 -/
inductive VillageRuleTopic where
  | householdCleanliness
  | wasteAndStraw
  | publicHygiene
  | publicMorals
  | incentives
  | disciplinaryMeasures

def listedForVillageRules (topic : VillageRuleTopic) (coveredByLaw : Bool) : Bool :=
  match topic with
  | .publicMorals => !coveredByLaw
  | _ => true

theorem publicMoralsOutsideStatutes (coveredByLaw : Bool) :
    listedForVillageRules .publicMorals coveredByLaw = true ↔ coveredByLaw = false := by
  cases coveredByLaw <;> decide

example : listedForVillageRules .publicMorals false = true := by decide
example : listedForVillageRules .publicMorals true = false := by decide
example : listedForVillageRules .publicHygiene true = true := by decide

/- 原文
第十七条　户用卫生厕所改造和建设应当科学选择技术模式，严格执行标准，引导村（居）民将户用卫生厕所进院入室。
新建农房应当配套设计建设户用卫生厕所以及集中粪污处理设施。
-/

/- 新建农房配套设施。新建农房应配套设计建设户用卫生厕所和集中粪污处理设施。 -/
def farmhouseMeetsNewBuildClause (newBuild toilet centralizedTreatment : Bool) : Bool :=
  !newBuild || (toilet && centralizedTreatment)

theorem newFarmhouseRequiresBoth (toilet centralizedTreatment : Bool) :
    farmhouseMeetsNewBuildClause true toilet centralizedTreatment = true ↔
      toilet = true ∧ centralizedTreatment = true := by
  cases toilet <;> cases centralizedTreatment <;> decide

example : farmhouseMeetsNewBuildClause true true true = true := by decide
example : farmhouseMeetsNewBuildClause true true false = false := by decide
example : farmhouseMeetsNewBuildClause false false false = true := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市乡村人居环境改善促进条例»
