import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第六条（节选）　市人民政府设立城墙保护委员会，负责协调、指导城墙保护工作重大事项。
委员会的设立记录
-/
def check_36ace71d0dac_6 : Rule :=
  ⟨"市人民政府", "城墙保护委员会", .committee, false⟩
theorem rule_36ace71d0dac_6 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_36ace71d0dac_6 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "城墙保护委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_36ace71d0dac_6, recorded, h]
example : tests check_36ace71d0dac_6 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
