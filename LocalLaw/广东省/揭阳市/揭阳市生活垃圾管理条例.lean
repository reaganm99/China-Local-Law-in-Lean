import Std

/- 《揭阳市生活垃圾管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市生活垃圾管理条例»

/- 原文
第八条　生活垃圾清扫、收集、运输、处理单位应当按照相关工程技术规范、操作规程、污染控制标准以及有关环卫作业标准等要求，提供有效并符合环境保护要求的服务。
-/

/- 生活垃圾清扫、收集、运输和处理单位的服务要求。作业单位须遵守适用的工程技术规范、操作规程、污染控制标准及有关环卫作业标准等要求，并提供有效且符合环境保护要求的服务。 -/
def serviceMeetsRequirements
    (technical operating pollution sanitation otherApplicable effective environmental : Bool) : Bool :=
  technical && operating && pollution && sanitation && otherApplicable && effective && environmental

theorem invalid_without_environmental_compliance
    (technical operating pollution sanitation otherApplicable effective : Bool) :
    serviceMeetsRequirements technical operating pollution sanitation otherApplicable effective false = false := by
  simp [serviceMeetsRequirements]

example : serviceMeetsRequirements true true true true true true true = true := by decide
example : serviceMeetsRequirements true true false true true true true = false := by decide
example : serviceMeetsRequirements true true true true true false true = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市生活垃圾管理条例»
