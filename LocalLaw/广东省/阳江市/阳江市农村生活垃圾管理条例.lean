import Std

/- 《阳江市农村生活垃圾管理条例》
阳江市人民代表大会常务委员会 · 索引公布日 2022-08-01，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市农村生活垃圾管理条例»

/- 原文
第三条　农村生活垃圾管理遵循政府主导、城乡统筹、属地管理、公众参与、因地制宜、简便易行、分类处理的原则，促进农村生活垃圾减量化、资源化、无害化。
-/

/- 农村生活垃圾管理原则。管理应落实政府主导、城乡统筹、属地管理、公众参与、因地制宜、简便易行、分类处理七项原则。 -/
def wastePrinciplesCovered
    (government integration localAuthority participation adaptation ease sorting : Bool) : Bool :=
  government && integration && localAuthority && participation && adaptation && ease && sorting

theorem public_participation_required (participation : Bool) :
    wastePrinciplesCovered true true true participation true true true = participation := by
  cases participation <;> decide

example : wastePrinciplesCovered true true true true true true true = true := by decide
example : wastePrinciplesCovered true true true true false true true = false := by decide

/- 原文
第八条　本市农村生活垃圾按照以下标准分类:
（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
（三）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品及电池等；
（四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
农村生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整。
-/

/- 其他垃圾的排除条件。生活垃圾只有在不属于可回收物、厨余垃圾或有害垃圾时才属于其他垃圾。 -/
def otherWaste (household recyclable kitchen hazardous : Bool) : Bool :=
  household && !(recyclable || kitchen || hazardous)

theorem kitchen_waste_excludes_other (household recyclable hazardous : Bool) :
    otherWaste household recyclable true hazardous = false := by
  cases household <;> cases recyclable <;> cases hazardous <;> decide

example : otherWaste true false false false = true := by decide
example : otherWaste true false false true = false := by decide

/- 原文
第十七条　农村生活垃圾处置单位应当执行行业规范和操作规范，并遵守下列规定:
（一） 保持生活垃圾处置设施、设备正常运行，严格按照工程技术规范、操作规程、污染控制标准处置生活垃圾以及处置过程中产生的废水、废气、废渣等；
（二）按照技术标准分类处置农村生活垃圾，不得将已分类的生活垃圾混合处置;
（三）对废水、废气、废渣等进行处理，造成土壤污染的，按照规定进行土壤污染风险管控和修复。
-/

/- 第二项按类处置。处置单位须依技术标准分类处置，不得将已经分类的生活垃圾混合处置。 -/
def disposalSortingComplies (standardMet presorted mixed : Bool) : Bool :=
  standardMet && !(presorted && mixed)

theorem sorted_waste_mixing_fails (standardMet : Bool) :
    disposalSortingComplies standardMet true true = false := by cases standardMet <;> decide

example : disposalSortingComplies true true false = true := by decide
example : disposalSortingComplies false true false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市农村生活垃圾管理条例»


/- 《阳江市农村生活垃圾管理条例》
阳江市人民代表大会常务委员会 · 索引公布日 2022-08-01，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市农村生活垃圾管理条例».Extra23

/- 原文
第二十三条　违反本条例第十三条第一款、第二款规定的，依照《中华人民共和国固体废物污染环境防治法》《中华人民共和国水污染防治法》《中华人民共和国动物防疫法》《医疗废物管理条例》《广东省城乡生活垃圾管理条例》等法律、法规有关规定处理。
-/

/- 处理依据的转致。违反第十三条第一款或第二款时，依有关法律法规规定处理 -/
def appliesExternalHandlingRules (violatesFirst violatesSecond : Bool) : Bool :=
  violatesFirst || violatesSecond

theorem secondParagraphTriggersReferral (violatesFirst : Bool) :
    appliesExternalHandlingRules violatesFirst true = true := by
  cases violatesFirst <;> decide

example : appliesExternalHandlingRules true false = true := by decide
example : appliesExternalHandlingRules false false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市农村生活垃圾管理条例».Extra23
