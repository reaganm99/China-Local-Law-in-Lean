import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第四条（节选）　白头叶猴栖息地保护应当遵循严格保护、生态优先、科学利用、公众参与、可持续发展的原则。
原则适用核对
-/
def check_719c4c6a3d9c_4 : Rule := ⟨"白头叶猴栖息地保护", none, .principle, "严格保护、生态优先、科学利用、公众参与、可持续发展的原则",
    "严格保护、生态优先、科学利用、公众参与、可持续发展的原则", [], none⟩
theorem rule_719c4c6a3d9c_4 (e : Evidence) :
    review check_719c4c6a3d9c_4 e = .unmet ↔ gap check_719c4c6a3d9c_4 e :=
  gap_iff check_719c4c6a3d9c_4 e
example : tests check_719c4c6a3d9c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第四条（节选）　龙峡山保护应当坚持生态优先、科学规划、严格保护、永续利用、公众参与的原则。
原则适用核对
-/
def check_775a4520fdea_4 : Rule := ⟨"龙峡山保护", none, .principle, "生态优先、科学规划、严格保护、永续利用、公众参与的原则",
    "生态优先、科学规划、严格保护、永续利用、公众参与的原则", [], none⟩
theorem rule_775a4520fdea_4 (e : Evidence) :
    review check_775a4520fdea_4 e = .unmet ↔ gap check_775a4520fdea_4 e :=
  gap_iff check_775a4520fdea_4 e
example : tests check_775a4520fdea_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
