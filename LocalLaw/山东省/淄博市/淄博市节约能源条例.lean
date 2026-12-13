import Std

/- 《淄博市节约能源条例》
淄博市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-09-28
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市节约能源条例»

/- 原文
第二条　本条例所称能源，是指煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源。\
本条例所称节约能源（以下简称节能），是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，有效、合理地利用能源。\
-/

/- 节能措施条件。节能措施在技术上可行、经济上合理，并为环境和社会可承受。 -/
def energySavingMeasure (technical economic environmental social : Bool) : Bool :=
  technical && economic && environmental && social

theorem energySavingMeasureCondition (technical economic social : Bool) : energySavingMeasure technical economic false social = false := by
  cases technical <;> cases economic <;> cases social <;> decide

example : energySavingMeasure true true true true = true := by decide
example : energySavingMeasure true true false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市节约能源条例»
