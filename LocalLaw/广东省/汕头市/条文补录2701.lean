import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第二十二条（节选）　在住宅区设置停车场的，经营管理单位应当采取措施防止机动车噪声对周围居民的正常生活造成影响。
明示途径核对
-/
def check_5c10fbd45c80_22 : Rule := ⟨"在住宅区设置停车场的，经营管理单位", .means, "采取", "措施", "防止机动车噪声对周围居民的正常生活造成影响"⟩
theorem rule_5c10fbd45c80_22 (e : Evidence) :
    review check_5c10fbd45c80_22 e = .met ↔ fulfilled check_5c10fbd45c80_22 e :=
  met_iff check_5c10fbd45c80_22 e
example : tests check_5c10fbd45c80_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十八条（节选）　尚不具备雨污分流改造条件的，应当采取污水截流、雨水调蓄和治理等措施，防止污水溢流污染水体。
明示途径核对
-/
def check_1a86ba00de2b_18 : Rule := ⟨"尚不具备雨污分流改造条件的，", .means, "采取", "污水截流、雨水调蓄和治理等措施", "防止污水溢流污染水体"⟩
theorem rule_1a86ba00de2b_18 (e : Evidence) :
    review check_1a86ba00de2b_18 e = .met ↔ fulfilled check_1a86ba00de2b_18 e :=
  met_iff check_1a86ba00de2b_18 e
example : tests check_1a86ba00de2b_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十一条（节选）　青年志愿服务组织安排青年志愿者参加志愿服务活动应当与其年龄、知识、能力相适应。
适应关系核对
-/
def check_5c67d4ab7ea2_11 : Rule := ⟨"青年志愿服务组织安排青年志愿者参加志愿服务活动", .relation, "与", "其年龄、知识、能力", "相适应"⟩
theorem rule_5c67d4ab7ea2_11 (e : Evidence) :
    review check_5c67d4ab7ea2_11 e = .met ↔ fulfilled check_5c67d4ab7ea2_11 e :=
  met_iff check_5c67d4ab7ea2_11 e
example : tests check_5c67d4ab7ea2_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第二十六条（节选）　电力行政主管部门受理窃电案件，应当按照《中华人民共和国行政处罚法》的规定处理。
遵照依据核对
-/
def check_a2babab9d3f5_26 : Rule := ⟨"电力行政主管部门受理窃电案件，", .source, "按照", "《中华人民共和国行政处罚法》的规定", "处理"⟩
theorem rule_a2babab9d3f5_26 (e : Evidence) :
    review check_a2babab9d3f5_26 e = .met ↔ fulfilled check_a2babab9d3f5_26 e :=
  met_iff check_a2babab9d3f5_26 e
example : tests check_a2babab9d3f5_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
