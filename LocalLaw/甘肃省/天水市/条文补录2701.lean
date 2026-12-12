import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十七条（节选）　市、县（区）人民政府相关部门应当按照文物保护法律法规的规定，对存在重大安全隐患的伏羲文化文物，
遵照依据核对
-/
def check_ca3df2e419b8_17 : Rule := ⟨"市、县（区）人民政府相关部门", .source, "按照", "文物保护法律法规的规定", "对存在重大安全隐患的伏羲文化文物"⟩
theorem rule_ca3df2e419b8_17 (e : Evidence) :
    review check_ca3df2e419b8_17 e = .met ↔ fulfilled check_ca3df2e419b8_17 e :=
  met_iff check_ca3df2e419b8_17 e
example : tests check_ca3df2e419b8_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十六条（节选）　秦安县人民政府应当按照大地湾遗址保护规划，对遗址保护范围和建设控制地带内的农业生产、产业发展、房屋建设、道路改造等进行管理。
遵照依据核对
-/
def check_a1631e0166f2_16 : Rule := ⟨"秦安县人民政府", .source, "按照", "大地湾遗址保护规划", "对遗址保护范围和建设控制地带内的农业生产、产业发展、房屋建设、道路改造等进行管理"⟩
theorem rule_a1631e0166f2_16 (e : Evidence) :
    review check_a1631e0166f2_16 e = .met ↔ fulfilled check_a1631e0166f2_16 e :=
  met_iff check_a1631e0166f2_16 e
example : tests check_a1631e0166f2_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十九条（节选）　在大地湾遗址保护范围和建设控制地带内进行建设工程，应当按照文物保护有关法律、法规规定，事先进行考古调查、勘探。
遵照依据核对
-/
def check_a1631e0166f2_19 : Rule := ⟨"在大地湾遗址保护范围和建设控制地带内进行建设工程，", .source, "按照", "文物保护有关法律、法规规定", "事先进行考古调查、勘探"⟩
theorem rule_a1631e0166f2_19 (e : Evidence) :
    review check_a1631e0166f2_19 e = .met ↔ fulfilled check_a1631e0166f2_19 e :=
  met_iff check_a1631e0166f2_19 e
example : tests check_a1631e0166f2_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三十条（节选）　大地湾遗址保护管理机构应当按照遗址保护管理要求，严格控制遗址保护范围内的环境容量和游客接待规模，
遵照依据核对
-/
def check_a1631e0166f2_30 : Rule := ⟨"大地湾遗址保护管理机构", .source, "按照", "遗址保护管理要求", "严格控制遗址保护范围内的环境容量和游客接待规模"⟩
theorem rule_a1631e0166f2_30 (e : Evidence) :
    review check_a1631e0166f2_30 e = .met ↔ fulfilled check_a1631e0166f2_30 e :=
  met_iff check_a1631e0166f2_30 e
example : tests check_a1631e0166f2_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十八条（节选）　市、县（区）人民政府应当根据本行政区域的生态环境和资源利用状况，严守生态保护红线、环境质量底线、资源利用上线，
遵照依据核对
-/
def check_0deb042d1e21_18 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "本行政区域的生态环境和资源利用状况", "严守生态保护红线、环境质量底线、资源利用上线"⟩
theorem rule_0deb042d1e21_18 (e : Evidence) :
    review check_0deb042d1e21_18 e = .met ↔ fulfilled check_0deb042d1e21_18 e :=
  met_iff check_0deb042d1e21_18 e
example : tests check_0deb042d1e21_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
