import Std

/- 《张家口市蔚县历史文化名城保护管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市蔚县历史文化名城保护管理条例»

/- 原文
第十六条　在蔚县历史文化名城保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续：
（一）改变园林绿地、河湖水系等自然状态的活动；
（二）在核心保护范围内进行影视摄制、举办大型群众性活动；
（三）其他影响传统格局、历史风貌或者历史建筑的活动。
-/

/- 保护范围内活动的保护方案和手续。保护范围内改变自然状态、在核心范围内影视摄制或举办大型群众性活动，以及其他影响受保护对象的活动，须制订保护方案并依法办理手续。 -/
def protectionRequirements
    (inProtectedArea inCore changesNaturalState filming largeEvent
      otherImpact : Bool) : Bool :=
  inProtectedArea &&
    (changesNaturalState || (inCore && (filming || largeEvent)) || otherImpact)

theorem filming_in_core_triggers_requirements
    (changesNaturalState largeEvent otherImpact : Bool) :
    protectionRequirements true true changesNaturalState true largeEvent otherImpact = true := by
  cases changesNaturalState <;> rfl

example : protectionRequirements true true false true false false = true := by decide
example : protectionRequirements true false false true false false = false := by decide

/- 原文
第二十二条　历史建筑实行保护责任人制度。保护责任人按照下列规定确定：
（一）国有历史建筑的保护责任人为使用人，使用权人不明确或者不具备修缮能力的，由蔚县人民政府确定保护责任人或给予帮助。
（二）非国有历史建筑的保护责任人为所有权人或者使用人，所有权人、使用权人均不明确的，由蔚县人民政府确定保护责任人。
蔚县人民政府相关主管部门应当在历史建筑确定公布之日起三个月内，书面告知保护责任人，并与之签订保护责任书。
-/

/- 非国有历史建筑的保护责任认定。非国有历史建筑的所有权人、使用权人均不明确时，由蔚县人民政府确定保护责任人。 -/
def countyDesignationRequired
    (stateOwned ownerKnown useRightHolderKnown : Bool) : Bool :=
  !stateOwned && !ownerKnown && !useRightHolderKnown

theorem county_designates_when_both_rights_holders_unclear
    (ownerKnown useRightHolderKnown : Bool)
    (ownerUnclear : ownerKnown = false)
    (useRightHolderUnclear : useRightHolderKnown = false) :
    countyDesignationRequired false ownerKnown useRightHolderKnown = true := by
  simp [countyDesignationRequired, ownerUnclear, useRightHolderUnclear]

example : countyDesignationRequired false false false = true := by decide
example : countyDesignationRequired false false true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市蔚县历史文化名城保护管理条例»
