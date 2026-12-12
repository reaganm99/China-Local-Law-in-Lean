import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十七条（节选）　项目业主、勘察、设计、施工、监理、试验检测等单位应当明确相应责任人，
明确事项核对
-/
def check_896bd4a8338d_17 : Rule := ⟨"项目业主、勘察、设计、施工、监理、试验检测等单位", .specify, none, "明确", "相应责任人", []⟩
theorem rule_896bd4a8338d_17 (e : Evidence) :
    review check_896bd4a8338d_17 e = .unmet ↔ deficient check_896bd4a8338d_17 e :=
  gap_iff check_896bd4a8338d_17 e
example : tests check_896bd4a8338d_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十七条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_1a1ff0c24bb8_47 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_1a1ff0c24bb8_47 (e : Evidence) :
    review check_1a1ff0c24bb8_47 e = .unmet ↔ deficient check_1a1ff0c24bb8_47 e :=
  gap_iff check_1a1ff0c24bb8_47 e
example : tests check_1a1ff0c24bb8_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
