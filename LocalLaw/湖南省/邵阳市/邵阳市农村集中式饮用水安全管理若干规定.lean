import Std

/- 《邵阳市农村集中式饮用水安全管理若干规定》
邵阳市人民代表大会常务委员会 · 索引公布日 2023-04-18，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市农村集中式饮用水安全管理若干规定»

/- 原文
第一条　为了保障农村集中式饮用水安全，根据有关法律法规，结合本市实际，制定本规定。
本规定所称农村集中式饮用水是指从水源地集中取水，经统一净化和消毒后，由输水管网送至用户的生活饮用水。
-/

/- 农村集中式饮用水的定义。集中取水、统一净化并消毒、经管网送至用户、供生活饮用。 -/
def centralSupply (source purification disinfection pipes domestic : Bool) : Bool :=
  source && purification && disinfection && pipes && domestic

theorem centralSupplyNeedsPipes (source purification disinfection domestic : Bool) :
    centralSupply source purification disinfection false domestic = false := by
  cases source <;> cases purification <;> cases disinfection <;> rfl

example : centralSupply true true true true true = true := by decide
example : centralSupply true true true false true = false := by decide

/- 原文
第七条　农村集中式饮用水供水单位应当采取下列安全供水措施：
（一）供水水量、水质和水压符合规定标准，并保证安全稳定供水；
（二）保持供水设施和周围环境清洁；
（三）使用符合国家卫生标准的设备、管网和消毒剂，并加强维护管理；
（四）自备水源供水设施、非饮用水供水设施不得与农村集中式饮用水供水设施、管网相连接；
（五）法律法规规定的其他要求。
-/

/- 供水单位保持清洁的义务。供水设施与周围环境均须保持清洁。 -/
def cleanSupplyPremises (facilitiesClean surroundingsClean : Bool) : Bool :=
  facilitiesClean && surroundingsClean

theorem cleanSupplyPremisesNeedsSurroundingsClean (facilitiesClean : Bool) :
    cleanSupplyPremises facilitiesClean false = false := by
  cases facilitiesClean <;> rfl

example : cleanSupplyPremises true true = true := by decide
example : cleanSupplyPremises true false = false := by decide

end LocalLaw.«湖南省».«邵阳市».«邵阳市农村集中式饮用水安全管理若干规定»
