import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十一条（节选）　生活垃圾处理收费，按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_a49dbf7bc2f6_41 : Rule :=
  ⟨"生活垃圾处理收费，", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_a49dbf7bc2f6_41 (e : Evidence) :
    review check_a49dbf7bc2f6_41 e = .conforms ↔ aligned check_a49dbf7bc2f6_41 e :=
  aligned_iff check_a49dbf7bc2f6_41 e
example : tests check_a49dbf7bc2f6_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十二条（节选）　保护区的划定按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_93acefba464f_12 : Rule :=
  ⟨"保护区的划定", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_93acefba464f_12 (e : Evidence) :
    review check_93acefba464f_12 e = .conforms ↔ aligned check_93acefba464f_12 e :=
  aligned_iff check_93acefba464f_12 e
example : tests check_93acefba464f_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
