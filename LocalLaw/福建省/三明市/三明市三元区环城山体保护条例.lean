import Std

/- 《三明市三元区环城山体保护条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
-/

namespace LocalLaw.«福建省».«三明市».«三明市三元区环城山体保护条例»

/- 原文
第十五条　在重点保护区内，经依法批准，可以进行交通、供水、排水、水利、电力、通信、气象、地震监测等公共基础设施以及国防、军事等特殊用途设施建设；可以根据山体保护规划依山就势、因地制宜进行山体公园、体育运动等市政、景观游赏配套设施建设，发挥山体生态、旅游、休闲功能。
-/

/- 重点保护区民用公共基础设施建设的批准条件。重点保护区内进行条文所列民用公共基础设施建设须依法获批 -/
def publicInfrastructurePermission (listedCivilProject legallyApproved : Bool) : Bool :=
  listedCivilProject && legallyApproved

theorem publicInfrastructureRequiresApproval (listedCivilProject : Bool) :
    publicInfrastructurePermission listedCivilProject false = false := by
  cases listedCivilProject <;> rfl

example : publicInfrastructurePermission true true = true := by decide
example : publicInfrastructurePermission true false = false := by decide

/- 原文
第三十三条　本条例自2022年7月1日起施行。
-/

/- 施行日。以有效公历日期的年月日数字编码核对原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (encodedCalendarDate : Nat) : Bool :=
  decide (20220701 ≤ encodedCalendarDate)

theorem commencementBoundary :
    reachesCommencement 20220701 = true ∧ reachesCommencement 20220630 = false := by decide

example : reachesCommencement 20220701 = true := by decide
example : reachesCommencement 20220630 = false := by decide

end LocalLaw.«福建省».«三明市».«三明市三元区环城山体保护条例»
