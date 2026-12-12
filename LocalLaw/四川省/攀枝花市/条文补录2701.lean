import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十二条（节选）　物业服务人从事树木草坪修剪、设施维护维修，应当采取降低噪声、调整作业时间等有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_c131f019448e_22 : Rule := ⟨"物业服务人从事树木草坪修剪、设施维护维修，", .means, "采取", "降低噪声、调整作业时间等有效措施", "防止、减轻噪声污染"⟩
theorem rule_c131f019448e_22 (e : Evidence) :
    review check_c131f019448e_22 e = .met ↔ fulfilled check_c131f019448e_22 e :=
  met_iff check_c131f019448e_22 e
example : tests check_c131f019448e_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十四条（节选）　对已竣工交付使用的住宅楼、商铺、办公楼、以居住为主的综合楼等建筑物进行室内装修活动，应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_c131f019448e_24 : Rule := ⟨"对已竣工交付使用的住宅楼、商铺、办公楼、以居住为主的综合楼等建筑物进行室内装修活动，", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_c131f019448e_24 (e : Evidence) :
    review check_c131f019448e_24 e = .met ↔ fulfilled check_c131f019448e_24 e :=
  met_iff check_c131f019448e_24 e
example : tests check_c131f019448e_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十三条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_9f0735402250_13 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_9f0735402250_13 (e : Evidence) :
    review check_9f0735402250_13 e = .met ↔ fulfilled check_9f0735402250_13 e :=
  met_iff check_9f0735402250_13 e
example : tests check_9f0735402250_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
