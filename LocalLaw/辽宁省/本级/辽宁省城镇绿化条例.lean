import Std

/- 《辽宁省城镇绿化条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省城镇绿化条例»

/- 原文
第三十二条　确因抢险需要砍伐、迁移、修剪树木的，抢险单位可以先行处理，但应当在抢险后四十八小时内向城镇绿化行政主管部门通报，并补办有关手续。
-/

/- 城镇绿化行政主管部门的事后通报及手续。确因抢险需要先行处理树木时，事后须在四十八小时内向城镇绿化行政主管部门通报，并补办手续。 -/
def postResponseProcedure (hoursAfterResponse : Nat) (notifiedAuthority completedFormalities : Bool) : Prop :=
  hoursAfterResponse ≤ 48 ∧ notifiedAuthority = true ∧ completedFormalities = true

theorem postResponseNoticeWithin48Hours {hours : Nat} {notified completed : Bool}
    (procedure : postResponseProcedure hours notified completed) : hours ≤ 48 :=
  procedure.1

example : postResponseProcedure 48 true true := by
  unfold postResponseProcedure
  decide
example : ¬ postResponseProcedure 49 true true := by
  unfold postResponseProcedure
  decide
example : ¬ postResponseProcedure 48 true false := by
  unfold postResponseProcedure
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省城镇绿化条例»
