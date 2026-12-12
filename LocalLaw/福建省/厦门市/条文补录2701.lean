import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第十六条（节选）　对获得最低生活保障后生活仍有困难的老年人、未成年人、重度残疾人和重病患者，应当采取必要措施给予生活保障。
明示途径核对
-/
def check_1ae0a8d58382_16 : Rule := ⟨"对获得最低生活保障后生活仍有困难的老年人、未成年人、重度残疾人和重病患者，", .means, "采取", "必要措施", "给予生活保障"⟩
theorem rule_1ae0a8d58382_16 (e : Evidence) :
    review check_1ae0a8d58382_16 e = .met ↔ fulfilled check_1ae0a8d58382_16 e :=
  met_iff check_1ae0a8d58382_16 e
example : tests check_1ae0a8d58382_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十一条（节选）　固定资产投资项目的节能评估和审查应当按照国家、省、市有关规定执行。
遵照依据核对
-/
def check_ea9fad361c4a_11 : Rule := ⟨"固定资产投资项目的节能评估和审查", .source, "按照", "国家、省、市有关规定", "执行"⟩
theorem rule_ea9fad361c4a_11 (e : Evidence) :
    review check_ea9fad361c4a_11 e = .met ↔ fulfilled check_ea9fad361c4a_11 e :=
  met_iff check_ea9fad361c4a_11 e
example : tests check_ea9fad361c4a_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
