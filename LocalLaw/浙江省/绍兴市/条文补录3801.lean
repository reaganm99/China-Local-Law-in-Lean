import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第二十条（节选）　新建跨越大运河河道的桥梁、管线等设施，应当符合大运河通航要求。
符合要求核对
-/
def check_635aa00eeb3c_20 : Rule := ⟨"新建跨越大运河河道的桥梁、管线等设施，", none, .matchRule, "大运河通航要求",
    "大运河通航要求", [], none⟩
theorem rule_635aa00eeb3c_20 (e : Evidence) :
    review check_635aa00eeb3c_20 e = .unmet ↔ gap check_635aa00eeb3c_20 e :=
  gap_iff check_635aa00eeb3c_20 e
example : tests check_635aa00eeb3c_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第五条（节选）　发展和改革、经济和信息化、财政、自然资源和规划、住房和城乡建设、农业农村、卫生健康、城市管理等行政主管部门应当按照各自职责和本条例的规定，共同做好水资源保护相关的监督管理工作。
依规办理核对
-/
def check_28af1bb4ab61_5 : Rule := ⟨"发展和改革、经济和信息化、财政、自然资源和规划、住房和城乡建设、农业农村、卫生健康、城市管理等行政主管部门", none, .applyRule, "各自职责和本条例的规定",
    "各自职责和本条例的规定", [], some "共同做好水资源保护相关的监督管理工作"⟩
theorem rule_28af1bb4ab61_5 (e : Evidence) :
    review check_28af1bb4ab61_5 e = .unmet ↔ gap check_28af1bb4ab61_5 e :=
  gap_iff check_28af1bb4ab61_5 e
example : tests check_28af1bb4ab61_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第三条（节选）　绍兴老字号保护与发展工作应当坚持政府引导和市场主导相结合、经济价值和文化价值相结合、守正和创新相结合的原则。
原则适用核对
-/
def check_bb72ebc40a63_3 : Rule := ⟨"绍兴老字号保护与发展工作", none, .principle, "政府引导和市场主导相结合、经济价值和文化价值相结合、守正和创新相结合的原则",
    "政府引导和市场主导相结合、经济价值和文化价值相结合、守正和创新相结合的原则", [], none⟩
theorem rule_bb72ebc40a63_3 (e : Evidence) :
    review check_bb72ebc40a63_3 e = .unmet ↔ gap check_bb72ebc40a63_3 e :=
  gap_iff check_bb72ebc40a63_3 e
example : tests check_bb72ebc40a63_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
