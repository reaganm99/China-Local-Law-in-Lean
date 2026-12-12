import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十一条（节选）　城乡社区综合服务设施的用水、用电、用气，应当按照当地居（村）民生活类价格标准收取。
遵照依据核对
-/
def check_dc728825f41d_41 : Rule := ⟨"城乡社区综合服务设施的用水、用电、用气，", .source, "按照", "当地居（村）民生活类价格标准", "收取"⟩
theorem rule_dc728825f41d_41 (e : Evidence) :
    review check_dc728825f41d_41 e = .met ↔ fulfilled check_dc728825f41d_41 e :=
  met_iff check_dc728825f41d_41 e
example : tests check_dc728825f41d_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十五条（节选）　建设单位在排水设施验收前，应当按照排水管道检测与评估等有关标准和技术规程，对排水管道进行检测，
遵照依据核对
-/
def check_667813961dc9_15 : Rule := ⟨"建设单位在排水设施验收前，", .source, "按照", "排水管道检测与评估等有关标准和技术规程", "对排水管道进行检测"⟩
theorem rule_667813961dc9_15 (e : Evidence) :
    review check_667813961dc9_15 e = .met ↔ fulfilled check_667813961dc9_15 e :=
  met_iff check_667813961dc9_15 e
example : tests check_667813961dc9_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第九条（节选）　新建、改建、扩建城市道路，应当按照国家标准，将交通安全设施与主体工程同时规划、同时设计、同时施工、同时验收、同时投入使用。
遵照依据核对
-/
def check_946462194ae8_9 : Rule := ⟨"新建、改建、扩建城市道路，", .source, "按照", "国家标准", "将交通安全设施与主体工程同时规划、同时设计、同时施工、同时验收、同时投入使用"⟩
theorem rule_946462194ae8_9 (e : Evidence) :
    review check_946462194ae8_9 e = .met ↔ fulfilled check_946462194ae8_9 e :=
  met_iff check_946462194ae8_9 e
example : tests check_946462194ae8_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
