import Std

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
按索引 2026-06-05 公布版本，2026-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«承德市».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的法规案，经常务委员会审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«承德市».«草案征求意见»


/- 《承德市制定地方性法规条例》
承德市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
-/

namespace LocalLaw.«河北省».«承德市».«承德市制定地方性法规条例».Extra49

/- 原文
第四十九条　地方性法规的名称一般采用条例、实施办法、规定、决定、规则等形式。
-/

/- 法规名称的一般形式。地方性法规名称通常用条例、实施办法、规定、决定、规则等形式。 -/
inductive RegulationTitleForm where
  | ordinance | implementingMeasures | provisions | decision | rules | other
  deriving DecidableEq

def explicitlyListedTitleForm : RegulationTitleForm → Bool
  | .ordinance | .implementingMeasures | .provisions | .decision | .rules => true
  | .other => false

theorem listedRegulationNamingForms (form : RegulationTitleForm) :
    explicitlyListedTitleForm form = true ↔ form ≠ .other := by
  cases form <;> decide

example : explicitlyListedTitleForm .implementingMeasures = true := by decide
example : explicitlyListedTitleForm .other = false := by decide

end LocalLaw.«河北省».«承德市».«承德市制定地方性法规条例».Extra49
