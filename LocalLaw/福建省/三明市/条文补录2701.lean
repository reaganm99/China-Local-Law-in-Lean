import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十一条（节选）　市、水库水源保护区域所在的县级人民政府应当采取控源截污、清淤疏浚、生态修复等措施，对水库水源上游小流域进行综合治理，
明示途径核对
-/
def check_c728bf1fa98c_21 : Rule := ⟨"市、水库水源保护区域所在的县级人民政府", .means, "采取", "控源截污、清淤疏浚、生态修复等措施", "对水库水源上游小流域进行综合治理"⟩
theorem rule_c728bf1fa98c_21 (e : Evidence) :
    review check_c728bf1fa98c_21 e = .met ↔ fulfilled check_c728bf1fa98c_21 e :=
  met_iff check_c728bf1fa98c_21 e
example : tests check_c728bf1fa98c_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第三条（节选）　城市园林绿化应当与实施生态修复、城市修补相结合，
结合关系核对
-/
def check_44748d93c05a_3 : Rule := ⟨"城市园林绿化", .relation, "与", "实施生态修复、城市修补", "相结合"⟩
theorem rule_44748d93c05a_3 (e : Evidence) :
    review check_44748d93c05a_3 e = .met ↔ fulfilled check_44748d93c05a_3 e :=
  met_iff check_44748d93c05a_3 e
example : tests check_44748d93c05a_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
