import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第八条（节选）　各级人民政府设立爱国卫生运动委员会。
委员会的设立记录
-/
def check_7ef417de5629_8 : Rule :=
  ⟨"各级人民政府", "爱国卫生运动委员会", .committee, false⟩
theorem rule_7ef417de5629_8 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_7ef417de5629_8 e ↔ e.authority "各级人民政府" = .yes ∧ e.sameTarget "爱国卫生运动委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_7ef417de5629_8, recorded, h]
example : tests check_7ef417de5629_8 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
