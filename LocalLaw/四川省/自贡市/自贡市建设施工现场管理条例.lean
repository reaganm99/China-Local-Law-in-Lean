import Std

/- 《自贡市建设施工现场管理条例》
自贡市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市建设施工现场管理条例»

/- 原文
第五十条　本条例规定的行政处罚已纳入城市管理综合执法范围的，由市、县级城市管理和综合执法主管部门实施。
-/

/- 综合行政执法。纳入城市管理综合执法范围时由相关主管部门实施处罚 -/
inductive Article50Assignment where
  | cityOrCountyUrbanManagement | unspecifiedByArticle
  deriving DecidableEq

def article50Assignment (penaltyUnderOrdinance incorporated : Bool) :
    Article50Assignment :=
  if penaltyUnderOrdinance && incorporated then .cityOrCountyUrbanManagement
  else .unspecifiedByArticle

theorem administrativeEnforcementRequiresInclusion (underOrdinance : Bool) :
    article50Assignment underOrdinance false = .unspecifiedByArticle := by
  cases underOrdinance <;> decide

example : article50Assignment true true = .cityOrCountyUrbanManagement := by decide
example : article50Assignment false true = .unspecifiedByArticle := by decide

/- 原文
第五十四条　本条例自2021年1月1日起施行。
-/

/- 说明：原文施行日期。以本条载明的2021年1月1日为施行起点 -/
def article54ReachedCommencement (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem commencementBoundaryIsJanuaryFirst2021 :
    article54ReachedCommencement 20210101 = true ∧
    article54ReachedCommencement 20201231 = false := by decide

example : article54ReachedCommencement 20210102 = true := by decide
example : article54ReachedCommencement 20201230 = false := by decide

end LocalLaw.«四川省».«自贡市».«自贡市建设施工现场管理条例»
