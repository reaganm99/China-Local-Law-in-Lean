import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第三条（节选）　在保护区内从事保护管理、建设利用、科学研究、宣传教育和生产经营等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_f3c4a32e9515_3 : Rule := ⟨"在保护区内从事保护管理、建设利用、科学研究、宣传教育和生产经营等活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f3c4a32e9515_3 (e : Evidence) :
    review check_f3c4a32e9515_3 e = .unmet ↔ gap check_f3c4a32e9515_3 e :=
  gap_iff check_f3c4a32e9515_3 e
example : tests check_f3c4a32e9515_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
