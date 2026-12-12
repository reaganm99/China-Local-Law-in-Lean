import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十四条（节选）　公布地方性法规的公告应当载明制定机关、批准机关和通过、批准、施行日期。
明示记载内容核对
-/
def check_ceb1fe453721_74 : Rule := ⟨"公布地方性法规的公告", .record, none, "载明", "制定机关、批准机关和通过、批准、施行日期", []⟩
theorem rule_ceb1fe453721_74 (e : Evidence) :
    review check_ceb1fe453721_74 e = .unmet ↔ deficient check_ceb1fe453721_74 e :=
  gap_iff check_ceb1fe453721_74 e
example : tests check_ceb1fe453721_74 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十一条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_62d3c5eccecc_51 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_62d3c5eccecc_51 (e : Evidence) :
    review check_62d3c5eccecc_51 e = .unmet ↔ deficient check_62d3c5eccecc_51 e :=
  gap_iff check_62d3c5eccecc_51 e
example : tests check_62d3c5eccecc_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_62d3c5eccecc_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_62d3c5eccecc_55 (e : Evidence) :
    review check_62d3c5eccecc_55 e = .unmet ↔ deficient check_62d3c5eccecc_55 e :=
  gap_iff check_62d3c5eccecc_55 e
example : tests check_62d3c5eccecc_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
