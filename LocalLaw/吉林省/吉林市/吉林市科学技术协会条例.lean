import Std

/- 《吉林市科学技术协会条例》
吉林市人民代表大会常务委员会 · 索引公布日 1999-05-14
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市科学技术协会条例»

/- 原文
第三条　科协是科学技术工作者的群众组织，是代表科学技术工作者的人民团体，是发展科学技术事业的重要社会力量。
-/

/- 科协的组织属性。科协是科技工作者的群众组织和代表科技工作者的人民团体 -/
inductive AssociationAttribute where
  | massOrganizationOfScienceWorkers | representsScienceWorkers | advancesScience
  | governmentOrgan
def articleThreeAssociationAttribute : AssociationAttribute → Bool
  | .governmentOrgan => false
  | _ => true
theorem associationHasBothRoles :
    articleThreeAssociationAttribute .massOrganizationOfScienceWorkers = true ∧
    articleThreeAssociationAttribute .representsScienceWorkers = true := ⟨rfl, rfl⟩
example : articleThreeAssociationAttribute .advancesScience = true := rfl
example : articleThreeAssociationAttribute .governmentOrgan = false := rfl

/- 原文
第四条　科协要动员和组织科学技术工作者贯彻国家法律、法规和国家科学技术方面的基本方针，推动科学技术繁荣与发展，普及推广科学知识和科学技术，提高劳动者科学文化素质，促进科学技术与经济结合，为社会主义物质文明和精神文明建设服务。
-/

/- 组织动员职责。动员与组织科技工作者贯彻国家法律法规及国家科技基本方针 -/
def implementationMobilization
    (mobilizesOrganizesWorker lawsAndRegulations basicSciencePolicy : Bool) : Bool :=
  mobilizesOrganizesWorker && lawsAndRegulations && basicSciencePolicy
theorem mobilizationRequiresSciencePolicy (workers legal : Bool) :
    implementationMobilization workers legal false = false := by simp [implementationMobilization]
example : implementationMobilization true true true = true := rfl
example : implementationMobilization true false true = false := rfl

/- 原文
第十一条　科协要经常开展群众性、社会性的科学普及工作，传播科学知识、科学方法和科学思想。
-/

/- 社会科普义务。经常开展群众性社会性科普并传播知识、方法和思想 -/
def associationScienceOutreach
    (regular massBased societal knowledge methods ideas : Bool) : Bool :=
  regular && massBased && societal && knowledge && methods && ideas
theorem scienceOutreachRequiresMethods (regular massBased societal knowledge ideas : Bool) :
    associationScienceOutreach regular massBased societal knowledge false ideas = false := by
  simp [associationScienceOutreach]
example : associationScienceOutreach true true true true true true = true := rfl
example : associationScienceOutreach false true true true true true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市科学技术协会条例»
