import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二条（节选）　在七彩丹霞保护范围内进行保护管理、科学研究、教学实践、商贸服务、旅游和建设等活动，应当遵守本条例。
遵守执行核对
-/
def check_b7e42252e9a9_2 : Rule := ⟨"在七彩丹霞保护范围内进行保护管理、科学研究、教学实践、商贸服务、旅游和建设等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b7e42252e9a9_2 (e : Evidence) :
    review check_b7e42252e9a9_2 e = .unmet ↔ gap check_b7e42252e9a9_2 e :=
  gap_iff check_b7e42252e9a9_2 e
example : tests check_b7e42252e9a9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第三条（节选）　城市管理应当坚持政府主导、公众参与、以人为本、服务为先、源头管控、依法治理、权责一致的原则。
原则适用核对
-/
def check_bdbdb847ecdf_3 : Rule := ⟨"城市管理", none, .principle, "政府主导、公众参与、以人为本、服务为先、源头管控、依法治理、权责一致的原则",
    "政府主导、公众参与、以人为本、服务为先、源头管控、依法治理、权责一致的原则", [], none⟩
theorem rule_bdbdb847ecdf_3 (e : Evidence) :
    review check_bdbdb847ecdf_3 e = .unmet ↔ gap check_bdbdb847ecdf_3 e :=
  gap_iff check_bdbdb847ecdf_3 e
example : tests check_bdbdb847ecdf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二条（节选）　车辆驾驶人、行人、乘车人以及与城市道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_36941edfa4e5_2 : Rule := ⟨"车辆驾驶人、行人、乘车人以及与城市道路交通活动有关的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_36941edfa4e5_2 (e : Evidence) :
    review check_36941edfa4e5_2 e = .unmet ↔ gap check_36941edfa4e5_2 e :=
  gap_iff check_36941edfa4e5_2 e
example : tests check_36941edfa4e5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
