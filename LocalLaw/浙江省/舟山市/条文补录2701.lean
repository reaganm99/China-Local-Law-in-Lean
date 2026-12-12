import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第九条（节选）　市、县（区）人民政府及有关行政管理部门、乡（镇）人民政府、街道办事处应当通过多种形式，开展依法养犬、文明养犬、防治狂犬病的宣传教育。
明示途径核对
-/
def check_771c48d5516c_9 : Rule := ⟨"市、县（区）人民政府及有关行政管理部门、乡（镇）人民政府、街道办事处", .means, "通过", "多种形式", "开展依法养犬、文明养犬、防治狂犬病的宣传教育"⟩
theorem rule_771c48d5516c_9 (e : Evidence) :
    review check_771c48d5516c_9 e = .met ↔ fulfilled check_771c48d5516c_9 e :=
  met_iff check_771c48d5516c_9 e
example : tests check_771c48d5516c_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十四条（节选）　渔业等主管部门应当采取措施加强对贝藻类捕捞和海钓活动的安全管理。
明示途径核对
-/
def check_8ea69aa23dd1_34 : Rule := ⟨"渔业等主管部门", .means, "采取", "措施", "加强对贝藻类捕捞和海钓活动的安全管理"⟩
theorem rule_8ea69aa23dd1_34 (e : Evidence) :
    review check_8ea69aa23dd1_34 e = .met ↔ fulfilled check_8ea69aa23dd1_34 e :=
  met_iff check_8ea69aa23dd1_34 e
example : tests check_8ea69aa23dd1_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
