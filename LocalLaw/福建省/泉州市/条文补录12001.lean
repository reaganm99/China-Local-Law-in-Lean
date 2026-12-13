import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第八条（节选）　市人民政府设立华侨历史遗存保护专家库，为华侨历史遗存普查认定、名录管理、保护利用等提供咨询意见和技术指导。
专家库的设立记录
-/
def check_498a603c3610_8 : Rule :=
  ⟨"市人民政府", "华侨历史遗存保护专家库", .panel, false⟩
theorem rule_498a603c3610_8 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_498a603c3610_8 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "华侨历史遗存保护专家库" = .yes ∧
      e.panelCreated = .yes := by
  simp [hasRecord, check_498a603c3610_8, recorded, h]
example : tests check_498a603c3610_8 =
    [true, false, false, false, true, true, true, false, false] := by rfl

end LocalLaw.Supplement
