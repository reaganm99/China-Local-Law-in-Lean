import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十七条（节选）　从事新区开发、旧区改造、住宅小区开发以及车站、大型商场、文化娱乐、旅游景区（点）等人流集散场所建设的单位，应当按照国家、省的有关规定和本市环境卫生专项规划的实际需要，配套建设公共厕所、垃圾收集容器、移动压缩设备、垃圾转运设施、环卫工人休息室等环境卫生设施。
遵照依据核对
-/
def check_67478a49b90c_37 : Rule := ⟨"从事新区开发、旧区改造、住宅小区开发以及车站、大型商场、文化娱乐、旅游景区（点）等人流集散场所建设的单位，", .source, "按照", "国家、省的有关规定和本市环境卫生专项规划的实际需要", "配套建设公共厕所、垃圾收集容器、移动压缩设备、垃圾转运设施、环卫工人休息室等环境卫生设施"⟩
theorem rule_67478a49b90c_37 (e : Evidence) :
    review check_67478a49b90c_37 e = .met ↔ fulfilled check_67478a49b90c_37 e :=
  met_iff check_67478a49b90c_37 e
example : tests check_67478a49b90c_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
