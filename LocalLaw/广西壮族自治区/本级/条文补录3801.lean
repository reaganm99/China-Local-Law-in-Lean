import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二条（节选）　本自治区行政区域内食用农产品的市场销售应当遵守本条例的规定。
遵守执行核对
-/
def check_17b6ffb4d880_2 : Rule := ⟨"本自治区行政区域内食用农产品的市场销售", some "本自治区行政区域内", .observe, "本条例的规定",
    "本条例的规定", [], none⟩
theorem rule_17b6ffb4d880_2 (e : Evidence) :
    review check_17b6ffb4d880_2 e = .unmet ↔ gap check_17b6ffb4d880_2 e :=
  gap_iff check_17b6ffb4d880_2 e
example : tests check_17b6ffb4d880_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四条（节选）　饮用水水源保护应当遵循科学规划、保护优先、综合治理、公众参与、确保安全的原则。
原则适用核对
-/
def check_7196138b4e4e_4 : Rule := ⟨"饮用水水源保护", none, .principle, "科学规划、保护优先、综合治理、公众参与、确保安全的原则",
    "科学规划、保护优先、综合治理、公众参与、确保安全的原则", [], none⟩
theorem rule_7196138b4e4e_4 (e : Evidence) :
    review check_7196138b4e4e_4 e = .unmet ↔ gap check_7196138b4e4e_4 e :=
  gap_iff check_7196138b4e4e_4 e
example : tests check_7196138b4e4e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
