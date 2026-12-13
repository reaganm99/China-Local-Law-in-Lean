import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十五条（节选）　制定机关应当根据各自的职责范围，定期对有关地方性法规、自治条例和单行条例实施清理，发现地方性法规、自治条例和单行条例的内容与法律、行政法规、自治区地方性法规相抵触，与现实情况不相适应，或者与相关地方性法规、自治条例和单行条例不协调的，应当提出修改或者废止的意见和建议，由有关的专门委员会汇总并向主任会议提出清理情况的报告。
明列经办方与办理记录
-/
def check_f8464127ec6a_45 : Rule :=
  ⟨"制定机关应当根据各自的职责范围，定期对有关地方性法规、自治条例和单行条例实施清理，发现地方性法规、自治条例和单行条例的内容与法律、行政法规、自治区地方性法规相抵触，与现实情况不相适应，或者与相关地方性法规、自治条例和单行条例不协调的，应当提出修改或者废止的意见和建议，", "有关的专门委员会", .listed, "汇总并向主任会议提出清理情况的报告"⟩
theorem rule_f8464127ec6a_45 (e : Evidence) :
    recorded check_f8464127ec6a_45 e = true ↔ e.inScope check_f8464127ec6a_45.context = true ∧
      e.sameMatter = true ∧ required check_f8464127ec6a_45 e :=
  recorded_iff check_f8464127ec6a_45 e
example : tests check_f8464127ec6a_45 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
