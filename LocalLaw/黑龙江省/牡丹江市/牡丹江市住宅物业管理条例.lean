import Std

/- 《牡丹江市住宅物业管理条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2022-05-16，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市住宅物业管理条例»

/- 原文
第二十三条　物业在建设工程保修范围和保修期限内出现质量问题的，建设单位应当在接到业主或者物业服务人提出维修要求后二十四小时内到现场核实，对属于保修范围和保修期限内的应当及时处理。
-/

/- 物业保修期内质量问题的现场核实。对保修范围和期限内的质量问题，建设单位接到业主或物业服务人维修要求后，须在二十四小时内到场核实并及时处理。 -/
def warrantyResponseOK (hoursAfterRequest : Nat) (verifiedOnSite promptlyHandled : Bool) : Bool :=
  decide (hoursAfterRequest ≤ 24) && verifiedOnSite && promptlyHandled

theorem lateVerificationFails (hoursAfterRequest : Nat) (verifiedOnSite promptlyHandled : Bool)
    (late : 24 < hoursAfterRequest) :
    warrantyResponseOK hoursAfterRequest verifiedOnSite promptlyHandled = false := by
  have outsideDeadline : ¬ hoursAfterRequest ≤ 24 := by omega
  simp [warrantyResponseOK, outsideDeadline]

example : warrantyResponseOK 24 true true = true := by decide
example : warrantyResponseOK 25 true true = false := by decide
example : warrantyResponseOK 24 false true = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市住宅物业管理条例»
