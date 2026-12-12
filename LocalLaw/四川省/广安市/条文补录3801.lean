import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第二条（节选）　本市行政区域内城市公共汽车驾驶人、乘车人、运营企业以及与城市公共汽车客运安全有关的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_8c036ffcaf24_2 : Rule := ⟨"本市行政区域内城市公共汽车驾驶人、乘车人、运营企业以及与城市公共汽车客运安全有关的单位和个人，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_8c036ffcaf24_2 (e : Evidence) :
    review check_8c036ffcaf24_2 e = .unmet ↔ gap check_8c036ffcaf24_2 e :=
  gap_iff check_8c036ffcaf24_2 e
example : tests check_8c036ffcaf24_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第四条（节选）　集中式饮用水管理应当遵循保障安全、生活用水优先、城乡一体化、从源头到用户全过程严格监督管理的原则。
原则适用核对
-/
def check_6d672fd32cbf_4 : Rule := ⟨"集中式饮用水管理", none, .principle, "保障安全、生活用水优先、城乡一体化、从源头到用户全过程严格监督管理的原则",
    "保障安全、生活用水优先、城乡一体化、从源头到用户全过程严格监督管理的原则", [], none⟩
theorem rule_6d672fd32cbf_4 (e : Evidence) :
    review check_6d672fd32cbf_4 e = .unmet ↔ gap check_6d672fd32cbf_4 e :=
  gap_iff check_6d672fd32cbf_4 e
example : tests check_6d672fd32cbf_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
