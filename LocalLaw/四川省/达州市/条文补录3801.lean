import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第四条（节选）　集中式饮用水水源保护应当遵循科学规划、统筹兼顾、保护优先、预防为主、防治结合、强化监管、确保安全的原则。
原则适用核对
-/
def check_2e4ec1da35e5_4 : Rule := ⟨"集中式饮用水水源保护", none, .principle, "科学规划、统筹兼顾、保护优先、预防为主、防治结合、强化监管、确保安全的原则",
    "科学规划、统筹兼顾、保护优先、预防为主、防治结合、强化监管、确保安全的原则", [], none⟩
theorem rule_2e4ec1da35e5_4 (e : Evidence) :
    review check_2e4ec1da35e5_4 e = .unmet ↔ gap check_2e4ec1da35e5_4 e :=
  gap_iff check_2e4ec1da35e5_4 e
example : tests check_2e4ec1da35e5_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十七条（节选）　城市备用水源或者应急水源的水质和水量应当符合国家及省饮用水水源相关标准要求。
符合要求核对
-/
def check_2e4ec1da35e5_17 : Rule := ⟨"城市备用水源或者应急水源的水质和水量", none, .matchRule, "国家及省饮用水水源相关标准要求",
    "国家及省饮用水水源相关标准要求", [], none⟩
theorem rule_2e4ec1da35e5_17 (e : Evidence) :
    review check_2e4ec1da35e5_17 e = .unmet ↔ gap check_2e4ec1da35e5_17 e :=
  gap_iff check_2e4ec1da35e5_17 e
example : tests check_2e4ec1da35e5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
