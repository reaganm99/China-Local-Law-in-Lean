import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十九条（节选）　市人民政府设立高新技术产业发展专项资金，对高新区实行财政支持政策。
基金或专项资金的设立记录
-/
def check_047e107cf487_29 : Rule :=
  ⟨"市人民政府", "高新技术产业发展专项资金", .fund, false⟩
theorem rule_047e107cf487_29 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_047e107cf487_29 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "高新技术产业发展专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_047e107cf487_29, recorded, h]
example : tests check_047e107cf487_29 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
