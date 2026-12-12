import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十二条（节选）　地方性法规标题的题注应当载明制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_de3dc0281809_62 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_de3dc0281809_62 (e : Evidence) :
    review check_de3dc0281809_62 e = .unmet ↔ deficient check_de3dc0281809_62 e :=
  gap_iff check_de3dc0281809_62 e
example : tests check_de3dc0281809_62 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十九条（节选）　市、县（市、区）各部门、单位应当明确本部门、单位负责心理健康服务工作的机构和人员。
明确事项核对
-/
def check_c22166a9042d_19 : Rule := ⟨"市、县（市、区）各部门、单位", .specify, none, "明确", "本部门、单位负责心理健康服务工作的机构和人员", []⟩
theorem rule_c22166a9042d_19 (e : Evidence) :
    review check_c22166a9042d_19 e = .unmet ↔ deficient check_c22166a9042d_19 e :=
  gap_iff check_c22166a9042d_19 e
example : tests check_c22166a9042d_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
