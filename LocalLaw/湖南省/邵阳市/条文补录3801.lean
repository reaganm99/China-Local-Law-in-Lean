import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第三条（节选）　城市绿化应当坚持科学规划、生态优先、因地制宜、植护并重和城市绿地总量只增不减的原则。
原则适用核对
-/
def check_20e99a3c1324_3 : Rule := ⟨"城市绿化", none, .principle, "科学规划、生态优先、因地制宜、植护并重和城市绿地总量只增不减的原则",
    "科学规划、生态优先、因地制宜、植护并重和城市绿地总量只增不减的原则", [], none⟩
theorem rule_20e99a3c1324_3 (e : Evidence) :
    review check_20e99a3c1324_3 e = .unmet ↔ gap check_20e99a3c1324_3 e :=
  gap_iff check_20e99a3c1324_3 e
example : tests check_20e99a3c1324_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
