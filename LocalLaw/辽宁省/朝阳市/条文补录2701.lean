import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十八条（节选）　城市交通、市政、园林绿化、消防、地下空间开发等有关专项规划，应当与保护规划相衔接。
衔接关系核对
-/
def check_5a7a2972cd09_18 : Rule := ⟨"城市交通、市政、园林绿化、消防、地下空间开发等有关专项规划，", .relation, "与", "保护规划", "相衔接"⟩
theorem rule_5a7a2972cd09_18 (e : Evidence) :
    review check_5a7a2972cd09_18 e = .met ↔ fulfilled check_5a7a2972cd09_18 e :=
  met_iff check_5a7a2972cd09_18 e
example : tests check_5a7a2972cd09_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十条（节选）　编制工业、农业、能源、生态环境、水利、交通运输、旅游、文物保护等专项规划，应当与气象灾害防御规划相衔接。
衔接关系核对
-/
def check_5f9258328499_10 : Rule := ⟨"编制工业、农业、能源、生态环境、水利、交通运输、旅游、文物保护等专项规划，", .relation, "与", "气象灾害防御规划", "相衔接"⟩
theorem rule_5f9258328499_10 (e : Evidence) :
    review check_5f9258328499_10 e = .met ↔ fulfilled check_5f9258328499_10 e :=
  met_iff check_5f9258328499_10 e
example : tests check_5f9258328499_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第七条（节选）　市、县人民政府应当按照财政事权和支出责任相适应原则，将历史遗留矿山生态修复所需费用纳入本级政府财政预算。
遵照依据核对
-/
def check_727bdd820ceb_7 : Rule := ⟨"市、县人民政府", .source, "按照", "财政事权和支出责任相适应原则", "将历史遗留矿山生态修复所需费用纳入本级政府财政预算"⟩
theorem rule_727bdd820ceb_7 (e : Evidence) :
    review check_727bdd820ceb_7 e = .met ↔ fulfilled check_727bdd820ceb_7 e :=
  met_iff check_727bdd820ceb_7 e
example : tests check_727bdd820ceb_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
