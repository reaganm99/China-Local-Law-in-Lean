import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第七条（节选）　建设项目应当按照规划安排附属绿化用地。
遵照依据核对
-/
def check_31bcd5be220a_7 : Rule := ⟨"建设项目", .source, "按照", "规划", "安排附属绿化用地"⟩
theorem rule_31bcd5be220a_7 (e : Evidence) :
    review check_31bcd5be220a_7 e = .met ↔ fulfilled check_31bcd5be220a_7 e :=
  met_iff check_31bcd5be220a_7 e
example : tests check_31bcd5be220a_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十八条（节选）　市、县（区）人民政府应当采取设立湿地自然保护区、湿地公园、湿地自然保护小区等方式，对湿地进行保护。
明示途径核对
-/
def check_5cacc39e9402_18 : Rule := ⟨"市、县（区）人民政府", .means, "采取", "设立湿地自然保护区、湿地公园、湿地自然保护小区等方式", "对湿地进行保护"⟩
theorem rule_5cacc39e9402_18 (e : Evidence) :
    review check_5cacc39e9402_18 e = .met ↔ fulfilled check_5cacc39e9402_18 e :=
  met_iff check_5cacc39e9402_18 e
example : tests check_5cacc39e9402_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第十八条（节选）　市、县（区）人民政府应当根据当地自然条件和经济发展水平，因地制宜地研究、示范和推广高效节水灌溉技术，
遵照依据核对
-/
def check_53638b5fc022_18 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "当地自然条件和经济发展水平", "因地制宜地研究、示范和推广高效节水灌溉技术"⟩
theorem rule_53638b5fc022_18 (e : Evidence) :
    review check_53638b5fc022_18 e = .met ↔ fulfilled check_53638b5fc022_18 e :=
  met_iff check_53638b5fc022_18 e
example : tests check_53638b5fc022_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
