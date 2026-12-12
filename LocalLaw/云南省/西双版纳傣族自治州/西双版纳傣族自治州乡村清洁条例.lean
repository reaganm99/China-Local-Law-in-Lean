import Std

/- 《西双版纳傣族自治州乡村清洁条例》
西双版纳傣族自治州人民代表大会常务委员会 · 索引公布日 2022-06-01，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州乡村清洁条例»

/- 原文
第十三条　村（居）民委员会、村（居）民小组可以通过村规民约、居民公约、"一事一议"等，约定乡村清洁费收取、保洁员聘用等事项，报乡（镇）人民政府、街道办事处、农场社区管委会备案。清洁费标准应当综合考虑经济社会发展水平、村（居）民承受能力、清洁成本等因素合理确定。
村（居）民委员会、村（居）民小组应当定期公布清洁费收支使用情况，接受群众监督。
-/

/- 乡村清洁费约定与管理。核查清洁费事项是否经约定并向相应主管单位备案，费标准是否综合考虑三项明列因素并合理确定，以及是否定期公开收支使用情况、接受群众监督。 -/
def ruralFeeComplies
    (agreed filed development affordability cost reasonable published oversight : Bool) : Bool :=
  agreed && filed && development && affordability && cost && reasonable && published && oversight

theorem filingDoesNotReplaceFeeAssessment (development affordability cost reasonable : Bool) :
    ruralFeeComplies true true development affordability cost reasonable true true =
      (development && affordability && cost && reasonable) := by
  cases development <;> cases affordability <;> cases cost <;> cases reasonable <;> rfl

example : ruralFeeComplies true true true true true true true true = true := by decide
example : ruralFeeComplies true true true false true true true true = false := by decide
example : ruralFeeComplies true false true true true true true true = false := by decide

/- 原文
第十四条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处置工作。
从事收集、贮存、运输、利用、处置垃圾、废弃物的单位和个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等，造成二次污染。
-/

/- 垃圾和废弃物作业的二次污染防控。收集、贮存、运输、利用、处置作业须采取符合技术规范的措施，防止扬散、流失、渗漏等导致二次污染。 -/
def wasteHandlingComplies (technical scatter loss leakage other : Bool) : Bool :=
  technical && scatter && loss && leakage && other

theorem lossPreventionStillNeeded (scatter leakage other : Bool) :
    wasteHandlingComplies true scatter false leakage other = false := by
  simp [wasteHandlingComplies]

example : wasteHandlingComplies true true true true true = true := by decide
example : wasteHandlingComplies true true true false true = false := by decide
example : wasteHandlingComplies false true true true true = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州乡村清洁条例»
