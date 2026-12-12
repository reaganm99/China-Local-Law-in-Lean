import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十一条（节选）　有关的专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_3ff67212623f_41 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_3ff67212623f_41 (e : Evidence) :
    review check_3ff67212623f_41 e = .unmet ↔ deficient check_3ff67212623f_41 e :=
  gap_iff check_3ff67212623f_41 e
example : tests check_3ff67212623f_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十六条（节选）　城市公共汽车客运线路的站牌，应当标明线路编号、途经站台（点）、首末班营运时间、所在站台（点）名称、开往方向、运营线路图和票价等内容；
明示记载内容核对
-/
def check_a1349aab887a_16 : Rule := ⟨"城市公共汽车客运线路的站牌，", .record, none, "标明", "线路编号、途经站台（点）、首末班营运时间、所在站台（点）名称、开往方向、运营线路图和票价等内容", []⟩
theorem rule_a1349aab887a_16 (e : Evidence) :
    review check_a1349aab887a_16 e = .unmet ↔ deficient check_a1349aab887a_16 e :=
  gap_iff check_a1349aab887a_16 e
example : tests check_a1349aab887a_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
