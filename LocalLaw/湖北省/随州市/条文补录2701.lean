import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第九条（节选）　府澴河流域各项规划的编制、重大建设项目的布局应当与水资源条件和生态环境保护需求相适应，
适应关系核对
-/
def check_df40b98d88bb_9 : Rule := ⟨"府澴河流域各项规划的编制、重大建设项目的布局", .relation, "与", "水资源条件和生态环境保护需求", "相适应"⟩
theorem rule_df40b98d88bb_9 (e : Evidence) :
    review check_df40b98d88bb_9 e = .met ↔ fulfilled check_df40b98d88bb_9 e :=
  met_iff check_df40b98d88bb_9 e
example : tests check_df40b98d88bb_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当根据本地实际情况，制定互联网租赁电动自行车调控政策，
遵照依据核对
-/
def check_fb02ac69ccf7_29 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "本地实际情况", "制定互联网租赁电动自行车调控政策"⟩
theorem rule_fb02ac69ccf7_29 (e : Evidence) :
    review check_fb02ac69ccf7_29 e = .met ↔ fulfilled check_fb02ac69ccf7_29 e :=
  met_iff check_fb02ac69ccf7_29 e
example : tests check_fb02ac69ccf7_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
