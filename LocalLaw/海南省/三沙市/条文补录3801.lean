import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二条（节选）　在本市管辖海域内从事航行、勘探、开发、建设、生产、旅游、科学研究及其他相关活动，或者在本市管辖海岛（礁）陆域内从事影响海洋环境活动的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_461eca087b79_2 : Rule := ⟨"在本市管辖海域内从事航行、勘探、开发、建设、生产、旅游、科学研究及其他相关活动，或者在本市管辖海岛（礁）陆域内从事影响海洋环境活动的单位和个人，", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_461eca087b79_2 (e : Evidence) :
    review check_461eca087b79_2 e = .unmet ↔ gap check_461eca087b79_2 e :=
  gap_iff check_461eca087b79_2 e
example : tests check_461eca087b79_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
