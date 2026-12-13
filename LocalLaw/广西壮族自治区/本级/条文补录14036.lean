import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十四条（节选）　自治区人民代表大会设立议案审查委员会，在自治区人民代表大会主席团领导下负责代表议案的审查工作。
委员会的设立记录
-/
def check_e269e9779c04_14 : Rule :=
  ⟨"自治区人民代表大会", "议案审查委员会", .committee, false⟩
theorem rule_e269e9779c04_14 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_e269e9779c04_14 e ↔ e.authority "自治区人民代表大会" = .yes ∧ e.sameTarget "议案审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_e269e9779c04_14, recorded, h]
example : tests check_e269e9779c04_14 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
