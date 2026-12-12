import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_4a91a1a6dd0d_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4a91a1a6dd0d_2 (e : Evidence) :
    review check_4a91a1a6dd0d_2 e = .unmet ↔ gap check_4a91a1a6dd0d_2 e :=
  gap_iff check_4a91a1a6dd0d_2 e
example : tests check_4a91a1a6dd0d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二条（节选）　在本市黄河三角洲内开展生态保护与修复工作以及从事相关生产生活、开发建设及监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_5658314f30bb_2 : Rule := ⟨"在本市黄河三角洲内开展生态保护与修复工作以及从事相关生产生活、开发建设及监督管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5658314f30bb_2 (e : Evidence) :
    review check_5658314f30bb_2 e = .unmet ↔ gap check_5658314f30bb_2 e :=
  gap_iff check_5658314f30bb_2 e
example : tests check_5658314f30bb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
