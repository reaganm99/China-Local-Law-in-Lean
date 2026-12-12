import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第九条（节选）　大江坪半岛、五显庙半岛规划控制区域内的建（构）筑物高度、体量、外观形象等应当与古城建筑风格相协调，
协调关系核对
-/
def check_4e55d11009e5_9 : Rule := ⟨"大江坪半岛、五显庙半岛规划控制区域内的建（构）筑物高度、体量、外观形象等", .relation, "与", "古城建筑风格", "相协调"⟩
theorem rule_4e55d11009e5_9 (e : Evidence) :
    review check_4e55d11009e5_9 e = .met ↔ fulfilled check_4e55d11009e5_9 e :=
  met_iff check_4e55d11009e5_9 e
example : tests check_4e55d11009e5_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六十二条（节选）　有关专门委员会、法工委应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_dfa8fd5d6c45_62 : Rule := ⟨"有关专门委员会、法工委", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_dfa8fd5d6c45_62 (e : Evidence) :
    review check_dfa8fd5d6c45_62 e = .met ↔ fulfilled check_dfa8fd5d6c45_62 e :=
  met_iff check_dfa8fd5d6c45_62 e
example : tests check_dfa8fd5d6c45_62 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
