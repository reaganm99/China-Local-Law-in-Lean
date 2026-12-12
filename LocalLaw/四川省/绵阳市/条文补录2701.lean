import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十七条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_72594047bd5b_17 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_72594047bd5b_17 (e : Evidence) :
    review check_72594047bd5b_17 e = .met ↔ fulfilled check_72594047bd5b_17 e :=
  met_iff check_72594047bd5b_17 e
example : tests check_72594047bd5b_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十条（节选）　城市新建区域应当按照海绵城市建设指标要求和内容，实施海绵城市建设。
遵照依据核对
-/
def check_660871b695af_10 : Rule := ⟨"城市新建区域", .source, "按照", "海绵城市建设指标要求和内容", "实施海绵城市建设"⟩
theorem rule_660871b695af_10 (e : Evidence) :
    review check_660871b695af_10 e = .met ↔ fulfilled check_660871b695af_10 e :=
  met_iff check_660871b695af_10 e
example : tests check_660871b695af_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十条（节选）　物业服务区域内古树名木的养护、砍伐、移植应当按照法律、法规的有关规定进行。
遵照依据核对
-/
def check_f64256987074_30 : Rule := ⟨"物业服务区域内古树名木的养护、砍伐、移植", .source, "按照", "法律、法规的有关规定", "进行"⟩
theorem rule_f64256987074_30 (e : Evidence) :
    review check_f64256987074_30 e = .met ↔ fulfilled check_f64256987074_30 e :=
  met_iff check_f64256987074_30 e
example : tests check_f64256987074_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
