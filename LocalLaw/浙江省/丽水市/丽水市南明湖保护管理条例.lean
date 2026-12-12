import Std

/- 《丽水市南明湖保护管理条例》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市南明湖保护管理条例»

/- 原文
第二条　南明湖的规划、建设、保护、管理和利用，适用本条例。
本条例所称南明湖，是指开潭电站大坝蓄水形成的人工湖泊、岛屿及其相连的陆域，即莲都区大溪白岩大桥、太平港联城大桥、好溪堰堰坝下游和开潭电站大坝上游之间的水域，以及沿岸防洪堤和护堤地、景观绿化区域；没有堤防的地段为河道蓝线规划范围内的陆域。
具体范围由市人民政府划定，设立界标并向社会公布。
-/

/- 无堤防地段陆域。以无堤防且陆域位于河道蓝线规划范围内为本分支的认定条件 -/
def inUnembankedLand (hasDike insideBlueLine : Bool) : Bool :=
  !hasDike && insideBlueLine

theorem outsideBlueLineExcluded (hasDike : Bool) :
    inUnembankedLand hasDike false = false := by
  cases hasDike <;> decide

example : inUnembankedLand false true = true := by decide
example : inUnembankedLand true true = false := by decide

/- 原文
第十九条　南明湖保护管理部门根据南明湖保护管理的实际需要，划设禁止游泳区域和禁止垂钓区域，经市人民政府同意后向社会公布。
-/

/- 禁泳或禁钓区域的公布程序。保护管理部门基于实际需要划设区域，向社会公布前须取得市人民政府同意 -/
def publicationConditions (designatedOnNeed priorCityConsent : Bool) : Bool :=
  designatedOnNeed && priorCityConsent

theorem noPriorConsentBlocksPublication (designatedOnNeed : Bool) :
    publicationConditions designatedOnNeed false = false := by
  cases designatedOnNeed <;> decide

example : publicationConditions true true = true := by decide
example : publicationConditions true false = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市南明湖保护管理条例»
