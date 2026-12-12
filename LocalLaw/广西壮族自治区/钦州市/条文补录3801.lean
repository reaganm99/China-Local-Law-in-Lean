import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第四条（节选）　历史文化街区的保护，应当遵循政府主导、公众参与、科学规划、保护优先、合理利用的基本原则。
原则适用核对
-/
def check_c2d1111a3d47_4 : Rule := ⟨"历史文化街区的保护，", none, .principle, "政府主导、公众参与、科学规划、保护优先、合理利用的基本原则",
    "政府主导、公众参与、科学规划、保护优先、合理利用的基本原则", [], none⟩
theorem rule_c2d1111a3d47_4 (e : Evidence) :
    review check_c2d1111a3d47_4 e = .unmet ↔ gap check_c2d1111a3d47_4 e :=
  gap_iff check_c2d1111a3d47_4 e
example : tests check_c2d1111a3d47_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第四条（节选）　青年水闸东西干渠管理利用应当遵循科学规划、综合管理、合理利用、政府主导、公众参与的原则。
原则适用核对
-/
def check_47ceeebc13d5_4 : Rule := ⟨"青年水闸东西干渠管理利用", none, .principle, "科学规划、综合管理、合理利用、政府主导、公众参与的原则",
    "科学规划、综合管理、合理利用、政府主导、公众参与的原则", [], none⟩
theorem rule_47ceeebc13d5_4 (e : Evidence) :
    review check_47ceeebc13d5_4 e = .unmet ↔ gap check_47ceeebc13d5_4 e :=
  gap_iff check_47ceeebc13d5_4 e
example : tests check_47ceeebc13d5_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第三条（节选）　饮用水水源保护应当遵循政府主导、科学规划、保护优先、公众参与、确保安全的原则。
原则适用核对
-/
def check_6f5d7de4f754_3 : Rule := ⟨"饮用水水源保护", none, .principle, "政府主导、科学规划、保护优先、公众参与、确保安全的原则",
    "政府主导、科学规划、保护优先、公众参与、确保安全的原则", [], none⟩
theorem rule_6f5d7de4f754_3 (e : Evidence) :
    review check_6f5d7de4f754_3 e = .unmet ↔ gap check_6f5d7de4f754_3 e :=
  gap_iff check_6f5d7de4f754_3 e
example : tests check_6f5d7de4f754_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
