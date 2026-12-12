import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十三条（节选）　家具生产、竹木加工等其他易产生扬尘污染企业应当采取有效的防尘抑尘措施防止扬尘污染。
明示途径核对
-/
def check_7c48223a669e_23 : Rule := ⟨"家具生产、竹木加工等其他易产生扬尘污染企业", .means, "采取", "有效的防尘抑尘措施", "防止扬尘污染"⟩
theorem rule_7c48223a669e_23 (e : Evidence) :
    review check_7c48223a669e_23 e = .met ↔ fulfilled check_7c48223a669e_23 e :=
  met_iff check_7c48223a669e_23 e
example : tests check_7c48223a669e_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十一条（节选）　在矿产资源开发中，生产建设单位应当采取拦挡、坡面防护、防洪排导等水土保持措施，保护植被，
明示途径核对
-/
def check_184970c0b804_11 : Rule := ⟨"在矿产资源开发中，生产建设单位", .means, "采取", "拦挡、坡面防护、防洪排导等水土保持措施", "保护植被"⟩
theorem rule_184970c0b804_11 (e : Evidence) :
    review check_184970c0b804_11 e = .met ↔ fulfilled check_184970c0b804_11 e :=
  met_iff check_184970c0b804_11 e
example : tests check_184970c0b804_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十条（节选）　市人民代表大会常务委员会年度立法计划应当与立法规划项目库相衔接。
衔接关系核对
-/
def check_b2672f70f034_10 : Rule := ⟨"市人民代表大会常务委员会年度立法计划", .relation, "与", "立法规划项目库", "相衔接"⟩
theorem rule_b2672f70f034_10 (e : Evidence) :
    review check_b2672f70f034_10 e = .met ↔ fulfilled check_b2672f70f034_10 e :=
  met_iff check_b2672f70f034_10 e
example : tests check_b2672f70f034_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
