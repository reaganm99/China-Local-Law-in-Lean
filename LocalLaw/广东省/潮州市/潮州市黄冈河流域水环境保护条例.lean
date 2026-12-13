import Std

/- 《潮州市黄冈河流域水环境保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2019-04-29，施行日 2019-04-29
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市黄冈河流域水环境保护条例»

/- 原文
第十六条　饶平县人民政府应当按照广东省主体功能区产业发展指导目录和广东省企业投资项目准入负面清单的要求，严格限制和禁止不符合黄冈河流域生态环境功能定位的产业项目，优化产业布局，从源头上控制和减少对水环境的污染。
-/

/- 饶平县人民政府管制产业项目的对象。将属于产业项目且不符合黄冈河流域生态环境功能定位作为本条严格限制和禁止的对象条件，不区分具体应限制或禁止的项目。 -/
def industrialControlTarget (industrialProject fitsEcologicalFunction : Bool) : Bool :=
  industrialProject && !fitsEcologicalFunction

theorem compatible_project_outside_target (industrialProject : Bool) :
    industrialControlTarget industrialProject true = false := by
  cases industrialProject <;> rfl

example : industrialControlTarget true false = true := by decide
example : industrialControlTarget true true = false := by decide

end LocalLaw.«广东省».«潮州市».«潮州市黄冈河流域水环境保护条例»
