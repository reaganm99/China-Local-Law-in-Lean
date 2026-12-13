import Std

/- 《青岛市残疾人保障条例》
青岛市人民代表大会常务委员会 · 索引公布日 2016-07-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市残疾人保障条例»

/- 原文
第五条　残疾人联合会依照法律、法规、规章以及章程，或者接受人民政府委托，开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，指导、管理本地区各类残疾人群众组织，动员社会力量，发展残疾人事业。
残疾人专门协会代表本类别残疾人的利益，针对自身特点开展群众性工作。
-/

/- 残疾人专门协会的代表范围。以协会对应的残疾人类别界定其利益代表范围。 -/
def representsCategory (associationCategory personCategory : Nat) : Bool :=
  associationCategory == personCategory

theorem representsMatchingCategory (category : Nat) :
    representsCategory category category = true := by simp [representsCategory]

example : representsCategory 1 1 = true := by decide
example : representsCategory 1 2 = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市残疾人保障条例»
