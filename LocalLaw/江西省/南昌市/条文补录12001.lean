import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第五条（节选）　市人民政府设立历史文化名城保护委员会，负责研究历史文化名城保护中的重大事项，指导、协调历史文化名城保护工作。
委员会的设立记录
-/
def check_1b54e1fab548_5 : Rule :=
  ⟨"市人民政府", "历史文化名城保护委员会", .committee, false⟩
theorem rule_1b54e1fab548_5 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_1b54e1fab548_5 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "历史文化名城保护委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_1b54e1fab548_5, recorded, h]
example : tests check_1b54e1fab548_5 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
