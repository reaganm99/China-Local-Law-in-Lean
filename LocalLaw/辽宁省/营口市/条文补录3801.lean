import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第二条（节选）　在本市行政区域内开发、利用、保护、管理地热水资源的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_0b88e91d8f22_2 : Rule := ⟨"在本市行政区域内开发、利用、保护、管理地热水资源的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0b88e91d8f22_2 (e : Evidence) :
    review check_0b88e91d8f22_2 e = .unmet ↔ gap check_0b88e91d8f22_2 e :=
  gap_iff check_0b88e91d8f22_2 e
example : tests check_0b88e91d8f22_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十六条（节选）　排放废弃地热水应当遵守生态环境保护和排放污水的相关规定。
遵守执行核对
-/
def check_0b88e91d8f22_16 : Rule := ⟨"排放废弃地热水", none, .observe, "生态环境保护和排放污水的相关规定",
    "生态环境保护和排放污水的相关规定", [], none⟩
theorem rule_0b88e91d8f22_16 (e : Evidence) :
    review check_0b88e91d8f22_16 e = .unmet ↔ gap check_0b88e91d8f22_16 e :=
  gap_iff check_0b88e91d8f22_16 e
example : tests check_0b88e91d8f22_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三条（节选）　大气污染防治应当遵循源头防治、规划先行、突出重点、防治结合、综合治理、公众参与、协同控制、损害担责的原则。
原则适用核对
-/
def check_326ad5b7b7fa_3 : Rule := ⟨"大气污染防治", none, .principle, "源头防治、规划先行、突出重点、防治结合、综合治理、公众参与、协同控制、损害担责的原则",
    "源头防治、规划先行、突出重点、防治结合、综合治理、公众参与、协同控制、损害担责的原则", [], none⟩
theorem rule_326ad5b7b7fa_3 (e : Evidence) :
    review check_326ad5b7b7fa_3 e = .unmet ↔ gap check_326ad5b7b7fa_3 e :=
  gap_iff check_326ad5b7b7fa_3 e
example : tests check_326ad5b7b7fa_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
