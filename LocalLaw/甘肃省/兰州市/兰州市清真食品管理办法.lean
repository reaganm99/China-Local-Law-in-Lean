import Std

/- 《兰州市清真食品管理办法》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f86dc93908
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市清真食品管理办法»

/- 原文
第二条　本办法适用于在本市行政区域内生产、经营清真食品过程中，对企业和个体工商户按照食用清真食品的少数民族饮食习俗生产、经营行为的监督管理。凡以"清真"或其他相同意义字样标明向消费者提供食品的生产、经营者，均须遵守本办法。
-/

/- 适用范围。本市生产经营中，清真或同义标示均触发遵守义务 -/
def requiresCompliance (insideCity makesFood sellsFood halalLabel equivalentLabel : Bool) : Bool :=
  insideCity && (makesFood || sellsFood) && (halalLabel || equivalentLabel)

theorem equivalent_label_requires_compliance :
    requiresCompliance true false true false true = true := rfl

example : requiresCompliance true true false true false = true := rfl
example : requiresCompliance false true true true true = false := rfl

end LocalLaw.«甘肃省».«兰州市».«兰州市清真食品管理办法»
