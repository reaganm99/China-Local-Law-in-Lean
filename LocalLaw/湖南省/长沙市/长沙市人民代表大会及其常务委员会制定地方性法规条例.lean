import Std

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
长沙市人民代表大会 · 索引公布日 2026-04-11，施行日 2026-04-11
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二十二条　常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市实际。
-/

/- 常委会会议对地方性法规案的主要审议事项。主要审议事项包括草案与宪法、法律、行政法规及本省地方性法规有无抵触，以及草案是否符合本市实际。模型检查审议范围。 -/
def coversMainReviewMatters
    (constitution statutes administrativeRegulations provincialRegulations localConditions : Bool) : Bool :=
  constitution && statutes && administrativeRegulations && provincialRegulations && localConditions

theorem localConditionsAreRequired
    (constitution statutes administrativeRegulations provincialRegulations : Bool) :
    coversMainReviewMatters constitution statutes administrativeRegulations provincialRegulations false =
      false := by
  simp [coversMainReviewMatters]

example : coversMainReviewMatters true true true true true = true := by decide
example : coversMainReviewMatters true true true false true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市人民代表大会及其常务委员会制定地方性法规条例»
