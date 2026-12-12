import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第四十三条（节选）　消防、邮政、电力、电信、广播电视等其他城市公共基础设施的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_17caea9dfeb5_43 : Rule :=
  ⟨"消防、邮政、电力、电信、广播电视等其他城市公共基础设施的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_17caea9dfeb5_43 (e : Evidence) :
    review check_17caea9dfeb5_43 e = .conforms ↔ aligned check_17caea9dfeb5_43 e :=
  aligned_iff check_17caea9dfeb5_43 e
example : tests check_17caea9dfeb5_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十一条（节选）　保护区的地理界线依照国家规定划定。
单类引用要求核对
-/
def check_5fac70c1f092_11 : Rule :=
  ⟨"保护区的地理界线", "依照国家规定", .national, none, "划定"⟩
theorem rule_5fac70c1f092_11 (e : Evidence) :
    review check_5fac70c1f092_11 e = .conforms ↔ aligned check_5fac70c1f092_11 e :=
  aligned_iff check_5fac70c1f092_11 e
example : tests check_5fac70c1f092_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
