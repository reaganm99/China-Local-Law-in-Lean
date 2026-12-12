import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十一条（节选）　经处理仍无法收回的，依法申请人民法院按照国家有关规定强制执行。
单类引用要求核对
-/
def check_6f9e7ad19338_21 : Rule :=
  ⟨"经处理仍无法收回的，依法申请人民法院", "按照国家有关规定", .national, none, "强制执行"⟩
theorem rule_6f9e7ad19338_21 (e : Evidence) :
    review check_6f9e7ad19338_21 e = .conforms ↔ aligned check_6f9e7ad19338_21 e :=
  aligned_iff check_6f9e7ad19338_21 e
example : tests check_6f9e7ad19338_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十六条（节选）　历史文化街区、历史建筑、文物保护单位等区域的市容和环境卫生管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_fa0e74f8f417_16 : Rule :=
  ⟨"历史文化街区、历史建筑、文物保护单位等区域的市容和环境卫生管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_fa0e74f8f417_16 (e : Evidence) :
    review check_fa0e74f8f417_16 e = .conforms ↔ aligned check_fa0e74f8f417_16 e :=
  aligned_iff check_fa0e74f8f417_16 e
example : tests check_fa0e74f8f417_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
