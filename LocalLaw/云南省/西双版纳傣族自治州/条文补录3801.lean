import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第二条（节选）　在自治州行政区域内建设和管理自然保护区，应当遵守本条例。
遵守执行核对
-/
def check_345e838f8ecd_2 : Rule := ⟨"在自治州行政区域内建设和管理自然保护区，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_345e838f8ecd_2 (e : Evidence) :
    review check_345e838f8ecd_2 e = .unmet ↔ gap check_345e838f8ecd_2 e :=
  gap_iff check_345e838f8ecd_2 e
example : tests check_345e838f8ecd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
