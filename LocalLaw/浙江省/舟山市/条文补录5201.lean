import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第三条（节选）　国家机关、事业单位、人民团体的标牌设置依照国家有关规定进行管理。
单类引用要求核对
-/
def check_ac2e5769b9c7_3 : Rule :=
  ⟨"国家机关、事业单位、人民团体的标牌设置", "依照国家有关规定", .national, none, "进行管理"⟩
theorem rule_ac2e5769b9c7_3 (e : Evidence) :
    review check_ac2e5769b9c7_3 e = .conforms ↔ aligned check_ac2e5769b9c7_3 e :=
  aligned_iff check_ac2e5769b9c7_3 e
example : tests check_ac2e5769b9c7_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第三十三条（节选）　具体管理、使用以及审计监督,按照国家有关规定执行。
单类引用要求核对
-/
def check_c9b5e131215f_33 : Rule :=
  ⟨"具体管理、使用以及审计监督,", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_c9b5e131215f_33 (e : Evidence) :
    review check_c9b5e131215f_33 e = .conforms ↔ aligned check_c9b5e131215f_33 e :=
  aligned_iff check_c9b5e131215f_33 e
example : tests check_c9b5e131215f_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
