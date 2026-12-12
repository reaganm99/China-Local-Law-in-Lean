import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十八条（节选）　市、区人民政府应当按照保护规划改善屯溪老街的基础设施、公共服务设施和居住环境，推动机动车、非机动车停车位和电动车辆充电桩等配套设施建设。
遵照依据核对
-/
def check_0a4f9a15755d_18 : Rule := ⟨"市、区人民政府", .source, "按照", "保护规划改善屯溪老街的基础设施、公共服务设施和居住环境", "推动机动车、非机动车停车位和电动车辆充电桩等配套设施建设"⟩
theorem rule_0a4f9a15755d_18 (e : Evidence) :
    review check_0a4f9a15755d_18 e = .met ↔ fulfilled check_0a4f9a15755d_18 e :=
  met_iff check_0a4f9a15755d_18 e
example : tests check_0a4f9a15755d_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
