import Std

/- 《固原市红色文化遗址保护条例》
固原市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市红色文化遗址保护条例»

/- 原文
第三条　本条例所称红色文化遗址是指新民主主义革命时期，中国共产党领导各族人民进行革命活动所遗留的具有纪念教育意义或者史料价值的重要历史活动场所、遗址、遗迹、实物及其纪念设施。包括：
（一）具有纪念意义、教育意义或者史料价值的场所、史迹、文献资料、实物和代表性建筑等；
（二）重要人物故居、旧居、住宿地、活动地；
（三）重大战役战斗遗址、遗迹和具有重要影响的烈士事迹发生地或者烈士纪念设施；
（四）重要机构旧址；
（五）红色纪念馆、纪念碑、纪念亭、纪念园等；
（六）其他与红色文化相关的具有代表性的遗址、遗迹、文献资料和实物。
-/

/- 定义总括条件。革命时期和领导下革命活动遗留条件均须具备，纪念教育意义与史料价值至少具备一项。 -/
def siteCriteria (inPeriod revolutionaryRelic commemorativeEducational historical : Bool) : Bool :=
  inPeriod && revolutionaryRelic && (commemorativeEducational || historical)

theorem siteCriteriaCase  : siteCriteria true true false true = true := by
  simp [siteCriteria]

example : siteCriteria true true false true = true := by decide
example : siteCriteria true false true true = false := by decide

/- 原文
第十七条　红色文化遗址及其保护范围内不得从事下列活动：
（一）擅自改建、迁移、拆除红色文化遗址的；
（二）在红色文化遗址及其附属设施上刻划、涂污或者张贴广告的；
（三）污损、损坏或者擅自移动、拆除保护标志的；
（四）未经批准建设与红色文化遗址保护无关的建筑物、构筑物的；
（五）堆放易燃、易爆、易腐蚀性等危险品或者排放污染物的；
（六）倾倒、焚烧垃圾或者其他废弃物的；
（七）采石、采矿、取土、毁林、开荒、射击、狩猎、圈养、建墓、爆破、钻探、挖掘的；
（八）其他对红色文化遗址造成破坏性影响的。
-/

/- 第四项建设限制。在遗址或其保护范围内，建设与保护无关的建筑物或构筑物须取得批准。 -/
def unauthorizedConstruction (inProtectedArea unrelated approved : Bool) : Bool :=
  inProtectedArea && unrelated && !approved

theorem unauthorizedConstructionCase (inProtectedArea unrelated : Bool) : unauthorizedConstruction inProtectedArea unrelated true = false := by
  simp [unauthorizedConstruction]

example : unauthorizedConstruction true true false = true := by decide
example : unauthorizedConstruction true true true = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市红色文化遗址保护条例»
