import Std

/- 《平顶山市汝瓷文化保护条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2022-10-11，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市汝瓷文化保护条例»

/- 原文
第十四条　本条例第十三条规定范围以外，符合下列条件的，经申请可以列入名录，予以保护：
（一）能够反映汝瓷烧制技艺的窑址、作坊；
（二）历史上各时代具有汝瓷文化价值的重要实物、艺术品、文献、手稿和图书影像资料等；
（三）熟练掌握、运用和传承汝瓷烧制技艺项目相关技艺，具有代表性、典型性、影响力和传承传播特点的专业人员；
（四）具有汝瓷文化价值的民间文学、艺术和民俗等；
（五）需要保护的其他汝瓷文化资源。
-/

/- 申请列入保护名录。第十三条范围之外的资源，符合任一列举条件并经申请，才可按本条纳入。 -/
def eligibleOnApplication
    (inArticle13 applied kilnOrWorkshop significantMaterial skilledPerson folkCulture otherProtected : Bool) :
    Bool :=
  !inArticle13 && applied &&
    (kilnOrWorkshop || significantMaterial || skilledPerson || folkCulture || otherProtected)

theorem mandatoryScopeExcluded (applied kiln material person folk other : Bool) :
    eligibleOnApplication true applied kiln material person folk other = false := rfl

example : eligibleOnApplication false true false false false true false = true := rfl
example : eligibleOnApplication false false false false false true false = false := rfl

/- 原文
第二十八条　对汝瓷文化资源具有重大价值、相对集中、保持完整的历史文化街区、传统村落、特色产业集聚区等特定区域，市人民政府应当实行区域性整体保护。
市人民政府应当积极推进设立汝瓷文化生态保护区，并在政策优惠、资金投入和基础设施建设等方面给予扶持。
-/

/- 第一款整体保护。特定区域内汝瓷文化资源具有重大价值、相对集中、保持完整的，市政府应实行区域性整体保护。 -/
def integratedProtectionRequired (specifiedArea significant concentrated intact : Bool) : Bool :=
  specifiedArea && significant && concentrated && intact

theorem integrityRequired (specifiedArea significant concentrated : Bool) :
    integratedProtectionRequired specifiedArea significant concentrated false = false := by
  cases specifiedArea <;> cases significant <;> cases concentrated <;> rfl

example : integratedProtectionRequired true true true true = true := rfl
example : integratedProtectionRequired true true false true = false := rfl

end LocalLaw.«河南省».«平顶山市».«平顶山市汝瓷文化保护条例»
