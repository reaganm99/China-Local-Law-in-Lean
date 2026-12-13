import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十七条（节选）　已建成的违法建设当事人在限期拆除决定法定期限内不申请行政复议或者提起行政诉讼，又不自行拆除或者申请拆除违法建设的，由违法建设处置部门或者乡（镇）人民政府依法实施强制拆除。
备选经办方的同案记录
-/
def check_1160d2022599_27 : Rule :=
  ⟨"已建成的违法建设当事人在限期拆除决定法定期限内不申请行政复议或者提起行政诉讼，又不自行拆除或者申请拆除违法建设的，", "违法建设处置部门", .either "乡（镇）人民政府", "依法实施强制拆除"⟩
theorem rule_1160d2022599_27 (e : Evidence) :
    recorded check_1160d2022599_27 e = true ↔ e.inScope check_1160d2022599_27.context = true ∧
      e.sameMatter = true ∧ required check_1160d2022599_27 e :=
  recorded_iff check_1160d2022599_27 e
example : tests check_1160d2022599_27 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
