import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第七条（节选）　饮用水水源保护区按照国家规定划定一级保护区和二级保护区；
单类引用要求核对
-/
def check_2700e951775a_7 : Rule :=
  ⟨"饮用水水源保护区", "按照国家规定", .national, none, "划定一级保护区和二级保护区"⟩
theorem rule_2700e951775a_7 (e : Evidence) :
    review check_2700e951775a_7 e = .conforms ↔ aligned check_2700e951775a_7 e :=
  aligned_iff check_2700e951775a_7 e
example : tests check_2700e951775a_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
