import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十一条（节选）　历史文化街区申报、核定的条件和程序，按照国家和自治区的有关规定执行。
两类引用要求核对
-/
def check_cea88217bc4f_11 : Rule :=
  ⟨"历史文化街区申报、核定的条件和程序，", "按照国家和自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_cea88217bc4f_11 (e : Evidence) :
    review check_cea88217bc4f_11 e = .conforms ↔ aligned check_cea88217bc4f_11 e :=
  aligned_iff check_cea88217bc4f_11 e
example : tests check_cea88217bc4f_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第二条（节选）　本市城市规划区内古树名木的保护和管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_0905b5692c5c_2 : Rule :=
  ⟨"本市城市规划区内古树名木的保护和管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_0905b5692c5c_2 (e : Evidence) :
    review check_0905b5692c5c_2 e = .conforms ↔ aligned check_0905b5692c5c_2 e :=
  aligned_iff check_0905b5692c5c_2 e
example : tests check_0905b5692c5c_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
