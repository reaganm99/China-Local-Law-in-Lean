import Std

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
桂林市人民代表大会常务委员会 · 索引公布日 2023-10-31，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市红军长征湘江战役红色资源保护传承规定»

/- 原文
第三条　本规定所称红军长征湘江战役红色资源，是指与红军长征湘江战役有关的具有历史价值、纪念意义、教育意义的物质资源和非物质资源，包括：
（一）机构、会议旧址；
（二）重要人物故居、旧居、活动场所；
（三）重要行军故道和事件、战斗旧址；
（四）烈士事迹发生地、烈士墓地、烈士遗骸点、烈士牺牲地或者烈士殉难处；
（五）纪念园、纪念馆、纪念碑、纪念亭、纪念雕塑、纪念标志和长征国家文化公园等纪念设施；
（六）档案、文献、标语、石刻、手稿、视听资料、印刷书籍和其他文献资料、实物；
（七）民谣、诗词、故事、文艺作品；
（八）市、县级人民政府确定应当保护的红军长征湘江战役其他红色资源。
-/

/- 兜底类别的湘江战役红色资源。市、县级人民政府可确定应当保护的其他资源，资源还须具备本条所述关联与价值 -/
def qualifiesAsOtherResource
    (battleRelated historicalValue commemorativeMeaning educationalMeaning designated : Bool) :
    Bool :=
  battleRelated && historicalValue && commemorativeMeaning && educationalMeaning && designated

theorem designationRequiredForOtherResources
    (related historical commemorative educational : Bool) :
    qualifiesAsOtherResource related historical commemorative educational false = false := by
  cases related <;> cases historical <;> cases commemorative <;> cases educational <;> rfl

example : qualifiesAsOtherResource true true true true true = true := rfl
example : qualifiesAsOtherResource true true true true false = false := rfl

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市红军长征湘江战役红色资源保护传承规定»
