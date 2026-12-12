import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十二条（节选）　城市建设工程项目基本建设投资中应当包括配套绿化建设经费，
明确事项核对
-/
def check_9df9532956e3_22 : Rule := ⟨"城市建设工程项目基本建设投资中", .specify, none, "包括", "配套绿化建设经费", []⟩
theorem rule_9df9532956e3_22 (e : Evidence) :
    review check_9df9532956e3_22 e = .unmet ↔ deficient check_9df9532956e3_22 e :=
  gap_iff check_9df9532956e3_22 e
example : tests check_9df9532956e3_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
