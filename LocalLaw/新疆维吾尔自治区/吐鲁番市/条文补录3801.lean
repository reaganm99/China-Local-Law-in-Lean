import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二条（节选）　凡在本市行政区域内从事林木培育、种植、保护、经营、采伐管理等活动的单位和个人，都应当遵守本条例。
遵守执行核对
-/
def check_25ff0a544b86_2 : Rule := ⟨"凡在本市行政区域内从事林木培育、种植、保护、经营、采伐管理等活动的单位和个人，都", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_25ff0a544b86_2 (e : Evidence) :
    review check_25ff0a544b86_2 e = .unmet ↔ gap check_25ff0a544b86_2 e :=
  gap_iff check_25ff0a544b86_2 e
example : tests check_25ff0a544b86_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
