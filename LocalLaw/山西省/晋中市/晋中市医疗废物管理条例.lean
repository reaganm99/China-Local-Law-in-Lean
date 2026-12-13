import Std

/- 《晋中市医疗废物管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市医疗废物管理条例»

/- 原文
第十六条　医疗卫生机构和医疗废物集中处置单位，应当分别建立医疗废物工作登记台账，台账内容应当包含医疗废物来源、种类、数量或重量、包装贮存时间、去向、处置方法、移交时间、移交人签名。登记资料至少保存3年。
-/

/- 医疗废物台账。分别建账并记录法定项目，资料至少保存三年。 -/
def LedgerCompliant (separate source kind quantity weight storage destination disposal transfer signature : Bool) (years : Nat) : Prop :=
  (separate && source && kind && (quantity || weight) && storage && destination &&
    disposal && transfer && signature) = true ∧ 3 ≤ years

theorem ledger_requires_three_years {separate source kind quantity weight storage destination disposal transfer signature : Bool} {years : Nat}
    (h : LedgerCompliant separate source kind quantity weight storage destination disposal transfer signature years) :
    3 ≤ years := h.2

example : LedgerCompliant true true true false true true true true true true 3 := by
  unfold LedgerCompliant
  decide
example : ¬ LedgerCompliant true true true true false true true true true true 2 := by
  unfold LedgerCompliant
  decide

/- 原文
第十七条　医疗废物的运输路线应当避开水源保护地等生态环境敏感区域。
-/

/- 运输路线的生态限制。运输路线应避开水源保护地和其他生态环境敏感区域。 -/
def RouteAvoidsSensitiveAreas (crossesWaterProtection crossesOtherSensitive : Bool) : Bool :=
  !crossesWaterProtection && !crossesOtherSensitive

theorem water_protection_area_blocks_route (crossesOtherSensitive : Bool) :
    RouteAvoidsSensitiveAreas true crossesOtherSensitive = false := rfl

example : RouteAvoidsSensitiveAreas false false = true := rfl
example : RouteAvoidsSensitiveAreas false true = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市医疗废物管理条例»
