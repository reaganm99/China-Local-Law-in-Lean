import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十九条（节选）　县（市、区）人民政府及其有关部门、乡（镇）人民政府和街道办事处应当采取措施加强农业面源污染防治，
明示途径核对
-/
def check_2d4b794c1475_29 : Rule := ⟨"县（市、区）人民政府及其有关部门、乡（镇）人民政府和街道办事处", .means, "采取", "措施", "加强农业面源污染防治"⟩
theorem rule_2d4b794c1475_29 (e : Evidence) :
    review check_2d4b794c1475_29 e = .met ↔ fulfilled check_2d4b794c1475_29 e :=
  met_iff check_2d4b794c1475_29 e
example : tests check_2d4b794c1475_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
