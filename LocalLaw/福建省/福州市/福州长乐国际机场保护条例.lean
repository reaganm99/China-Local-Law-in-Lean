import Std

/- 《福州长乐国际机场保护条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ed8d152d48
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
-/

namespace LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例»

/- 原文
第三十三条　机场管理机构发现违反本条例规定的行为，应当及时报告有关部门，有关行政主管部门应当在接到报告后24小时内到达违法现场，处理违法行为。
-/

/- 机场管理机构报告与行政主管部门到场处理。管理机构发现违法后应及时报告，主管部门应在接报后24小时内到达违法现场并处理。 -/
def responseCompliant (promptReport handled : Bool) (elapsedHours : Nat) : Bool :=
  promptReport && decide (elapsedHours ≤ 24) && handled

theorem arrival_at_twenty_four_hours_is_timely :
    responseCompliant true true 24 = true := by decide

example : responseCompliant true true 23 = true := by decide
example : responseCompliant true true 25 = false := by decide
example : responseCompliant true false 24 = false := by decide

end LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例»


/- 《福州长乐国际机场保护条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ed8d152d48
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
-/

namespace LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例».Extra8

/- 原文
第八条　 
禁止向机场排水沟排放油类、酸液、碱液以及未经消毒处理的含病原体污水。
-/

/- 机场排水沟保护。禁止向机场排水沟排放油酸碱及未经消毒的含病原体污水，只建模禁止范围。 -/
def airportDrainDischargeBanned (intoAirportDrain oilAcidOrAlkali pathogenWastewater disinfected : Bool) : Bool :=
  intoAirportDrain && (oilAcidOrAlkali || (pathogenWastewater && !disinfected))
theorem airportDrainPollutionBanIff (pathogenWastewater disinfected : Bool) :
    airportDrainDischargeBanned true false pathogenWastewater disinfected = true ↔
    pathogenWastewater = true ∧ disinfected = false := by
  cases pathogenWastewater <;> cases disinfected <;> decide
example : airportDrainDischargeBanned true false true false = true := by decide
example : airportDrainDischargeBanned true false true true = false := by decide
example : airportDrainDischargeBanned true true false true = true := by decide

end LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例».Extra8
