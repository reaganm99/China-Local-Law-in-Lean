import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十三条（节选）　中心城区山体保护规划应当与国土空间规划相衔接，
衔接关系核对
-/
def check_7adbee12c46d_13 : Rule := ⟨"中心城区山体保护规划", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_7adbee12c46d_13 (e : Evidence) :
    review check_7adbee12c46d_13 e = .met ↔ fulfilled check_7adbee12c46d_13 e :=
  met_iff check_7adbee12c46d_13 e
example : tests check_7adbee12c46d_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第四十一条（节选）　市、县（市、区）人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查、组织人大代表视察等方式，加强对本行政区域内文明行为促进工作的监督。
明示途径核对
-/
def check_5a029a726531_41 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查、组织人大代表视察等方式", "加强对本行政区域内文明行为促进工作的监督"⟩
theorem rule_5a029a726531_41 (e : Evidence) :
    review check_5a029a726531_41 e = .met ↔ fulfilled check_5a029a726531_41 e :=
  met_iff check_5a029a726531_41 e
example : tests check_5a029a726531_41 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十七条（节选）　绿松石产品经营者应当按照国家有关标准和规定，正确标注绿松石产品的名称、规格、价格，
遵照依据核对
-/
def check_b0528f446874_17 : Rule := ⟨"绿松石产品经营者", .source, "按照", "国家有关标准和规定", "正确标注绿松石产品的名称、规格、价格"⟩
theorem rule_b0528f446874_17 (e : Evidence) :
    review check_b0528f446874_17 e = .met ↔ fulfilled check_b0528f446874_17 e :=
  met_iff check_b0528f446874_17 e
example : tests check_b0528f446874_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
