import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第十六条（节选）　村庄建设应当根据地理位置、自然条件、文化特色、民风民俗等要素，保护历史文化遗迹、自然景观和人文风貌等优秀农耕文化遗产，
遵照依据核对
-/
def check_ff5879871bbb_16 : Rule := ⟨"村庄建设", .source, "根据", "地理位置、自然条件、文化特色、民风民俗等要素", "保护历史文化遗迹、自然景观和人文风貌等优秀农耕文化遗产"⟩
theorem rule_ff5879871bbb_16 (e : Evidence) :
    review check_ff5879871bbb_16 e = .met ↔ fulfilled check_ff5879871bbb_16 e :=
  met_iff check_ff5879871bbb_16 e
example : tests check_ff5879871bbb_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十六条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处及相关部门应当通过各种宣传手段，引导市民合理处理生活垃圾，
明示途径核对
-/
def check_5665a8b31a23_16 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处及相关部门", .means, "通过", "各种宣传手段", "引导市民合理处理生活垃圾"⟩
theorem rule_5665a8b31a23_16 (e : Evidence) :
    review check_5665a8b31a23_16 e = .met ↔ fulfilled check_5665a8b31a23_16 e :=
  met_iff check_5665a8b31a23_16 e
example : tests check_5665a8b31a23_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
