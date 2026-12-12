import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第二条（节选）　在本市行政区域内从事农业生产经营活动，进行农业面源污染防治，应当遵守本条例。
遵守执行核对
-/
def check_ac4e1145cbad_2 : Rule := ⟨"在本市行政区域内从事农业生产经营活动，进行农业面源污染防治，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ac4e1145cbad_2 (e : Evidence) :
    review check_ac4e1145cbad_2 e = .unmet ↔ gap check_ac4e1145cbad_2 e :=
  gap_iff check_ac4e1145cbad_2 e
example : tests check_ac4e1145cbad_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第三条（节选）　沮漳河流域保护应当坚持生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_ba0116bd5c90_3 : Rule := ⟨"沮漳河流域保护", none, .principle, "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则",
    "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则", [], none⟩
theorem rule_ba0116bd5c90_3 (e : Evidence) :
    review check_ba0116bd5c90_3 e = .unmet ↔ gap check_ba0116bd5c90_3 e :=
  gap_iff check_ba0116bd5c90_3 e
example : tests check_ba0116bd5c90_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
