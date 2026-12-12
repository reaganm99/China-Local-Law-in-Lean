import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第八条（节选）　地方立法应当遵循立法法确立的指导思想和基本原则；
原则适用核对
-/
def check_ff67299ea24b_8 : Rule := ⟨"地方立法", none, .principle, "立法法确立的指导思想和基本原则",
    "立法法确立的指导思想和基本原则", [], none⟩
theorem rule_ff67299ea24b_8 (e : Evidence) :
    review check_ff67299ea24b_8 e = .unmet ↔ gap check_ff67299ea24b_8 e :=
  gap_iff check_ff67299ea24b_8 e
example : tests check_ff67299ea24b_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第三十一条（节选）　长治高新技术产业开发区、长治经济技术开发区以及各县（区）经济技术开发区应当按照本条例规定做好本辖区海绵城市建设和管理工作。
依规办理核对
-/
def check_f0ec535b201b_31 : Rule := ⟨"长治高新技术产业开发区、长治经济技术开发区以及各县（区）经济技术开发区", none, .applyRule, "本条例规定",
    "本条例规定", [], some "做好本辖区海绵城市建设和管理工作"⟩
theorem rule_f0ec535b201b_31 (e : Evidence) :
    review check_f0ec535b201b_31 e = .unmet ↔ gap check_f0ec535b201b_31 e :=
  gap_iff check_f0ec535b201b_31 e
example : tests check_f0ec535b201b_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、多元共治、绿色节能、便民高效的原则。
原则适用核对
-/
def check_c8d1b7493e21_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治、绿色节能、便民高效的原则",
    "安全第一、预防为主、权责明确、多元共治、绿色节能、便民高效的原则", [], none⟩
theorem rule_c8d1b7493e21_3 (e : Evidence) :
    review check_c8d1b7493e21_3 e = .unmet ↔ gap check_c8d1b7493e21_3 e :=
  gap_iff check_c8d1b7493e21_3 e
example : tests check_c8d1b7493e21_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第四条（节选）　辛安泉饮用水水源地保护和管理应当遵循科学规划、预防为主、节约优先、集约利用、生态保护、损害担责、确保安全的原则。
原则适用核对
-/
def check_2d76088cec0c_4 : Rule := ⟨"辛安泉饮用水水源地保护和管理", none, .principle, "科学规划、预防为主、节约优先、集约利用、生态保护、损害担责、确保安全的原则",
    "科学规划、预防为主、节约优先、集约利用、生态保护、损害担责、确保安全的原则", [], none⟩
theorem rule_2d76088cec0c_4 (e : Evidence) :
    review check_2d76088cec0c_4 e = .unmet ↔ gap check_2d76088cec0c_4 e :=
  gap_iff check_2d76088cec0c_4 e
example : tests check_2d76088cec0c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
