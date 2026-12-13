import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十一条（节选）　乡镇人民代表大会设立代表资格审查委员会。
委员会的设立记录
-/
def check_3a51a5bc3d4f_31 : Rule :=
  ⟨"乡镇人民代表大会", "代表资格审查委员会", .committee, false⟩
theorem rule_3a51a5bc3d4f_31 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_3a51a5bc3d4f_31 e ↔ e.authority "乡镇人民代表大会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_3a51a5bc3d4f_31, recorded, h]
example : tests check_3a51a5bc3d4f_31 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十条（节选）　县级以上人民政府依法设立价格调节基金，专款专用，调控价格，稳定市场。
基金或专项资金的设立记录
-/
def check_1a4f310e09fc_30 : Rule :=
  ⟨"县级以上人民政府", "价格调节基金", .fund, true⟩
theorem rule_1a4f310e09fc_30 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_1a4f310e09fc_30 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "价格调节基金" = .yes ∧
      e.lawful = .yes ∧ e.fundCreated = .yes := by
  simp [hasRecord, check_1a4f310e09fc_30, recorded, h]
example : tests check_1a4f310e09fc_30 =
    [true, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
