import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十八条（节选）　林木采伐应当采用合理方式，严格控制皆伐；
明示途径核对
-/
def check_2b68b592b27e_18 : Rule := ⟨"林木采伐", .means, "采用", "合理方式", "严格控制皆伐"⟩
theorem rule_2b68b592b27e_18 (e : Evidence) :
    review check_2b68b592b27e_18 e = .met ↔ fulfilled check_2b68b592b27e_18 e :=
  met_iff check_2b68b592b27e_18 e
example : tests check_2b68b592b27e_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
