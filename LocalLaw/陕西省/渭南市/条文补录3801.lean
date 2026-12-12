import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十二条（节选）　商业经营活动以及在街道、广场、公园等公共场所的娱乐、集会等活动，应当遵守环境噪声排放标准有关规定。
遵守执行核对
-/
def check_b8fd2ca845e3_32 : Rule := ⟨"商业经营活动以及在街道、广场、公园等公共场所的娱乐、集会等活动，", none, .observe, "环境噪声排放标准有关规定",
    "环境噪声排放标准有关规定", [], none⟩
theorem rule_b8fd2ca845e3_32 (e : Evidence) :
    review check_b8fd2ca845e3_32 e = .unmet ↔ gap check_b8fd2ca845e3_32 e :=
  gap_iff check_b8fd2ca845e3_32 e
example : tests check_b8fd2ca845e3_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第四条（节选）　海绵城市建设管理应当遵循生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_8e637a517c4f_4 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_8e637a517c4f_4 (e : Evidence) :
    review check_8e637a517c4f_4 e = .unmet ↔ gap check_8e637a517c4f_4 e :=
  gap_iff check_8e637a517c4f_4 e
example : tests check_8e637a517c4f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第四条（节选）　建筑工地扬尘污染防治应当坚持预防为主、源头治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_f964e7431002_4 : Rule := ⟨"建筑工地扬尘污染防治", none, .principle, "预防为主、源头治理、公众参与、损害担责的原则",
    "预防为主、源头治理、公众参与、损害担责的原则", [], none⟩
theorem rule_f964e7431002_4 (e : Evidence) :
    review check_f964e7431002_4 e = .unmet ↔ gap check_f964e7431002_4 e :=
  gap_iff check_f964e7431002_4 e
example : tests check_f964e7431002_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
