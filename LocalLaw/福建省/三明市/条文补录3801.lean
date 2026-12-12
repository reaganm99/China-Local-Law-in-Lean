import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第三条（节选）　山体保护应当坚持预防为主、生态优先、科学规划、系统治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_ff7e433215ed_3 : Rule := ⟨"山体保护", none, .principle, "预防为主、生态优先、科学规划、系统治理、公众参与、损害担责的原则",
    "预防为主、生态优先、科学规划、系统治理、公众参与、损害担责的原则", [], none⟩
theorem rule_ff7e433215ed_3 (e : Evidence) :
    review check_ff7e433215ed_3 e = .unmet ↔ gap check_ff7e433215ed_3 e :=
  gap_iff check_ff7e433215ed_3 e
example : tests check_ff7e433215ed_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第四条（节选）　水库水源保护应当遵循科学规划、保护优先、系统治理、绿色发展、生态补偿、公众参与、损害担责的原则。
原则适用核对
-/
def check_c728bf1fa98c_4 : Rule := ⟨"水库水源保护", none, .principle, "科学规划、保护优先、系统治理、绿色发展、生态补偿、公众参与、损害担责的原则",
    "科学规划、保护优先、系统治理、绿色发展、生态补偿、公众参与、损害担责的原则", [], none⟩
theorem rule_c728bf1fa98c_4 (e : Evidence) :
    review check_c728bf1fa98c_4 e = .unmet ↔ gap check_c728bf1fa98c_4 e :=
  gap_iff check_c728bf1fa98c_4 e
example : tests check_c728bf1fa98c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第三条（节选）　扬尘污染防治应当坚持预防为主、防治结合、多方共治、损害担责的原则。
原则适用核对
-/
def check_51ba0741494a_3 : Rule := ⟨"扬尘污染防治", none, .principle, "预防为主、防治结合、多方共治、损害担责的原则",
    "预防为主、防治结合、多方共治、损害担责的原则", [], none⟩
theorem rule_51ba0741494a_3 (e : Evidence) :
    review check_51ba0741494a_3 e = .unmet ↔ gap check_51ba0741494a_3 e :=
  gap_iff check_51ba0741494a_3 e
example : tests check_51ba0741494a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
