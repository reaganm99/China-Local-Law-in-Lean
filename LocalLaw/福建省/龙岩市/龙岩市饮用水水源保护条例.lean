import Std

/- 《龙岩市饮用水水源保护条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市饮用水水源保护条例»

/- 原文
第二十三条　任何单位和个人不得将饮用水水源保护区内的林地及水域发包、出租或者转让给他人从事本条例禁止的行为。
-/

/- 饮用水水源保护区内林地及水域的发包、出租或转让。单位和个人不得将保护区内林地或水域发包、出租或转让给他人用于从事本条例禁止的行为。 -/
inductive ProtectedResource where
  | woodland | waters | other
inductive Disposition where
  | contracting | leasing | transfer | other
def prohibitedDisposition (resource : ProtectedResource) (action : Disposition)
    (inProtectionZone toAnother prohibitedUse : Bool) : Bool :=
  inProtectionZone && toAnother && prohibitedUse && (match resource, action with
    | .other, _ | _, .other => false
    | _, _ => true)
theorem leaseOfProtectedWaterForProhibitedUse :
    prohibitedDisposition .waters .leasing true true true = true := by decide
example : prohibitedDisposition .woodland .transfer true true true = true := by decide
example : prohibitedDisposition .waters .leasing true true false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市饮用水水源保护条例»
