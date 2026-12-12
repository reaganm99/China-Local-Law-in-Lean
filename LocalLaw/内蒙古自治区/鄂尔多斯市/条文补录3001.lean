import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十一条（节选）　现有中小学校、幼儿园用地面积、建筑面积和办学规模等未达到国家和自治区规定标准的，编制中小学校、幼儿园布局专项规划时应当作出相应的改建、扩建规划。
文书及材料核对
-/
def check_b76a7efce8a9_11 : Rule := ⟨"现有中小学校、幼儿园用地面积、建筑面积和办学规模等未达到国家和自治区规定标准的，编制中小学校、幼儿园布局专项规划时", .submit, none, "作出", "相应的改建、扩建规划", []⟩
theorem rule_b76a7efce8a9_11 (e : Evidence) :
    review check_b76a7efce8a9_11 e = .unmet ↔ deficient check_b76a7efce8a9_11 e :=
  gap_iff check_b76a7efce8a9_11 e
example : tests check_b76a7efce8a9_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十三条（节选）　地方性法规标题的题注应当载明制定机关、批准机关以及通过和批准日期。
明示记载内容核对
-/
def check_9a8ce6c14dde_53 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、批准机关以及通过和批准日期", []⟩
theorem rule_9a8ce6c14dde_53 (e : Evidence) :
    review check_9a8ce6c14dde_53 e = .unmet ↔ deficient check_9a8ce6c14dde_53 e :=
  gap_iff check_9a8ce6c14dde_53 e
example : tests check_9a8ce6c14dde_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
