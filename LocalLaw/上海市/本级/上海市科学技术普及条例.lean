import Std

/- 《上海市科学技术普及条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
-/

namespace LocalLaw.«上海市».«上海市科学技术普及条例»

/- 原文
第二十五条　利用财政性资金建设的重大科学工程、大科学装置、重点实验室、工程（技术）中心等科技创新基地，应当结合自身特色开发相应的科普功能，面向社会开展多种形式的科普活动，但涉及国家秘密、商业秘密或者国家有特殊规定限制的除外。新建科技创新基地，应当实行科普功能与其科研功能同步规划、同步设计、同步建设。
-/

/- 第一句所定科技创新基地科普义务及例外。财政性资金建设的科技创新基地应结合自身特色开发科普功能并面向社会开展科普活动，但涉及国家秘密、商业秘密或者国家有特殊规定限制的情形除外。 -/
def owesPublicScienceDuties (publiclyFunded stateSecret tradeSecret specialRestriction : Bool) : Bool :=
  publiclyFunded && !(stateSecret || tradeSecret || specialRestriction)

theorem fundedBaseDutiesIffNoException (stateSecret tradeSecret specialRestriction : Bool) :
    owesPublicScienceDuties true stateSecret tradeSecret specialRestriction = true ↔
      stateSecret = false ∧ tradeSecret = false ∧ specialRestriction = false := by
  cases stateSecret <;> cases tradeSecret <;> cases specialRestriction <;> decide

example : owesPublicScienceDuties true false false false = true := by decide
example : owesPublicScienceDuties true false true false = false := by decide
example : owesPublicScienceDuties false false false false = false := by decide

end LocalLaw.«上海市».«上海市科学技术普及条例»


/- 《上海市科学技术普及条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
-/

namespace LocalLaw.«上海市».«本级».«上海市科学技术普及条例».Extra19

/- 原文
第十九条　影剧院、体育馆、机场、火车站、公交站点、客运码头、公路长途客运站、城市轨道交通站点等公共场所的经营管理单位，应当根据场所范围内相关人群特点，因地制宜开展科普活动，并重点针对台风、暴雨等自然灾害防御、消防安全、传染病防控、急救等方面开展科普活动。
-/

/- 一般科普责任。公共场所经营管理单位按使用人群和实际开展科普。 -/
def publicVenueScienceDuty19 (listedPublicVenueOperator audienceConsidered locallyAdapted outreachProvided : Bool) : Bool := listedPublicVenueOperator && audienceConsidered && locallyAdapted && outreachProvided
theorem publicVenueScienceDuty19Positive : publicVenueScienceDuty19 true true true true = true := rfl
example : publicVenueScienceDuty19 true true true true = true := rfl
example : publicVenueScienceDuty19 true false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市科学技术普及条例».Extra19
