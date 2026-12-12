import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十四条（节选）　地方性法规制定计划项目建议书应当写明地方性法规项目的名称、规范的主要内容以及制定地方性法规的必要性、可行性等内容。
明示记载内容核对
-/
def check_8dabf71afec6_14 : Rule := ⟨"地方性法规制定计划项目建议书", .record, none, "写明", "地方性法规项目的名称、规范的主要内容以及制定地方性法规的必要性、可行性等内容", []⟩
theorem rule_8dabf71afec6_14 (e : Evidence) :
    review check_8dabf71afec6_14 e = .unmet ↔ deficient check_8dabf71afec6_14 e :=
  gap_iff check_8dabf71afec6_14 e
example : tests check_8dabf71afec6_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十九条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_8dabf71afec6_69 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_8dabf71afec6_69 (e : Evidence) :
    review check_8dabf71afec6_69 e = .unmet ↔ deficient check_8dabf71afec6_69 e :=
  gap_iff check_8dabf71afec6_69 e
example : tests check_8dabf71afec6_69 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第九条（节选）　节水规划应当包括水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容。
明确事项核对
-/
def check_96c2df1d4fe3_9 : Rule := ⟨"节水规划", .specify, none, "包括", "水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容", []⟩
theorem rule_96c2df1d4fe3_9 (e : Evidence) :
    review check_96c2df1d4fe3_9 e = .unmet ↔ deficient check_96c2df1d4fe3_9 e :=
  gap_iff check_96c2df1d4fe3_9 e
example : tests check_96c2df1d4fe3_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
