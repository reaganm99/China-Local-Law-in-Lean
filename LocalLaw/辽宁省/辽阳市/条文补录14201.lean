import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第二十二条（节选）　各级政府机关和有关部门、单位的工作人员违反本条例规定的，由有关部门按照有关规定，视情节轻重给予通报批评、停职检查、调整职务、引咎辞职、责令辞职、降职、免职、辞退等处理。
明列经办方与办理记录
-/
def check_f0533ce8fba7_22 : Rule :=
  ⟨"各级政府机关和有关部门、单位的工作人员违反本条例规定的，", "有关部门", .listed, "按照有关规定，视情节轻重给予通报批评、停职检查、调整职务、引咎辞职、责令辞职、降职、免职、辞退等处理"⟩
theorem rule_f0533ce8fba7_22 (e : Evidence) :
    recorded check_f0533ce8fba7_22 e = true ↔ e.inScope check_f0533ce8fba7_22.context = true ∧
      e.sameMatter = true ∧ required check_f0533ce8fba7_22 e :=
  recorded_iff check_f0533ce8fba7_22 e
example : tests check_f0533ce8fba7_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
