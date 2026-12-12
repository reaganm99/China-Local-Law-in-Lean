import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第九条（节选）　市、县（区）人民政府应当根据绿化规划和责任分工，下达年度绿化任务，
遵照依据核对
-/
def check_97f37fe3d4c7_9 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "绿化规划和责任分工", "下达年度绿化任务"⟩
theorem rule_97f37fe3d4c7_9 (e : Evidence) :
    review check_97f37fe3d4c7_9 e = .met ↔ fulfilled check_97f37fe3d4c7_9 e :=
  met_iff check_97f37fe3d4c7_9 e
example : tests check_97f37fe3d4c7_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十二条（节选）　市人民政府年度立法计划应当与常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_c9885e79679d_12 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_c9885e79679d_12 (e : Evidence) :
    review check_c9885e79679d_12 e = .met ↔ fulfilled check_c9885e79679d_12 e :=
  met_iff check_c9885e79679d_12 e
example : tests check_c9885e79679d_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第八条（节选）　新闻媒体应当采取多种形式加强雅鲁藏布江生态保护宣传工作，
明示途径核对
-/
def check_c45053ce1cc2_8 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "加强雅鲁藏布江生态保护宣传工作"⟩
theorem rule_c45053ce1cc2_8 (e : Evidence) :
    review check_c45053ce1cc2_8 e = .met ↔ fulfilled check_c45053ce1cc2_8 e :=
  met_iff check_c45053ce1cc2_8 e
example : tests check_c45053ce1cc2_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十四条（节选）　市、雅鲁藏布江流域县（区）、乡（镇）人民政府应当采取有效措施，加强人工林的抚育和管护，
明示途径核对
-/
def check_c45053ce1cc2_24 : Rule := ⟨"市、雅鲁藏布江流域县（区）、乡（镇）人民政府", .means, "采取", "有效措施", "加强人工林的抚育和管护"⟩
theorem rule_c45053ce1cc2_24 (e : Evidence) :
    review check_c45053ce1cc2_24 e = .met ↔ fulfilled check_c45053ce1cc2_24 e :=
  met_iff check_c45053ce1cc2_24 e
example : tests check_c45053ce1cc2_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
