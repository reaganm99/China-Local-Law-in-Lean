import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十八条（节选）　县级以上人民政府依法设立价格调节基金，调控价格，稳定市场。
基金或专项资金的设立记录
-/
def check_44b241a4025d_28 : Rule :=
  ⟨"县级以上人民政府", "价格调节基金", .fund, true⟩
theorem rule_44b241a4025d_28 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_44b241a4025d_28 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "价格调节基金" = .yes ∧
      e.lawful = .yes ∧ e.fundCreated = .yes := by
  simp [hasRecord, check_44b241a4025d_28, recorded, h]
example : tests check_44b241a4025d_28 =
    [true, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
