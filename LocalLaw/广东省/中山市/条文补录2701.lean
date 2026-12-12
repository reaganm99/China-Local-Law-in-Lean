import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十五条（节选）　市人民政府应当根据新技术、新产业、新业态、新模式等市场主体的性质、特点，探索新型监管标准和模式，
遵照依据核对
-/
def check_29b4573f3cc0_45 : Rule := ⟨"市人民政府", .source, "根据", "新技术、新产业、新业态、新模式等市场主体的性质、特点", "探索新型监管标准和模式"⟩
theorem rule_29b4573f3cc0_45 (e : Evidence) :
    review check_29b4573f3cc0_45 e = .met ↔ fulfilled check_29b4573f3cc0_45 e :=
  met_iff check_29b4573f3cc0_45 e
example : tests check_29b4573f3cc0_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十六条（节选）　市生态环境和排水主管部门应当按照职责分工，对工业废水、医疗污水的排放进行指导和监督。
遵照依据核对
-/
def check_90f6773ccffc_26 : Rule := ⟨"市生态环境和排水主管部门", .source, "按照", "职责分工", "对工业废水、医疗污水的排放进行指导和监督"⟩
theorem rule_90f6773ccffc_26 (e : Evidence) :
    review check_90f6773ccffc_26 e = .met ↔ fulfilled check_90f6773ccffc_26 e :=
  met_iff check_90f6773ccffc_26 e
example : tests check_90f6773ccffc_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十八条（节选）　畜禽养殖场、规模化养殖户、屠宰场应当采取防渗漏、防流失、防遗撒措施，防止畜禽养殖、屠宰废水和废弃物对水环境造成污染。
明示途径核对
-/
def check_a0789d8a85d8_18 : Rule := ⟨"畜禽养殖场、规模化养殖户、屠宰场", .means, "采取", "防渗漏、防流失、防遗撒措施", "防止畜禽养殖、屠宰废水和废弃物对水环境造成污染"⟩
theorem rule_a0789d8a85d8_18 (e : Evidence) :
    review check_a0789d8a85d8_18 e = .met ↔ fulfilled check_a0789d8a85d8_18 e :=
  met_iff check_a0789d8a85d8_18 e
example : tests check_a0789d8a85d8_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
