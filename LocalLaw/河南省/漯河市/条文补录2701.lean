import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十四条（节选）　已建架空管线，产权单位应当按照城市建设和管理的要求，将管线置入地下管网。
遵照依据核对
-/
def check_b10c271d7b12_14 : Rule := ⟨"已建架空管线，产权单位", .source, "按照", "城市建设和管理的要求", "将管线置入地下管网"⟩
theorem rule_b10c271d7b12_14 (e : Evidence) :
    review check_b10c271d7b12_14 e = .met ↔ fulfilled check_b10c271d7b12_14 e :=
  met_iff check_b10c271d7b12_14 e
example : tests check_b10c271d7b12_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十三条（节选）　新建、扩建、改建的建筑物、构筑物，造型、装饰等应当与周围环境相协调，
协调关系核对
-/
def check_b10c271d7b12_23 : Rule := ⟨"新建、扩建、改建的建筑物、构筑物，造型、装饰等", .relation, "与", "周围环境", "相协调"⟩
theorem rule_b10c271d7b12_23 (e : Evidence) :
    review check_b10c271d7b12_23 e = .met ↔ fulfilled check_b10c271d7b12_23 e :=
  met_iff check_b10c271d7b12_23 e
example : tests check_b10c271d7b12_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十一条（节选）　电力、通讯、公用、市政等部门新建管线，园林绿化部门新种树木，应当依照规划，本着后建让先种、后种让先建的原则相互协商，
遵照依据核对
-/
def check_669c880f94e6_11 : Rule := ⟨"电力、通讯、公用、市政等部门新建管线，园林绿化部门新种树木，", .source, "依照", "规划", "本着后建让先种、后种让先建的原则相互协商"⟩
theorem rule_669c880f94e6_11 (e : Evidence) :
    review check_669c880f94e6_11 e = .met ↔ fulfilled check_669c880f94e6_11 e :=
  met_iff check_669c880f94e6_11 e
example : tests check_669c880f94e6_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第七条（节选）　企业事业单位和其他生产经营者承担扬尘污染防治的主体责任，应当采取有效措施，防止、减少扬尘污染，
明示途径核对
-/
def check_da13e6aa35ea_7 : Rule := ⟨"企业事业单位和其他生产经营者承担扬尘污染防治的主体责任，", .means, "采取", "有效措施", "防止、减少扬尘污染"⟩
theorem rule_da13e6aa35ea_7 (e : Evidence) :
    review check_da13e6aa35ea_7 e = .met ↔ fulfilled check_da13e6aa35ea_7 e :=
  met_iff check_da13e6aa35ea_7 e
example : tests check_da13e6aa35ea_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第九条（节选）　风景区详细规划应当依据风景区总体规划编制，
遵照依据核对
-/
def check_0db1a9cfba58_9 : Rule := ⟨"风景区详细规划", .source, "依据", "风景区总体规划", "编制"⟩
theorem rule_0db1a9cfba58_9 (e : Evidence) :
    review check_0db1a9cfba58_9 e = .met ↔ fulfilled check_0db1a9cfba58_9 e :=
  met_iff check_0db1a9cfba58_9 e
example : tests check_0db1a9cfba58_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第三条（节选）　贾湖遗址保护工作应当与经济发展、文化建设、生态保护、民生保障等工作相结合，
结合关系核对
-/
def check_76d96d07e4de_3 : Rule := ⟨"贾湖遗址保护工作", .relation, "与", "经济发展、文化建设、生态保护、民生保障等工作", "相结合"⟩
theorem rule_76d96d07e4de_3 (e : Evidence) :
    review check_76d96d07e4de_3 e = .met ↔ fulfilled check_76d96d07e4de_3 e :=
  met_iff check_76d96d07e4de_3 e
example : tests check_76d96d07e4de_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
